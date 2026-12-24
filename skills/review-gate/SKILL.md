---
name: review-gate
description: "Build an interactive HTML review form whenever the user needs to rule on a batch of items, then read their marked-up answers back from pasted markdown. Use this skill whenever a step produces a list the user has to approve, tag, or triage: confirming interview themes or quotes (synthesis), a keep/change/cut design review, a set of proposed edits across a document, or any approve/deny pass over more than a handful of items. Trigger on phrases like \"let me review these,\" \"give me a form,\" \"keep change cut,\" \"approve or deny,\" \"let me mark these up,\" \"build me the review form,\" or any moment Claude is about to ask the user to confirm many discrete decisions in a chat thread. The skill replaces the thread with a form the user marks in the browser and exports to markdown. The hard rule: AI proposes, the user decides. Claude fills the form with proposals; the user's marks are the source of truth. Follows the schema in REVIEW-GATE-PATTERN.md so the paste-back parses cleanly every time."
---

# review-gate

This skill turns an approval step into a form instead of a chat thread. Claude
sorts the work into what the user has already decided and what is still open,
builds a form, the user marks the open questions, the
form exports markdown, and Claude propagates every decision at once.

The point is the gate. It is where the user's judgment enters the work, made
discrete, fast, and auditable. AI proposes, the user decides.

## The sorting step comes first, and it is the whole skill

**Before building anything, sort every item into one of two piles.**

- **SETTLED.** The user's existing rulings, preferences, or earlier answers already
  determine this. It is not a question. It is work Claude has not done yet.
- **OPEN.** Two or more answers are defensible and nothing the user has
  said picks between them.

Only the OPEN pile becomes questions. The SETTLED pile becomes one closed block
with a single Approve all or Hold.

**How to test which pile an item is in.** Ask: *can I name the ruling, the
preference, or the message where the user already answered this?* If yes, it is
SETTLED, even if the item appears in nine files. Nine files is one decision
arriving in nine places, not nine decisions.

If an item is SETTLED, putting it in the question pile makes the user re-decide
something they already decided. It reads as Claude not having listened, and it
is a reason forms get abandoned mid-way.

**The ratio is the health check.** If most items land in OPEN, Claude has not
finished thinking. Go back and derive more before handing the user anything.

## Hard limits on the form

- **Six to eight open questions, maximum.** Past that, Claude is outsourcing
  judgment. If there are twenty real forks, that is a conversation or a
  director-mode sequence, not a form.
- **Show the line, never cite it.** Every question renders the actual text,
  before and after where a change is proposed. `FS 52` or `Design System 268` is
  a lookup task, and a form that makes the user open a file to answer it has failed.
  File and line go in small grey print at the bottom of the card, for the trail
  only.
- **Plain language in the question.** The card headline is a sentence a person
  could answer, not an index into Claude's notes. "A project goal promises no
  configuration, and the member screen is configuration" beats "PG 34 scope
  mismatch."
- **One question per card.** Two to three big option buttons, the recommended
  one marked, an optional note field.
- **No em-dashes** in the form copy or the exported markdown.

## When to use a form at all

Use one when there are several genuine forks and the decisions are structured:

- tagging or confirming a batch of interview quotes or themes
- a design review: keep, change, or cut a list of elements
- a set of proposed edits across a document
- any approve / deny pass over more than a handful of items

Skip it for one or two trivial confirms, or open-ended decisions that are not
item-by-item. Do not build a form to avoid a real conversation. Do not build a
form whose items are mostly SETTLED, which is just a slow way of asking the user
to repeat themselves.

## Format and palette

Default to a single HTML file. The template ships with a default palette
(Manrope, Space Mono, warm neutrals); swap the CSS variables for your own. The
form exists because dense prose is hard to read, so it has to read at a glance.

Render inline in the chat only when the user asks for inline. Either way the form
ends in the same exportable markdown.

## How to run it

1. **Sort** every item into SETTLED and OPEN per the rules above. Name the
   ruling behind each SETTLED item to yourself; if you cannot, it is OPEN.
2. Read `REVIEW-GATE-PATTERN.md` for the markdown schema and parse rules.
3. Fill a copy of `assets/review-form-template.html`: the SETTLED block gets
   grouped counts and an expandable list of the actual lines; each OPEN item
   gets a card with rendered before/after and buttons. Nothing starts selected.
4. Hand the user the form. They approve or hold the settled block, answer the open
   questions, add notes, and click Copy.
5. Parse the paste-back per the schema. Propagate everything in one move, then
   report what changed.

## Hard rules

- The user's marks are the source of truth. Do not override a decision because you
  disagree. Name a concern as a note on the card and let the user decide.
- Never put a SETTLED item in the question pile.
- Never make a question that requires leaving the form to answer.
- Keep the form to one HTML file so it opens anywhere. It loads web fonts, and
  falls back to system fonts offline.
- Do not fabricate items. Every row traces to something from the current step.
- If the user holds the settled block instead of approving it, stop and ask which
  part is wrong. Do not propagate a partial guess.

## Files

- `assets/review-form-template.html` - the working template, vanilla JS, no
  libraries. Generate a filled copy per use.
- `REVIEW-GATE-PATTERN.md` - the schema and parse rules.
- Palette: the template ships with a default palette (Manrope, Space Mono,
  warm neutrals); swap the CSS variables for your own.

## Why the sorting step exists

This rule exists because a consistency audit once put every finding into the
form as a keep/change/cut row in Claude's own file-and-line notation, when most
of them were propagations of rulings the user had already made. The form was
unreadable, slow, and made the user re-rule settled work. The sorting step is
the fix.
