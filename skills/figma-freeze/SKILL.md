---
name: figma-freeze
description: "Freeze a prior-iteration Figma page so later master or style edits cannot repaint it. Detach every instance on the page to zero, unlink text styles and variables, stamp the page name FROZEN, verify three times, record it. Use whenever the user says \"freeze,\" \"freeze the old pages,\" \"detach the old version,\" \"freeze/detach,\" or before any master or text-style edit when an out-of-scope page still carries live instances (figma-mcp-helper rule 4: \"frozen\" is a measured count, not a label). Covers the MCP detach loop, the reaction dump that must precede it, what is lost on detach (variant-swap reactions) and the three-check verification. Never fires on LIVE pages; freezing is for archive pages only."
---

# Figma Freeze

Freeze = a page with 0 instances (`findAllWithCriteria({types:['INSTANCE']}).length === 0`), 0 texts linked to a text style, and 0 layers linked to a variable, prototype-state variables aside. Anything else is not frozen, whatever the name says. The procedure below was proven on a multi-page freeze with zero losses beyond the known ones listed under "What detach loses."

## When

- A page is being retired as the prior iteration (the freeze/detach pattern: the sandbox becomes the build, the old page becomes the record).
- Before any master or text-style edit while an out-of-scope page still shows live instances of those masters.
- Never on a LIVE page (the page holding the current build). If the user names a LIVE page, stop and say so.

## Gate

Detach is irreversible from the API. One plan-gate (pages, counts, what will be lost, what stays untouched), then the user's "go." Before touching anything, Claude saves a named Figma version, `pre-freeze YYYY-MM-DD`, with the Figma MCP's `save_file_version` tool, and reports the version id. `saveVersionHistoryAsync` does nothing inside a `use_figma` script, so the save goes through that tool, never a script. If the tool is not there, the user saves the version themselves (**⌥⌘S → `pre-freeze YYYY-MM-DD`**); wait for "saved."

## Procedure

1. **Baseline, read-only.** Per target page AND every LIVE page that must stay untouched: `children.length`, instance count, texts linked to a text style, layers linked to a variable (tallied by collection), reaction edges (sum of `n.reactions.length` over `findAll`), `findAll().length`; on Components: COMPONENT + COMPONENT_SET count. Always `setCurrentPageAsync` first: an unloaded page under-reports its children. One page per `use_figma` call.
2. **Dump reactions before detaching** (figma-mcp-helper: dump wiring before master surgery). Per node: `node_id, node_name, top_frame, reactions` as `TRIGGER>ACTIONTYPE|destinationId|navigation`, multiple actions `;`, multiple reactions ` ; `. `use_figma` returns cap at 48,000 bytes, so page the output in slices of ~250 nodes. Hand this to a subagent so the rows never pass through the main context; it writes the TSV into a dated freeze folder in the project's backups (e.g. `<project>/backups/YYYY-MM-DD-freeze/`) and checks node and edge counts against Figma. Also count now, both are lost on detach (see "What detach loses"): `CHANGE_TO` edges, and edges on an instance or inside one (`I…` ids, or a node whose type is INSTANCE) whose destination is on another page.
3. **Detach, outermost-first, until zero.** Per page, per call:
   ```js
   const page = await figma.getNodeByIdAsync("<id>"); await figma.setCurrentPageAsync(page);
   const before = page.findAllWithCriteria({types:['INSTANCE']}).length;
   let detached = 0, errors = [], passes = 0;
   while (passes < 12) {
     const all = page.findAllWithCriteria({types:['INSTANCE']});
     if (!all.length) break;
     const outer = all.filter(n => { let p = n.parent; while (p && p.type !== 'PAGE') { if (p.type === 'INSTANCE') return false; p = p.parent; } return true; }).slice(0, 700);
     if (!outer.length) break;
     for (const n of outer) { try { n.detachInstance(); detached++; } catch (e) { errors.push(n.id + ': ' + e.message); } }
     passes++;
     if (detached >= 1400) break;
   }
   return { before, detached, remaining: page.findAllWithCriteria({types:['INSTANCE']}).length, errors };
   ```
   Repeat the call until `remaining` is 0. ~1,400 detaches per call ran clean; a failed call rolls back, so it is safe to rerun. Expect `detached > before`: nested instances surface as their parents detach. Node ids change on detach (`I…;…` paths become plain ids), so never match on id afterwards.
