---
name: figma-hygiene-audit
description: "Audit a Figma page for placeholder leakage, layer-panel debris, content-derived names, and interactive-element defects (tap targets too small, controls that are raw text instead of components, type off the ramp), then fix through a dry-run-first loop. Use whenever the user says a screen \"still says Title,\" \"looks off,\" mentions placeholder text showing, wants a \"clean Figma file,\" a \"polish pass,\" \"layer panel cleanup,\" or prep-for-handoff hygiene. Also trigger on tap targets, \"is this big enough to tap,\" buttons that are \"just text,\" inconsistent controls, or anything that looks tappable but isn't (Scan 4). Also trigger before exporting deliverable PNGs or sharing a file with a mentor or reviewers, and on any components / UI-kit page (Scan 5: text off styles, master vs instance size, variant-set errors, archive pages frozen). Fixed loop: read-only audit, report, the user approves, dry-run on a clone, the user checks, apply, verify. Never skip the dry-run, never delete anything."
---

# Figma Hygiene Audit

Find and fix the three classic hygiene bugs on a Figma page without breaking anything: **placeholder leakage** (kit placeholder text visible on finished screens), **hidden debris** (dead scaffolding cluttering the layer panel), and **content-derived names** (layers named after their content instead of their role). This skill exists because a kit placeholder "Title" once stayed visible on a project's final hi-fi screens.

## Run this BEFORE the prototype is wired

Hygiene first, wiring second. Renaming and grouping both change what Smart Animate
matches on, so cleaning a wired page risks breaking animation chains that already
work. On an unwired page the same fixes are free.

When wiring already exists, do not skip the audit. Run the prototype-wiring gate
below first, then work inside its constraints. See **`prototype-wiring-spec`**,
which now calls this skill as its step 0.

## The loop (fixed order, do not reorder)

1. **Read-only audit**: scans only, zero writes.
2. **Report findings**: categorized list; recommend, don't act.
3. **The user approves scope**: which categories, which screens.
4. **Dry-run on a clone**: `clone()` one representative screen, apply the fix to the clone only, screenshot before/after, confirm pixel-parity.
5. **The user checks the clone on canvas**: MCP renders undersell SF Pro and glass; the user's canvas is the truth.
6. **Apply to real screens**: same script, target list only.
7. **Verify**: re-run the audit scans; expect zero findings in approved scope. Screenshot 1–2 fixed screens.
8. **The user rules on the test frame**: Claude never deletes it unprompted.

## Scan 1: placeholder leakage

Find text nodes whose characters are kit placeholders, and report only the **effectively visible** ones (node and every ancestor visible):

```js
const PLACEHOLDER = /^(Title|Label|Button|Value|Text|Item|List item|Subtitle|Headline|Body|Caption|Placeholder|Colors|Name|App Name|Description|Sheet title|Header|Footer|Cell|Row|Segment|Tab|Action|Content|Default|Untitled|Lorem.*)$/i;
```

Walk ancestry for real visibility: `findAll` returns hidden nodes too, and a "visible" text inside a hidden frame is a non-bug. Report with screen name + node id + ancestry so the fix targets are unambiguous.

**Fix pattern (Apple-kit case):** placeholder headers inside kit components (e.g. `Sheet - iPhone` → `Title and Controls` → "Title") get `visible = false` as an **instance override**, never a master edit, never a detach. Check first whether clean screens on the same page already lack the header; match whatever the clean screens do.

## Scan 2: hidden debris

Walk each screen frame to depth 2 (skip instance internals; they belong to masters), collect `visible === false` layers. These are usually superseded scaffolding kept per the never-delete rule.

**Fix pattern:** `figma.group()` them into one collapsed group per parent, named `zz hidden-legacy (<why they exist>)`, `visible = false`, inserted at index 0 (bottom of stack). Grouping preserves absolute positions, so it is a visual no-op for hidden layers. Never delete; the group IS the archive.

## Scan 3: content-derived names

Two flavors:
- Shapes/image fills named after source content ("Blue Ceramic Mug - Product Page 3") → rename to role names (`img.product-photo`). Only nodes outside instances (`!id.startsWith('I')`).
- Auto-named text (`name === characters`) → **mostly fine.** Diagram labels, app-name labels, and section titles are named-by-content on purpose. Only flag text whose name no longer matches what the layer does. See `figma-naming` for the full ruling system.

## Scan 4: interactive elements (tap targets and componentization)

Scans 1–3 look at names and text. This one ignores names entirely and starts from what carries a reaction:

```js
page.findAll(n => n.reactions && n.reactions.length > 0)
```

For every hit, check three things:

