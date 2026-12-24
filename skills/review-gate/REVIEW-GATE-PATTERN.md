# Review-gate pattern

The review gate is where the user's judgment enters the work. Instead of approving things in a chat thread, Claude builds a small interactive HTML form, the user answers it in the browser, and the form exports markdown that the user pastes back. Claude then propagates every decision at once. This file is the canonical spec so every skill that uses the pattern produces the same format and Claude parses it back without errors.

The rule underneath it: AI proposes, the user decides. The form makes each decision discrete, fast, and auditable.

## The sorting rule comes before the schema

Every item Claude is about to put in a form belongs in one of two piles.

- **SETTLED** - a ruling, preference, or earlier answer of the user's already determines it. Not a question. Work Claude has not done yet.
- **OPEN** - two or more answers are defensible and nothing the user has said picks between them.

Only OPEN items become questions. SETTLED items collapse into one block with a single approval. The test is whether Claude can name the ruling that decided it. One ruling landing in nine files is one item, not nine.

Six to eight open questions is the ceiling. Past that it is a conversation, not a form.

## When to use a form

- tagging or confirming a batch of interview quotes or themes (synthesis)
- a design review with a list of elements to keep, change, or cut (creation)
- a set of proposed edits across a document
- any approve / deny pass over more than a handful of genuine forks

Skip the form and stay conversational when there are only one or two things to confirm, when the decision is open-ended rather than item-by-item, or when almost everything sorts as SETTLED.

## The markdown schema (canonical)

The form exports, and Claude reads back, exactly this shape:

```
## Review: <title>

### Settled
- [x] APPROVE: <n> already-ruled propagations

### Decisions
- [x] <plain question> >> <chosen option> (<note>)
- [x] <plain question> >> <chosen option>
- [ ] <plain question> >>
```

Rules:

- One item per line, starting with `- `.
- `[x]` means the user answered it. `[ ]` means they have not.
- The **Settled** block carries exactly one line: `APPROVE` or `HOLD`, or `[ ]` with neither word when the user pressed neither button. `HOLD` may carry a note naming which part is wrong.
- Nothing starts selected. The recommended option is labeled, not picked, so an untouched form exports every line as `[ ]`.
- In the **Decisions** block, `>>` separates the question from the user's answer. The text on either side is plain language, matching what the card showed.
- An optional note in parentheses at the end carries the user's reasoning or a value they typed in (a word, a number, a rewrite).
- No em-dashes anywhere.

## How Claude parses it back

- `APPROVE` on the settled block: do all of them, no further confirmation.
- `HOLD` on the settled block: stop. Ask which part is wrong. Do not propagate a partial guess.
- A decision line with an answer: do that, exactly as worded. If the answer is "something else" and the note carries a value, use the value; if the note is empty, ask.
- `[ ]` unanswered, the settled block included: hold it, do not act, and tell the user it still needs a pass.
- Propagate everything answered in one move, then report what changed.

## Legacy schema, still parsed

Older forms used a flat list with one uppercase decision token per line:

```
- [x] CUT: <item> (<note>)
- [ ] KEEP: <item>
- [x] CHANGE: <item> (<note>)
```

Tokens were `KEEP` / `CHANGE` / `CUT`, or `USE` / `IGNORE`, or `APPROVE` / `DENY`. Claude should still parse this shape when it is pasted, applying: KEEP / USE / APPROVE leave as proposed, CHANGE revise per the note (ask if the note is missing), CUT / IGNORE / DENY remove and never silently keep. Do not build new forms in this shape. It has no settled block, so it forces every propagation through a decision the user already made.

## The template

The working form is the canonical template: `assets/review-form-template.html`. Single HTML file, vanilla JavaScript, no libraries. A skill generates a copy with the settled block and the question cards filled in, keeping the export format identical to the schema above.

Every question card must render the actual text being decided on, before and after where a change is proposed. File and line references belong in small print at the bottom of the card, never in the question itself. If answering a card requires opening a file, the card is wrong.

## Notes

- Keep the form to one HTML file so it opens anywhere and can be hosted or embedded without a build step. It loads web fonts, and falls back to system fonts offline.
- The export is the point. It is how a decision moves from the user's browser into the docs and the canvas without losing what they chose and what they killed.
