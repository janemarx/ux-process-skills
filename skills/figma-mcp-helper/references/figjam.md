# Figma MCP Helper: FigJam

Part of the `figma-mcp-helper` skill. Read it at the step that needs it.

## FigJam board EDITING playbook (mined from real session transcripts)

Editing an EXISTING FigJam board is the hard case: this is where weaker models fail. Every rule below was extracted from real session transcripts (the sessions that went well: a sitemap reconciliation, a user-flows update, an affinity-cluster build; the cautionary one: a sitemap redraw that burned a whole usage limit on fix-screenshot-fix loops). Follow them in order.

1. **Load Figma's own `figma-use` skill (from the Figma MCP plugin), if installed, before any canvas call.** Confirm editor type from the URL: `figma.com/board/` = FigJam. Sticky/Connector/ShapeWithText are FigJam-only; `figma.createPage()` throws in FigJam; design-node APIs are blocked.
2. **Read before writing, including exact fill RGBs.** Recover the board's color encoding as data, never from memory. This rule exists because the one recorded color-by-memory guess put a purple border on what was supposed to be a gray box.
3. **Establish which surface is canonical** (usually the Obsidian .md; the board is the mirror). Then present a full ADD / UPDATE / STALE diff with node IDs, and ask the user about placement judgment calls BEFORE touching anything.
4. **Write in small named batches** (relabels → nodes → connectors). FigJam writes can silently no-op; batch + verify catches it.
5. **Create new nodes by cloning existing styled nodes**, never from scratch. Styling matches exactly.
6. **`clone()` lands on the CURRENT page, not the target section's page.** After cloning, verify parentage and reparent into the section at intended coordinates. Connectors resolving to shapes that aren't in the section = the "section membership ≠ visual bounds" gotcha. Applies even when you're already on the correct page, and in Design files too: reparent every clone before positioning it (see Cloning + reparenting in `references/use-figma.md`).
7. **Verify every batch two ways:** structured read (`get_figjam`) for existence/parentage + screenshot for appearance. The structured read is what catches page/parent bugs screenshots miss.
8. **Never trust eyeballed screenshots for overlap.** Run a scripted pairwise geometry audit of boxes and connector paths. This rule exists because a board that looked fine in downscaled screenshots was full of connector-through-box crossings. Connector bounding boxes give false positives on arcing lines: check the path, not the bbox.
9. **Connector discipline:** never route a connector through a stack to reach a lower box. Prefer group-boxes around clusters with few inter-group lines. Replace long cross-board connectors with short "→ see X" text refs.
10. **Layout hygiene:** uniform stack gaps (14px worked), shrink section bounds to content.
11. **New content goes in its own sibling section in probed clear space**, with its own legend. List pages first: the target section may not be on the default page.
12. **Never delete content nodes.** Recolor/relabel/reparent stale ones; only connectors get deleted. After writing, spot-check neighboring nodes are byte-identical. Don't touch anything not explicitly approved; flag leftovers instead.
13. **Budget discipline: measure first, fix once.** Repeated screenshot→fix loops are what burn usage limits and trust. When the user says stop, stop completely.

Provenance note: transcripts do not record which model ran which session, so these rules are technique, not model magic. A model that follows them reproduces the good sessions.

## FigJam flow-board spacing

This section exists because Claude laid out a user-flow board with even 160–200px gaps everywhere, the result read as cramped and unclear, and the whole board was respaced by hand. The numbers below were read off that hand-spaced canvas. Use them as the default for every flow or task-flow board, and re-measure against the user's canvas if they adjust again.

**Straight runs.** Box to next box, or box to diamond, in a vertical chain: **70–80px** gap (70 on one lane, 72–80 on another). Not 160. Not 200.

**Branches out of a diamond.** A box that a diamond's *side* arrow feeds (yes/no leaving left or right) starts **28–40px below the diamond's bottom edge**, so the arrow drops a short distance and the box reads as the diamond's child. Boxes fed from a diamond's *bottom* keep the 70px gap. Where three branches fan out, the two side boxes sit 28px below the diamond and the middle box 70px below, so the labeled middle arrow has room: the row is deliberately not level.

**Boxes that hang off a diamond's sides** (for example, two action boxes off a "how to send it" diamond) sit with their **top edge level with the diamond's bottom edge** (0px), because their arrows leave from the diamond's side tips, not its bottom.

**Labeled long arrows** get extra room: **~110px** for a one-word label (yes), **~200px** where the arrow carries a longer label or turns (for example, a "no" that runs from a diamond down to a form).

**Merges into one box** from two branches: **~115px** above the merge box (for example, several Done screens into one response screen), and the same ~115 from that box to the end terminal.

**Annotations.** Aligned to the **top edge of the box they describe**, 30–40px to its right. Never below the box, never straddling an arrow. This rule exists because every note Claude placed under or beside-and-below a box had to be moved up to its top edge by hand.

**Side boxes fed by a loop** (the Error box fed by "no", returning "try again"): pushed **~100px right of the diamond's tip** so the label sits in clear space; widen the lane and the section to make room rather than squeeze the box.

**Terminals.** Start pill 64px tall, ~150px above the first row; two entry arrows drop from its bottom into the *top* of each entry box (magnets BOTTOM → TOP), never into their sides.

**Connector magnets are set explicitly on every arrow.** AUTO routing is what produced the side-entries and shared tips the user disliked. Standing pattern: chain arrows BOTTOM → TOP; a diamond's branches LEFT/RIGHT → TOP of the child; loops back up run from a free tip to a free tip (for example, a "no" loop runs from the TOP of the lower diamond to the BOTTOM of the upper one, a straight vertical between them); a return from a side box enters the target's side (RIGHT/LEFT), and the side that receives a return gets nothing else.

**Diagnostics to run before saying a board is done.** (1) Pairwise bbox audit of boxes and text notes: zero overlaps. (2) Every connector's two endpoints inside the section. (3) Screenshot the *section* with `contentsOnly: true`: a screenshot of a single box or lane container omits every connector, so it proves nothing about arrows. (4) A fresh-context reviewer subagent reading the section cold, reporting arrows that pass through boxes or notes, shared tips, labels on edges, and boxes with no incoming arrow. Use three checks, not one.

### Two connector traps from a sitemap rebuild

- **A connector cloned from another connector keeps drawing from its original start box** even after `connectorStart` is reassigned and reads back correctly. A reviewer saw every arrow that should have left one box leaving Home instead. Fix: `figma.createConnector()` fresh, set both endpoints with explicit magnets, `connectorLineType = 'ELBOWED'`, `connectorEndStrokeCap = 'ARROW_LINES'`, then copy stroke/weight/dash by value. Never clone connectors.
- **A connector's bounding box is unreliable as evidence of its route** (a routed-through-Home arrow reported y at the Home bar, a correct one reported the same). Judge routes from the section screenshot and the reviewer, not from `x/y/width/height`.