4. **Unlink text styles and variables.** Detaching cuts the component link only. Text stays linked to its text style and colors stay linked to their variables, so a later style or variable edit would still repaint the page. Per page, once the detach reads 0:
   - **Hash first.** Export every top-level frame as PNG (`exportAsync`, scale 1) and keep a hash of the bytes.
   - **Unlink, keeping the value each layer shows now.** Text style off (`setTextStyleIdAsync('')`, fonts loaded first; per segment when mixed). Fills, strokes, effects and layout grids reassigned as copies with `boundVariables` removed: the paint already holds the resolved color. Any fill, stroke, effect or grid style id set to `''`. Every other bound field `setBoundVariable(field, null)`.
   - **Leave prototype-state variables linked** (collection name contains "Prototype state"). They only change during play, and the old prototype needs them, for example a box that fills on Save.
   - **Hash again.** Every frame's hash must match the first pass. A mismatch is a FAIL: restore from the pre-freeze version and stop.
   - Safe to rerun. On a big page run it in slices and repeat until the counts read 0.
   ```js
   const page = await figma.getNodeByIdAsync("<id>"); await figma.setCurrentPageAsync(page);
   figma.skipInvisibleInstanceChildren = false;
   const KEEP = /prototype state/i, cc = {};
   async function keep(id) { if (!(id in cc)) { const v = await figma.variables.getVariableByIdAsync(id); const c = v && await figma.variables.getVariableCollectionByIdAsync(v.variableCollectionId); cc[id] = !!(c && KEEP.test(c.name)); } return cc[id]; }
   async function strip(list) { let changed = false; const out = [];
     for (const p of list) { const q = JSON.parse(JSON.stringify(p));
       if (q.boundVariables) { for (const k of Object.keys(q.boundVariables)) { const a = q.boundVariables[k]; if (a && a.id && !(await keep(a.id))) { delete q.boundVariables[k]; changed = true; } } if (!Object.keys(q.boundVariables).length) delete q.boundVariables; }
       if (q.gradientStops) for (const s of q.gradientStops) if (s.boundVariables && s.boundVariables.color && !(await keep(s.boundVariables.color.id))) { delete s.boundVariables; changed = true; }
       out.push(q); }
     return changed ? out : null; }
   const TEXTFIELDS = ['fontSize','fontFamily','fontStyle','fontWeight','lineHeight','letterSpacing','paragraphSpacing','paragraphIndent'];
   const done = { textStyles: 0, paints: 0, rangeFills: 0, effects: 0, grids: 0, styleIds: 0, other: 0, kept: 0 }, errors = [];
   for (const n of page.findAll()) { try {
     if (n.type === 'TEXT') { const sid = n.textStyleId;
       if (sid === figma.mixed || sid) { for (const s of n.getStyledTextSegments(['fontName'])) await figma.loadFontAsync(s.fontName);
         if (sid === figma.mixed) { for (const s of n.getStyledTextSegments(['textStyleId'])) if (s.textStyleId) await n.setRangeTextStyleIdAsync(s.start, s.end, ''); }
         else await n.setTextStyleIdAsync('');
         done.textStyles++; } }
     for (const prop of ['fills','strokes']) { if (!(prop in n)) continue; const ps = n[prop];
       if (ps === figma.mixed) { if (n.type === 'TEXT' && prop === 'fills') for (const s of n.getStyledTextSegments(['fills'])) { const r = await strip(s.fills); if (r) { n.setRangeFills(s.start, s.end, r); done.rangeFills++; } } continue; }
       if (!Array.isArray(ps) || !ps.length) continue;
       const r = await strip(ps); if (r) { n[prop] = r; done.paints++; } }
     if ('effects' in n && Array.isArray(n.effects) && n.effects.length) { const r = await strip(n.effects); if (r) { n.effects = r; done.effects++; } }
     if ('layoutGrids' in n && Array.isArray(n.layoutGrids) && n.layoutGrids.length) { const r = await strip(n.layoutGrids); if (r) { n.layoutGrids = r; done.grids++; } }
     for (const [prop, setter] of [['fillStyleId','setFillStyleIdAsync'],['strokeStyleId','setStrokeStyleIdAsync'],['effectStyleId','setEffectStyleIdAsync'],['gridStyleId','setGridStyleIdAsync']])
       if (prop in n && typeof n[prop] === 'string' && n[prop]) { await n[setter](''); done.styleIds++; }
     const b = n.boundVariables || {};
     for (const k of Object.keys(b)) { if (['fills','strokes','effects','layoutGrids','textRangeFills','componentProperties'].indexOf(k) >= 0) continue;
       const al = Array.isArray(b[k]) ? b[k] : [b[k]]; let stay = false; for (const a of al) if (a && a.id && await keep(a.id)) stay = true;
       if (stay) { done.kept++; continue; }
       if (n.type === 'TEXT' && TEXTFIELDS.indexOf(k) >= 0) { for (const s of n.getStyledTextSegments(['fontName'])) await figma.loadFontAsync(s.fontName); n.setRangeBoundVariable(0, n.characters.length, k, null); }
       else n.setBoundVariable(k, null);
       done.other++; }
   } catch (e) { errors.push(n.id + ': ' + e.message); } }
   return { done, errors };
   ```
   This step exists because frozen pages with 0 instances were found still linked to text styles and variables. It was proven on a copy of frozen screens: every link removed, prototype-state links kept, every frame export byte-identical. Effects, grids, spacing and radius links and see-through color variables were not in that test, so the hash check is the guard.