1. **Is it a component instance?** A raw `TEXT` node or bare primitive carrying a reaction is a defect. It can't hold variants, can't carry states, and sits outside the type ramp where nothing constrains its size. Deliberate hotspot rectangles are the exception; they should be named `Hotspot / <what>`.
2. **Is it at least the project's minimum tap target?** Measure **the node that carries the reaction**: not the glyph inside it, not its parent frame. A 390 × 52 header instance with the reaction on an 11 × 28 text child is an 11 × 28 target. The project's number lives in `Design System.md` (see `project-design-system`).
3. **Is its type on a named text style?** Off-ramp type is *how* sizes drift without anyone noticing. Check `textStyleId`.

Then check **what sits on top of each hit.** A full-bleed scrim or an overlapping sibling above it in z-order changes which node receives the tap. Read the whole stack, not one index. A control sitting under a scrim while a sheet is open is correct behaviour, not a bug. (See `check-yourself` #11. This rule exists because reading one index instead of the whole stack once produced a false finding on many screens.)

**Report as a table:** node id, screen, what it is, size vs minimum, component or raw, style or off-ramp, anything above it in z.

Two traps this scan exists to catch:

- **The name/glyph search is not enough.** A pass matching layer names and chevron characters is wrong in *both* directions: it misses screens whose dismiss control is a scrim or a button, and counts visible-but-dead chevrons as working. Ground truth is `reactions[].actions[].type`, never the layer name.
- **Componentized container, raw control inside.** A `Header` master can exist and look done in the layer panel while the chevron inside it is a raw glyph. This rule exists because one such raw control was copied across many screens, in two lineages and two sizes, before anyone noticed.

This scan is **read-only and diagnostic**, so it doesn't need the dry-run loop. Any fixes that come out of it do.

## Scan 5: library hygiene (masters, styles, freeze)

Scans 1–4 look at screens. This one looks at the masters the screens are built from, and at what a master edit would touch. Run it on the components/UI-kit page and on the live prototype page. All four checks are read-only; findings go in the report and any fix goes through the dry-run loop.

1. **Raw text.** Every TEXT node whose `textStyleId` is empty (walk instances too). Report count by page and by (size · weight · line height) so the gap can be closed by binding, not by guessing. This check exists because a project's custom text once turned out to be almost entirely raw.
2. **Master size vs instance size.** For each local master, collect the sizes its instances use. A master whose instances never use its own size is a placeholder (Safari slot 200×200, every instance 402×796). Distinguish from by-design variation (text-hugging labels, cards sized by state): report both, mark which is which.
3. **Variant-set health.** For each COMPONENT_SET: duplicate variant names, `componentPropertyDefinitions` throwing, overlapping variants inside the set, `Property 1` as a property name.
4. **Freeze count.** For every page outside the live scope: instances whose main component is local (not remote), and TEXT nodes bound to a local text style. Both must be 0 for the page to be called frozen. Report the counts next to whatever the project record claims; if they disagree, the record is wrong and gets corrected.

This scan exists because a fresh-context verifier, grading a UI kit page against a rubric, found these problems one at a time. It automates the follow-up question: is there anything else like that?

## The prototype-wiring gate (run BEFORE any grouping or renaming)

Grouping changes hierarchy; renaming changes names. **Smart Animate matches layers by name + hierarchy**, so either can silently break animation chains. Check what's wired:

```js
page.findAll(n => n.reactions && n.reactions.length > 0)
// per reaction: trigger.type, action.destinationId, action.transition.type
```

Rules derived from that map:
- **No `SMART_ANIMATE` transitions anywhere** → grouping/renaming can't break current wiring (Dissolve/Slide/Instant do no layer matching). Still apply the future-proofing rules below if Smart Animate is planned.
- **Exclude animation-sequence frames from grouping** (name-matched chains like `Upload progress 1/5`… and any frame where a candidate layer is *visible* in a chained neighbor). A layer hidden on both sides of a connection is safe: invisible layers can't produce Smart Animate artifacts.
- **Renames must be uniform**: rename ALL occurrences of a layer name across the page in one pass, or none. Partial renames are the dangerous version.

## Hard rules (apply everywhere)

- Clone with API `clone()`, never copy-paste (drops nested symbol overrides).
- Never detach Apple/kit instances (except on an archive page being frozen; see `figma-freeze`); never edit shared masters without a blast-radius check.
- Instance internals: visibility and text are overridable; rename/reposition/group are not. Fix the project's own copy of the master instead.
- Failed `use_figma` scripts are atomic: read the error, fix, retry once.
- Every write returns node IDs; verify with a re-scan, not vibes.
- The user decides scope, checks the canvas, and rules on deletions. Claude proposes and executes.

## Report format

Findings grouped by category, each with: screen name, node id, what it is, recommended fix, and a **leave-it-alone flag** where the finding is deliberate (zz frames, diagram labels, prototype-instruction text). End with the scope question. Never roll straight into fixes.
