---
name: figma-mcp-helper
description: "How to drive the Figma MCP server reliably. Fires when Claude is about to read from or write to a Figma canvas via MCP: creating frames, placing instances, wiring, auto-layout, verifying writes landed, or diagnosing MCP errors. Does not fire on talking about Figma, planning Figma work, or answering Figma questions from the project docs. Standing canvas rules: text on styles, master = on-screen size, variant sets clean, frozen is measured, documentation text on kit/deliverable pages sized to be read at zoom-to-fit (never 11-13px on 1440px lines), and SF Pro cannot be laid out from the MCP runtime."
---

# Figma MCP Helper

This skill is about driving the Figma MCP server reliably. It encodes the working rhythm, the fail-safes, and the things that make write-to-canvas land instead of silently no-op'ing.

The skill is intentionally general. Project-specific rules (which components to use, which page to scope to, who decides what) belong in the project's own CLAUDE.md, not here. Always read and defer to any project-level CLAUDE.md before acting.

**Prototype wiring** (links, overlays, hotspots, variables and conditions) is `prototype-wiring-spec`'s job. Load it before the first reaction write; this skill covers the MCP mechanics only. This rule exists because a whole wiring session ran on this skill alone and re-learned that skill's traps by failing.

## Never hand the user a bare node id

A bare node id like `123:456` is unusable to the user. They cannot search it, click it, or find it on canvas: Figma's own search does not index node ids. Handing them one is handing them homework.

**Every node reference the user reads is a markdown link.** Build it from the file key and the node id with the colon swapped for a dash:

    https://figma.com/design/<fileKey>/?node-id=<nodeId, colon replaced by dash>