5. **Rename**: old name kept as prefix + ` FROZEN YYYY-MM-DD · do not edit`. If the old name already held a parenthetical "do not edit," fold it so the stamp reads once.
6. **Verify three times.** This is the standard, not optional:
   - Claude: recount every page from step 1 (targets at 0 instances, 0 style-linked texts, 0 variable links beyond prototype state; LIVE pages byte-identical counts), one screenshot of a detached screen.
   - Fresh-context subagent A: cold recount of the same list against the claimed numbers, three random top-level frames confirmed `FRAME`, one screenshot.
   - Fresh-context subagent B: re-dump the frozen pages' reactions and diff against the step-2 TSV as multisets of `name \t top_frame \t reactions`. Every BEFORE-only line must contain `CHANGE_TO` or be a cross-page link on a component layer recorded in the step-2 dump (see What detach loses); AFTER-only lines must be explainable (see below). Anything else is a FAIL: restore from the pre-freeze version and stop.
7. **Record** counts, losses, backups and verifiers wherever the project keeps its state (for example the project's `CLAUDE.md`). Back up each file into the same dated freeze backup folder before editing. Figma links, never bare ids, in anything the user reads.

## What detach loses (known, unavoidable)

- **Variant-swap reactions** (`navigation: 'CHANGE_TO'`, e.g. Stepper −/+) exist only on an instance; Figma drops them on detach. Count them in the dump first and expect exactly that delta. A node with a CHANGE_TO and a NAVIGATE keeps the NAVIGATE.
- **Gains are possible**: a reaction defined on a master's child and never overridden (a banner CTA) is not reported through the instance but is real after detach. That reads as +N AFTER-only lines, all pointing where the master pointed.
- **Cross-page links on component layers**: a reaction on an instance, or on a layer inside one, whose destination frame is on another page is dropped on detach. Same-page links on instances survive, and plain hotspots pointing cross-page survive. Prototypes cannot follow cross-page links, so they never worked; record them in the dump and expect exactly that delta.
- Everything else (same-page NAVIGATE, SWAP, OVERLAY, BACK, CLOSE, hotspots, scrims) survives, verified line by line.

## Never

- Detach on a LIVE page or a working sandbox, or touch a master, during a freeze. A sandbox the user rules into the freeze is a record and gets frozen.
- Delete anything; verifier scratch files go to a `_to_delete/` folder in the project.
- Call a page frozen from its name. Count it.
