---
name: sorting-board
description: "Turn any set of items into an interactive drag-and-drop sorting board so the user ranks, tiers, or triages them themselves, then fold their arrangement back into the deliverable. Use whenever the user has a batch to prioritize or bucket, like a feature set (Now/Next/Later/Cut), research themes, a backlog, a roadmap, a content calendar, or any \"which bucket does this go in.\" Trigger on \"sorting board,\" \"prioritize these,\" \"rank these,\" \"tier these,\" \"feature set,\" \"Now/Next/Later,\" \"let me drag them around,\" \"which bucket,\" \"help me sort,\" or any moment Claude is about to hand the user a pre-decided priority list to react to. Hard rule, AI proposes a starting arrangement with a one-line rationale per item, the user decides on the board, and Claude never pre-bakes priority behind the curtain. Builds a single HTML board (needs internet for SortableJS and fonts) with drag-and-drop, live counts and export-to-markdown, then folds the result back in, keeping prior versions."
---

# Sorting Board

A reusable way to let the user **drive** a prioritization or triage decision instead of reacting to a finished list. Claude does the gathering and proposes a starting arrangement; the user sorts it by hand on a drag-and-drop board; Claude folds the user's result back into the deliverable. It works for any item set and any buckets.

## The one rule that matters

**AI proposes, the user decides, and the proposing happens in the open.** Claude assigns a starting bucket and a one-line rationale to each item, but hands it straight to the board for the user to rule on. Claude does **not** write a finished prose deliverable first and present it for reaction. The board is the decision surface; the user's marks are the source of truth.

This rule exists because Claude once built the whole deliverable behind the curtain and the user had to stop it and reclaim the calls. Don't repeat that. Lead with the board.

## The loop

1. **Gather the items from source, don't invent them.** Pull from the real docs (sitemap, flows, research, backlog, the project's `CLAUDE.md`). If the set isn't clear, ask the user what's in scope before building.
2. **Draft a starting arrangement.** For each item: a short title, a **plain-language description** (one line, normal words, not jargon: "the tap that starts a reschedule," not "reschedule trigger affordance"), a default bucket, and a one-line rationale tying it to evidence where there is any (an insight, a persona, a competitor, a constraint).
3. **Build the board and hand it over immediately.** Copy `board-template.html`, fill in the `BUCKETS` and `ITEMS` config, save it into the project folder, and present it. Do not write the polished deliverable yet.
4. **Director-mode the close calls.** Surface only the contested placements (2 to 4 option chips each, with a recommendation). Let the user rule. Settle one thing at a time. See the `director-mode` skill.
5. **The user sorts on the board and hits Export.** They paste the exported markdown back into chat. If the export says no card was moved, ask whether the starting order is their answer before you fold it in.
6. **Fold it back in.** Update the real deliverable to match the user's arrangement, then reconcile **every surface** that holds the same content (the source `.md`, the turn-in `.html`, any Figma version, the project `CLAUDE.md` / sitemap). Preserve prior versions: never overwrite a v1 the assignment may still reference. See `deliverable-consistency-audit` and `check-yourself`.

## What the board includes

The template includes what designers asked for once they had a board in front of them:

- **Drag between buckets and reorder within a bucket** (SortableJS, smooth, not native HTML5 drag).
- **A plain-language description in every card**, not just the title. This is non-negotiable; titles alone don't tell the user what they're looking at.
- **Live counts** per bucket in the column header.
- **A "spine" marker** (star) for the single most load-bearing item, if there is one.
- **localStorage persistence**, so the user's layout survives a reload.
- **Export to markdown**, grouped by bucket in the chosen order, copied to clipboard. This is the bridge back to the deliverable (a browser file cannot write to the user's notes vault, so the loop is sort, export, paste back).
- **Reset to the starting baseline.**
- The template ships with a default palette (Manrope, Space Mono, warm neutrals); swap the CSS variables for your own. The board doubles as a portfolio-friendly artifact.

## Customization knobs

All at the top of `board-template.html`:

- **`BUCKETS`**: the columns. Default is Now / Next / Later / Cut, each with its own fill, border, and text colors. Rename, recolor, add, or remove. A "cut" style (dashed border, struck-through title) is available via a flag.
- **`ITEMS`**: the cards, `{ id, title, desc, bucket, spine }`. `spine: true` adds the star.
- **`STORAGE_KEY`**: bump it per project so boards don't share saved state.
- **`TITLE` / `SUBTITLE`**: the board header.

## House rules

- **Plain descriptions, never jargon.** If a junior could not tell what the item is from the card, rewrite it.
- **Don't pre-decide behind the curtain.** Propose in the open, on the board.
- **Preserve prior versions** when folding back. Duplicate, then update. Never overwrite a v1.
- **Reconcile all surfaces** after a sort, or they drift. A feature set in three places that disagree is worse than one.
- **For feature sets specifically:** the useful test for the top bucket is "is this on the one complete journey I will prototype and test," not "is this important." End-to-end framing beats abstract importance. (Generalize this per project: the top bucket is the thing that ships or gets tested first, not just the highest-value pile.)

## Cross-references

- `director-mode`: for ruling on the contested placements.
- `review-gate`: the cousin for approve/deny/keep-change-cut passes (this skill is drag-to-retier, that one is mark-and-confirm).
- `deliverable-consistency-audit`: for the fold-back reconciliation across surfaces.
- Palette: the template ships with a default palette (Manrope, Space Mono, warm neutrals); swap the CSS variables for your own.
- `check-yourself`: before overwriting anything when folding back.

## Files

- `board-template.html`: the reusable board. Copy it, fill in `BUCKETS` and `ITEMS`, save to the project folder, present it.
