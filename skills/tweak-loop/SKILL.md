---
name: tweak-loop
description: Batch design tweaks in one pass. The user dumps notes while clicking through Figma or a prototype; Claude only logs them, then draws options, takes the user's rulings and applies them all at once (HTML rebuild only when the round includes one). Use on "tweak loop", "capture round", "log these", "I'll dump tweaks", "batch these", or when the user starts listing changes to a design or prototype one after another.
---

# Tweak loop

> **For the AI:** This skill has blanks to fill in first: `[your tweak ledger]` and `[your project instructions file]`, under "Your details". If they are still blank, don't run it yet. Offer to help the user fill in their own copy. If they have one, use that. If only `[your handoff notes]` is blank, go ahead without handoff notes.

> **How to use this template:** Fill in "Your details" once: where each project's list of tweaks lives, your project instructions file, and where you keep handoff notes if you keep them. The rest works as written.

One pass for many design changes. The user gives feedback freely, in Figma or in a prototype. Claude builds nothing until the user has finished, then does the whole batch at once. A project's own tweak-loop brief and Tweak Ledger win where they are more specific.

## Your details

- **Your tweak ledger:** `[where each project's list of tweaks lives, e.g. "<project>/03 Design/Tweak Ledger.md"]`
- **Your project instructions file:** `[e.g. "<project>/CLAUDE.md"]`
- **Your handoff notes:** `[where you keep notes for the next chat, e.g. "<project>/Process/Handoffs/". Optional: if you keep none, delete the two mentions of handoff notes below]`

**Scope of a round.** Most rounds are Figma only: capture, options, rule, apply, records. Phase 5 (HTML) runs only when the project has an HTML prototype built from the canvas and the user wants it rebuilt this round. If it isn't clear which kind of round this is, ask once at the start with chips: "Figma only" / "Figma + HTML".

## Before anything
- Load the notes vault. Read `[your project instructions file]`, the newest note in `[your handoff notes]`, the Tweak Ledger (if the project has none, create `[your tweak ledger]` with the columns phase 1 fills: T-number, status, kind, source, the user's words, sitemap number, link, frame id; plus a ruling log) and the standing rulings. Do not re-ask what those answer.
- The new round starts at the ledger's next T-number.

## Phase 1 · Capture (user present)
1. If mentor feedback is part of the round, ask once where it lives, or ask the user to paste it. Log each point with Source `mentor`.
2. For each note: find the screen (read-only), then add a ledger row with status `logged`, the user's words verbatim, the sitemap number, a Figma link with the layer name as text, and the frame id.
3. Reply with one line only: `Logged T34 · 1.4.8 primary · <five words>`. No design talk, no options, no building.
4. Fact-check the note against the records. If it touches a standing ruling, log it anyway and add one line naming the ruling. Never reargue.
5. Kind: `fix` = one obvious answer that invents nothing (alignment, a misspelling, a wrong link); `call` = needs options.
6. Capture ends when the user says so ("that's all", "go", "do the options").

## Phase 2 · Options on canvas (may run unattended)
1. Show the batch list once, one line per tweak. On "go" (or the user's usual go-ahead), proceed without re-asking.
2. New page `Tweak options · sandbox <date>` next to the build page. READ ME frame at the top listing every tweak and the recommended pick.
3. Per tweak, full-size clones: Before · A · B (· C), labelled, recommended pick marked. `fix` = Before · After. Never shrink screens. Draft copy visible on the screen, labelled DRAFT. Strip links from every copy.
4. Measure the build page's links before and after: they must be identical.
5. Verify three times with fresh-context subagents. Ledger: `options drawn` plus a link to each tweak's row. Stop and give the user the page link.

## Phase 3 · The user rules
Record the user's letters verbatim with the time in the ledger's ruling log ("25 B, 26 A, 27 cut", or "yes to your recommendations"). Status `ruled` or `cut`. Anything the user redirects goes back to phase 2 for that tweak only.

## Phase 4 · Apply to the build (user present)
1. Plan-gate in a few lines: which tweaks, which frames, the link count expected after. Save a named Figma version first with the Figma MCP's `save_file_version` tool; if the tool is not there, ask the user to save one.
2. Load `check-yourself`, Figma's own `figma-use` skill (ships with the Figma plugin), `figma-mcp-helper`, and `prototype-wiring-spec` if links change. New masters go only on the file's components page.
3. Every change in the link count must be explained by a tweak. Verify three times with fresh-context subagents. Ledger: `on <build page>` with every changed and new frame id (phase 5 needs them).

A Figma-only round goes from here straight to phase 6.

## Phase 5 · HTML (only when the round includes it)
1. Back up the current prototype to a dated backup folder (`<date> - tweaks`) first.
2. Measure which frames changed instead of trusting the list. Hash every reachable frame in Figma and compare it with the raw extract the build was made from, leaving icon keys out (SVG export differs run to run). Re-read only the changed and new frames, including variables bound through component properties.
3. Rebuild the HTML prototype with the project's own build process. Unchanged screens must come out identical to the live build, with reaction targets compared by value. Keep retired frames out. Update the prototype's behavior for anything the tweaks changed (routes, default values, labels).
4. Add checks for the changed behavior, then run the new checks and the existing ones. If the project has a tap audit and a tap map, run the audit and regenerate the map.
5. Retest the changed flows: one fresh-context tester, real mouse clicks, over the flows the tweaks touch. Fix what this pass caused; list what was already there.
6. Save the files to the notes vault, check the sizes landed, and give the user the full path to the files. Ledger: `in HTML` plus a Phase 5 record. **Never deploy without the user's word** (deploys can cost hosting credits).

## Phase 6 · Records
Ripple sweep with the user's approval (Sitemap, User Flows, Design System, Copy Log where touched). Update the newest note in `[your handoff notes]` and the Last-updated line in `[your project instructions file]`.

## Context room
Phase 4 and phase 5 pull a lot of Figma data into the chat. If a chat is already long, finish the current phase, write its record in the ledger, and give the user a short paste-ready line for a fresh chat that names the brief and the ledger. Never ask the user to open a file and copy a prompt out of it.

## Guard
Once a usability session is booked, the screens being tested freeze. New notes go to the ledger for after the round.