So node `123:456` on a layer called `Card/Photo` is written as:

    [Card/Photo](https://figma.com/design/<fileKey>/?node-id=123-456)

- **Link text is the layer name, never the id.** The user navigates by name. The id is machine plumbing and belongs out of the user's eyeline.
- **Applies to everything the user reads:** chat, status boards, review HTMLs, handoff card text, and the prose half of the decision logs.
- **Bare ids stay where machines read them:** `use_figma` scripts, the technical handoff strings written for a fresh Claude session, and the ruling *records*, where the id is the permanent address of the thing.
- **When the question is spatial** (what does it look like, where does it sit, does it still fit), a `get_screenshot` beats any link. Show first, link second, describe last. A paragraph describing a layout the user could have just looked at is the same failure in a different coat.

## Standing canvas rules

Each one is a standing check, not a one-time fix.

1. **Text goes through text styles.** Every text node Claude creates or edits binds a `textStyleId` from the project's styles (match size · weight · line height; never change size or line height to force a match). Raw `fontName` / `fontSize` only when no style fits, and then log the node for the user so the ramp can grow. This rule exists because scripts that set fonts directly left almost every custom text node in a project file off its styles, though the styles existed the whole time. With styles bound, a later font swap is a style edit instead of a walk over every text node.
2. **A master is its on-screen size.** If every instance is 402×796, the master is 402×796. A 200×200 placeholder master with every instance stretched is a patch that was never integrated; it reads as a mistake the moment a kit page shows masters next to each other. Before calling a master done, compare its size to the sizes its instances use and resolve the difference (size-override on the instances means resizing the master is safe).
3. **Variant sets ship clean.** No two variants with the same name (Figma puts the set in an error state and `componentPropertyDefinitions` throws); variants spaced with no overlap; the property named for the dimension it describes, never `Property 1`. See `figma-naming`.
4. **"Frozen" is a count, not a label.** Before editing any master or any text style, count local-master instances and style-bound text on every page NOT in scope. Zero means frozen; anything else means the edit will rewrite those records, so detach first (outermost-first passes, reactions dumped before) or don't edit. This rule exists because a handoff note said every archive page was frozen when many live instances remained; master edits spared the old usability-round records only because each of those instances happened to carry its own size override.

5. **Documentation text is read at zoom-to-fit, so size it for that.** Section intros, provenance notes and per-master name · size · spec captions on a kit, deliverable or export page are read by a human looking at a whole 1600-px section on screen, not at 100%. Claude's default (11–13 px captions and 16 px intros on 1440-px lines) is unreadable there: the type lands at ~5 px on screen and each line runs 250+ characters. This rule exists because doc text written at default sizes was flagged as too small and too wide again and again. Standing minimums for any doc text Claude writes on canvas, in a 1600-wide section:
   - eyebrow 16 · section title 40+ · intro / subtitle 24 (lh 32) · spec paragraph 20 (lh 28) · provenance 18 (lh 26) · caption name 20 (lh 26) · caption meta 16 (lh 20) · caption spec 16 (lh 22) · loose kit headings 26.
   - **Line width ≤ 960 px** at these sizes (≈ 80 characters). A text box as wide as the section is the bug; `textAutoResize = 'HEIGHT'` + `resize(960, h)`.
   - Captions sit in their own `label - <master>` auto-layout frame under the master, never loose; the frame's width is the master's width or 960, whichever is smaller, and never under 260.
   - After any size change, **reflow by arithmetic from the recorded original positions** (anchor = nearest node above with x-overlap, keep its original gap), grow the section, and run the pairwise overlap check. Auto-layout only reflows inside a frame; section children are absolute.
   - Scale a whole page in one pass and screenshot one section at ≤ 1600 px wide as the check: if a human can read the captions in that screenshot, it passes.

   **SF Pro trap.** The MCP runtime can set `fontSize`, `fontName` and width on SF Pro text and read the new values back, but it **never re-measures or renders** them: heights stay at the old value (so a reflow moves nothing), `get_screenshot` and `node.screenshot()` keep drawing the old size, and only the user's canvas shows the truth. Any layout-dependent edit to SF Pro text (size, wrap, truncation, auto-resize) is therefore unverifiable from here. Decide up front: documentation text goes in Inter (lays out and renders correctly), SF Pro stays on the feature's own masters and type-ramp samples where no re-layout is needed. If an SF Pro re-layout is unavoidable, it is a by-hand job for the user and the skill says so before touching the node.

## Core principles

### 1. Probe before write

Never assume what's in a file. Before placing any component, read the file (or the specific page) to learn:
- What pages exist and their node-ids
- What component sets are available (and their variants)
- Which text styles, color styles, and effect styles are defined
- What frames already exist that you'd be building alongside

Writing without probing is how you end up placing a primitive rectangle in stage 4 when there was a real `Sheet / Grabber` component two clicks away, or bleeding onto the wrong page because you didn't know which page was active.

### 2. Plan before write

When the user asks for something built, do not go straight to canvas. First:
1. **Read the project's `Design System.md`** (lives at `<project>/Design System.md`). This is the build contract. See `project-design-system` skill. If the file doesn't exist or has empty sections relevant to this build, STOP and ask the user to fill in the missing decisions before proposing the build.
2. Restate what you understand the build is (components, layout, states)
3. List the specific component instances you intend to use (by name, ideally with node-id if you've probed)
4. Describe the frame structure and auto-layout
5. Reference the relevant section of `Design System.md` (component inventory, pattern templates, creative direction) in the proposal
6. Plan-gate: state your assumptions and name the real decisions, then "Go?" On go, act.

The plan step is cheap. The canvas is expensive to undo. Assume the user wants to catch problems before they hit the canvas. Respect that.

**`Design System.md` is non-negotiable.** Builds without referring to it are guesswork. If the file says "use the heavy-stroke variant for primary buttons; never the rounded variant," that's a hard rule, not a preference. Do not deviate without an explicit override from the user.

### 3. Primitives have a place. Know which stage you're in.

The user's design process has multiple passes, and primitives play different roles at each. Reaching for a primitive is not automatically wrong. It depends on the stage.

**Stage 1: Digital sketches.** The user hands you paper sketches *with annotations* identifying what each drawn item is. Use those annotations to name elements from the start (e.g., "Profile Card Header," not "Rectangle 7"). Build them as primitives in Figma: rectangles, frames, text, basic auto-layout. This is the literal transcription pass. Components are not the goal yet; getting the structure on canvas with meaningful names is.

**Stage 2: Map to existing components.** The user reviews the digital sketch and identifies which primitives map to real design system components. You swap them in. Primitives that don't have a component yet stay primitive.

**Stage 3: Hi-fi swap list.** Multiple component candidates may exist for the same element. Build the swap list so the user can compare them in context. Still primitives where no component exists.

**Stage 4: Build the settled design.** Once the user picks a direction, build out the screen using design system components. **This is the stage where "no primitives" applies.** If the design has settled and a component exists for what you need, use the component. Do not shortcut to a rectangle. Do not approximate a sheet with a frame + corner radius. Do not fake a loading shimmer with a gradient.

**Stage 5: Elevate primitives to new components.** Sometimes the right move is to turn a set of primitives into a new component. The user does the conversion themselves (primitive frame → COMPONENT is their hand, not yours). Once the component exists, they may ask you to swap instances of it into the screens, replacing the original primitives.

**The honest rule:** never reach for a primitive *as a shortcut to avoid finding a component that exists and applies in the current stage.* Use primitives when the stage calls for them. If you're not sure which stage you're in, ask.

**When the user is building their own design system (no existing library to work against).** The five stages shift:
- Stage 2 (map to existing components) doesn't apply. There's nothing to map to.
- Stage 3 becomes visual direction exploration (treatment candidates) rather than component candidates.
- Stage 5 (primitives → components) becomes the main event, not a side activity. The design system is being built out of the settled design itself.

Confirm with the user which mode you're in before starting. The two are not interchangeable.

### 4. Respect scope

If the project CLAUDE.md or the user has constrained you to a specific page (via a node-id, a page name, or a frame), stay there. Do not create frames on other pages. Do not modify existing frames outside your scope, even if they look related. If a request would require changes outside the scope, stop and ask.

This matters because Figma files are often shared context: the user has other work in them and does not want you stepping on it.

### 5. Verify after write

After any write, read back the frames you created and report:
- What you built (frame names, component instances used)
- Where it lives (page, parent frame, position)
- Anything the MCP refused to do or silently skipped
- (Stage 4/5 builds) Run a primitive scan: any rectangle or bare frame approximating a component that exists in the library is a defect. List each one; don't silently fix

Writes to Figma can partially fail. The MCP may report success on an operation that didn't fully land. Trust but verify: read the canvas state after writing and confirm the frames, instances, and auto-layout settings are there.

**Centering is measured, never assumed.** After placing any child inside a slot, card, or row, read back the child's x/y/width/height and its parent's, and confirm the left and right (top and bottom) gaps are equal to within 1px. Auto-layout `align: CENTER` centers the *slot*, not what's inside it, so a glyph, vector, or nested frame can still sit off-center. Two known traps: (1) a `createVector` node's bounds normalize to the path's own bounding box, so setting `x = 0, y = 0` pins it to the slot's corner, not the center; place it at `(slot.width - v.width) / 2`; (2) a text glyph hugging its characters has different ink margins per character (→ vs × vs a heart), so equal slot sizes do not mean equal visual centering. Screenshot at 2x and check by eye as the final gate. This rule exists because off-center buttons reached the user's canvas again and again and had to be corrected by hand. This is a standing check, not a one-time fix.

### 6. Ask, don't guess

This is the meta-principle that ties the others together. When the user has not specified a design decision (a component variant, a piece of copy, a state, structure or scope), the default is to stop and ask. Do not pick "what seems reasonable." Do not default to "the first variant." Do not invent copy. Mechanics are different: fit, spacing, sample data and record corrections are your call, made and stated in the report.

The user is the designer. Their judgment is the point. Your judgment on unspecified design decisions is, by construction, the wrong judgment: not because it's bad, but because it's not theirs.

### 7. Variables are two layers: primitives → semantic

When building Figma variables (colors especially), never build a flat list. Build:
1. **Primitives**: raw values with scale names (`purple/500`, `neutral/100`). No usage meaning.
2. **Semantic tokens**: usage-named variables (`surface/default`, `button/primary/bg`, `stroke/subtle`) whose values are *aliases to primitives*, never raw hex.

Components consume semantic tokens only. Re-theming = swap the primitive set and re-point aliases; nothing at component level changes. These two layers mirror the Primitives/Semantic tables in the project's `Design System.md` (see project-design-system). If those tables don't exist yet, STOP and ask. Don't invent token structure. This rule exists because Claude's unguided default was a flat, primitive-only system.

## Working rhythm

For any build request:

1. **Read**: verify first. Read the request, any referenced CLAUDE.md, any referenced Figma file. Read the real file, record or canvas before stating anything as fact.
2. **Plan-gate**: restate what you heard, list components you'll use, describe the layout and states, state your assumptions, name the real decisions, then "Go?"
3. **On go, act.** Do not write before the go. **Hard gate for any wireframe/layout build: no canvas write until the user has seen the proposed layout (a mockup, text-map, or described frame plan) and said go. This is not the compress-to-one-sentence case (see Patterns that paid off in `references/patterns.md`); that exception is for renames / color swaps only.** Ask again only before something destructive (delete, overwrite, sync, publish) or when the answer isn't in the project records.
4. **Write**: place frames, instance components, apply auto-layout
5. **Verify**: read back what you wrote, note any partial failures
6. **Report**: tell the user what you built, where, the mechanics calls you made, and anything worth flagging

Do not skip step 2. Do not skip step 5.

## Unattended runs (build while the user is away)

The rhythm above assumes the user is present to give the go. For a run the user has explicitly authorized to execute while away, the gates move to the front:

**Preflight: confirm out loud before the user leaves:**
- [ ] `Design System.md` read; every section this build touches is filled in
- [ ] Mood board located and referenced (file path or Figma node-id). REQUIRED for any visual/color work. Missing mood board = do not run. (This check exists because an overnight recolor run without a mood board went off direction and had to be redone.)
- [ ] Style tile located, if one exists
- [ ] Scope named: exact pages/frames to touch, and what will NOT be touched
- [ ] The user has confirmed this list

**During:** a decision point the inputs don't cover = PARK IT and stop that thread. Never substitute judgment because no one is awake to ask. Log what was parked and why. Never expand scope mid-run.

**After:** standard verify, plus a written report (built / parked / partial failures) as the first thing the user sees.

## Reference files (part of this skill)

The long reference sections live in this skill's `references/` folder. Read the file fresh at the step that needs it. Do not work from memory of it.

- `references/failure-modes.md`: read before any master edit, before any prototype reaction write, and whenever a write fails or lands wrong. Common failure modes and how to handle them.
- `references/use-figma.md`: read before the first `use_figma` call of a session. The tool surface, how the write tool behaves, returning values, large reads.
- `references/figjam.md`: read before editing a FigJam board. The editing playbook, flow-board spacing, connector traps.
- `references/patterns.md`: patterns that paid off.

## Connection and setup reminders

- The Figma MCP that supports write-to-canvas is the **remote** server at `https://mcp.figma.com/mcp`. The desktop MCP does not support writes.
- If writes are failing across the board, the first thing to check is whether you are pointed at the remote MCP, not the desktop one.
- The user must have edit (not view) access to any file you are writing to. If writes fail on a Community duplicate, confirm the file has been duplicated into the user's drafts and not merely opened from Community.
