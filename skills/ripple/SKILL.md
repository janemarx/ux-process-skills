---
name: ripple
description: "Keep project docs in agreement with the work as it changes: a running ripple ledger while building, and a closing sweep that applies the doc updates with the user's approval. Invoke the sweep on /ripple, 'close the ripple,' 'sweep the docs,' 'update the docs,' or at the end of any work block that changed project artifacts. Also load at the START of any session that will modify project artifacts (canvas, prototype, sitemap, flows, specs, copy) so the ledger runs inline from the first change. Companion to deliverable-consistency-audit (that skill repairs docs that already disagree; this one prevents the disagreement)."
---

> **For the AI:** This skill has blanks to fill in first: `[your project instructions file]`, `[your skills folder]`, `[your skills index file]` and the brand doc if there is one. If they are still blank, don't run it yet. Offer to help the user fill in their own copy. If they have one, use that.

> **How to use this template:** Replace the `[bracketed]` placeholders with your own doc names: your project instructions file, your locked brand doc (if you have one), your skills folder and your skills index. Then edit the ripple map so each row names the docs your projects keep.

# Ripple

Docs drift when a change lands and the docs that depend on it don't hear about it. Without this skill, the user has to catch the drift, and it costs a conversation every time. This skill makes naming the ripple Claude's job and closing it a ritual, so a fresh session never inherits a doc that lies.

Why this skill exists: a wiring spec fell behind the canvas by its own admission, and a prototype build read a stale snapshot and shipped the wrong palette. Both were doc-drift failures, not design failures.

## Two modes

**Ledger mode: always on while building.** The moment a change lands on any project artifact, Claude names its ripple in one line, in chat, before moving on:

> RIPPLE: 1.4.4 grid now keyed per week → Wiring Spec (delta), User Flows v2 (UF1 step 3), copy log (new strip label)

One line, no doc edits, no discussion unless the user engages it. This is the running ledger. The user never has to be the one who remembers.

**Sweep mode: closing only, the user invokes it (/ripple).** The sweep walks the ledger and nothing else. It is NOT a vault-wide staleness scan: scanning finds pre-existing drift it has no ruling to fix, and guessing is how docs get worse.

## The sweep, step by step

1. **Collect.** Gather every RIPPLE line from the session. Ask the user once: "anything land that I didn't call?" Late entries join the ledger.
2. **Consolidate by target doc.** Three ripples touching the wiring spec = one edit pass on the wiring spec.
3. **Propose, one doc at a time.** Show the current line(s), show the targeted edit; the user approves, amends or skips. Option chips are fine here. Never a wholesale rewrite: targeted edits only, per director-mode's write rule.
4. **Apply what the user approved.** check-yourself governs every write. Respect each doc's own maintenance rules: if a doc has its own update rule, it beats this skill's edit-in-place default.
5. **Stamp.** One dated line in `[your project instructions file, e.g. <project>/CLAUDE.md]` (session history or the relevant open item), or a pointer to the handoff that carries the detail.
6. **Report.** What changed, what the user skipped (skipped ripples get logged as open, not dropped), what debt was found.

An empty ledger is a valid result. "Nothing rippled today" is a real answer; do not invent doc work to justify the sweep.

## The ripple map (lives here, not in a new doc)

When the user's projects share a skeleton, the generic dependency map lives in this skill. **Rulings in the project instructions file always override this table.** When a project deviates, the deviation is recorded there, not here.

| When this changes | These must agree |
|---|---|
| Sitemap (nodes, numbering, IA) | User flows, wiring spec, frame names on canvas, the lines in the project instructions file that say where things live |
| User/task flows | Wiring spec, sitemap cross-links, prototype behavior |
| Figma canvas: structure or wiring | Wiring spec (as a logged delta; regenerate, don't patch rows), open items in the project instructions file |
| Figma canvas: copy | Placeholder/approved copy log |
| Prototype behavior | Flows, wiring spec, moderator script: **docs fix toward the prototype** |
| Design tokens / type / motion | Design system doc; `[your locked brand doc]` is LOCKED and wins over everything |
| Research or synthesis | Personas, insight lists, case study material |
| Any ruling the user makes | Project instructions file: the ruling gets written down the day it happens |

Authority order when surfaces disagree, unless the project instructions file says otherwise: `[your locked brand doc]` → rulings in the project instructions file → Figma canvas (design of record) → prototype (test instrument; wins on *behavior* only) → everything else.

## Doc-debt: the hard rule

Pre-existing staleness discovered during a sweep (a doc already wrong before this session touched anything) is a **finding, not a license**. Log it as one dated line in the open items of the project instructions file (what disagrees with what, where found). Never silently fix it: it predates the ledger, so no ruling covers it, and fixing unruled drift is guessing. The user rules on debt like anything else.

## Boundaries

- Nothing is applied without the user's per-item approval. Skipped is a recorded state, not a failure.
- The backward check at session start (verify a doc against reality before trusting it) stays cheap: read the doc's own stamps and flags, spot-check against the artifact only when about to rely on it.
- deliverable-consistency-audit is the repair tool for docs that already disagree; ripple hands debt to it rather than duplicating it.
- A ripple that lands on a Notion mirror of a vault doc follows the mirror rule: the vault copy is the source of truth, and the mirror is updated from it, never written from chat memory.
- The skill library has its own ripple owner: curate-skill-library's new-skill checklist. A ripple landing on `[your skills folder]` or `[your skills index file]` hands off to that checklist rather than being closed here.
- If the user keeps an end-of-day session log, run /ripple first so the log can cite a closed ledger.
