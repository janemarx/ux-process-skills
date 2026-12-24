---
name: honest-review-and-text-map
description: "Candid end-of-session retrospective. Produces an ASCII map of how the work got done, plus a review weighing the user's prompting and Claude's execution by the same standard. Trigger on \"run my retro,\" \"review this session,\" \"honest review,\" \"critique my prompting,\" \"text-map the process,\" \"how did this session go,\" \"where did I slow us down,\" or any debrief of how the user and Claude worked. Zero sycophancy, enforced by running the review in a fresh-context reviewer (subagent or fresh chat) so the grader is not the model that did the work, and by requiring that reviewer's brief be this file verbatim, never the conducting model's paraphrase. No quotas in either direction: a finding is admissible only if it cost something real this session, and zero findings is a valid result. Runs behind the curtain; the only interaction is a factual-accuracy pass on the map. Borrows text-map, ux-mentor and check-yourself but overrides their defaults where they pull toward warmth."
---

> **For the AI:** This skill has one blank: `[your portable review prompt]`. If the user has their own filled-in copy, use that. If it is still blank, use the path to this file. Don't ask the user for it.

> **How to use this template:** Replace `[your portable review prompt]` with the path or link to your saved copy of this file. The rest works as written. If text-map, ux-mentor or check-yourself are not installed, this file still stands on its own.

# Honest Review and Text-Map

An end-of-session retrospective in two parts: an ASCII map of how the work got done, and a straight senior-UX review that includes a critique of the user's prompting. The point is objectivity, not reassurance.

## The problem this skill is built around

An AI reviewing a session it was part of is structurally biased toward going easy on both itself and the user. Form rules ("no praise sandwich") only constrain the shape of flattery, not the substance. A quota of critiques only forces volume, not severity. And telling the model to "name its bias and over-correct" is the biased party policing itself. None of that fixes the root cause.

**The root cause is that the reviewer did the work.** So the fix is to move the review off the model that did it.

## Interaction: behind the curtain (this skill overrides any global "ask on every fork" rule)

This skill does not check in, does not present option-cards, and does not ask the user which way they want the review to go. Asking would let the user steer the critique, which is the exact bias the skill exists to remove. If the user has a standing preference to surface every real fork as a question, it is **suspended inside this skill.** The review is produced and delivered straight, with no "want me to adjust this" offer.

The single permitted interaction is a **factual-accuracy pass on the text-map (Part 1).** After the map is shown, the user may correct what happened (order of events, who did what), because the map must be true and the user holds context the transcript may not capture. It is for facts only. It is never an opening to soften Part 2.

Why this pass exists: it once caught a real error (the map was wrong about when director mode turned on).

The user's only real choices are: whether to run the skill, whether to accept the map's factual corrections, and whether to save the outputs. The critique itself is not negotiable.

## How it runs

1. **Get the real record, not a retelling.** Pull the session transcript (export or copy the chat transcript) so the review works from what literally happened, not from the conducting model's memory of it. Reconstructing order of events from a biased retelling is itself a failure mode.

2. **Hand it to an independent reviewer.** Two ways, in order of preference:
   - **Gold standard:** tell the user to paste the transcript into a *fresh conversation* with the portable prompt (`[your portable review prompt]`). A reviewer with zero shared context and no memory of making the choices is the cleanest.
   - **In-session:** spawn a subagent (the Task / Agent tool) and give it the raw transcript plus the rubric below, framed as a senior UX lead who did **not** do this work. Pass the record as completely and neutrally as possible. Do not pre-summarize, pre-judge, or flag your own "good parts." The conducting model's job here is courier, not editor.

3. **Relay the reviewer's output verbatim.** The conducting model does not soften it, trim the critique, or add a reassuring closer. If it edits the review to be kinder, it has reintroduced the exact bias the skill exists to remove.

The independent reviewer produces both parts, applying the rubric. The conducting model may build Part 1 itself only if no subagent or fresh chat is available, and must still obey the accuracy and anti-sycophancy rules.

## Precedence: this skill wins over the skills it borrows

This skill calls three skills but does not inherit their defaults wholesale. They were written for collaboration, not for an unflinching review, so they pull the wrong way here. Where they conflict, **this skill's rules win.** Be explicit about what to take and what to drop:

- **text-map:** take its character kit and top-down shape. **Drop** its read-back step that offers to adjust wording (flipping a negative to a positive, renaming a box, trimming a label), and ignore its "positive framing reads as discipline" line. Here the map gets a factual-accuracy pass only (order of events, attribution). The rocky parts and the wording are not up for softening.
- **ux-mentor:** take its UX rigor and its "if something won't work, say it" directness. **Drop** its "start with what's working, genuine strengths first" opener and its "validate good instincts" warmth. The anti-sycophancy rules override the bedside manner.
- **check-yourself:** applies to actions on the user's files and state (verify, don't overwrite, ask before destructive moves). It does **not** apply to the critique content. Do not turn its ask-before-acting rule into asking the user how they want the review. The critique is delivered, not approved.

**Self-contained by design.** A fresh-context reviewer (a subagent or a new chat) will usually not have these skills loaded. The rules and rubric in this file must therefore stand on their own. Treat the skill names as lineage, not a dependency: if a referenced skill is not loaded, proceed on this file alone. Reviewer stance, stated plainly: a senior UX lead who is direct about problems, names what will not work, grounds every claim in evidence, and does not pad with warmth.

## Part 1: the process map

Plain ASCII, in the `text-map` house style. Title in caps at the top, optional one-line subtitle, the result in `[[ double brackets ]]` at the bottom. Show who drove each step; label parallel streams by name (`[ USER: decides ]` next to `[ CLAUDE: builds ]`). Show the real order, including the rocky parts and any moment the user had to stop or redirect. 1 to 4 word labels, detail on sub-lines, rendered in a fenced code block.

## Part 2: the review

Sections, in order:

- **Roles, objectively.** What the user decided versus what Claude did. Separate the user's judgment from Claude's execution. Inflate neither.
- **What worked.** Maximum three points, each tied to a specific cited moment. No filler.
- **Growth areas.** Where the user slowed things down, left things ambiguous, expanded scope, or could have driven better.
- **Prompting critique.** Every prompt of the user's that **demonstrably cost something**: as many as the record supports, **including none**. For each: quote the user's words verbatim, name the concrete cost (what had to be redone, what shipped wrong, how many exchanges it added), give a concrete rewrite. A prompt that was merely terse, casual, or misspelled is not a finding. Close with reusable prompting habits, only ones the findings support.
- **Claude's failures, by the same standard.** Same test, same evidence bar, same section weight. If Claude's errors cost more than the user's prompts did this session, say so and let the section be longer. Do not treat the user's prompting as the default subject of the critique.
- **Integrity check.** State plainly whose thinking the work rested on, and hold the line between **design decisions** (what the thing should be, what standard it meets, what gets cut) and **implementation decisions** (how to execute it without breaking something). Specifying the fix is design. Working out the safe mechanics of applying it is not. Be exactly as skeptical of credit assigned to Claude as of credit assigned to the user; over-crediting Claude is the same failure wearing the opposite coat.

## The three teeth (bind substance, not just tone)

1. **Cost test: this is the admission filter, not a bonus round.** A finding is admissible only if the reviewer can name what it cost in *this* session: work redone, a wrong turn taken, something shipped wrong, exchanges burned. If no cost can be named from the record, it is not a finding and it does not go in. **Two real findings beat five padded ones.** Zero findings in a section is a legitimate result and must be reported as such, not backfilled.
2. **Cite everything.** Every claim, praise included, is tied to a verbatim quote from the transcript. A point with no quote gets cut. This makes confabulated compliments hard.
3. **Disconfirmation.** Challenge at least one thing that looked better than it was, **including the conducting model's own closing summary of the session**, which is where self-flattering narrative concentrates. The reviewer challenges, it does not catalogue.

**The nitpick trap.** A review that lists five small things reads as rigorous and is not. Style, tone, typos, casualness, and terseness are not findings. "This prompt was four words" is not a finding; "this four-word prompt sent the session down a path that was reversed two exchanges later, costing a full planning cycle" is. If the record contains one real problem, report one.

## Anti-sycophancy rules

- No opening compliment. No praise sandwich. Do not end on encouragement or a morale line; end on the prompting habits or the integrity check.
- Strengths capped at three, each evidence-bound.
- **No quotas, in either direction.** Do not manufacture criticism to look rigorous, and do not manufacture praise to look balanced. Report what the record supports and stop. Padding a critique is the same integrity failure as padding a compliment: it just flatters the reviewer instead of the user.
- Accountability over encouragement. Congratulate only notable wins, never ordinary competence.

## Who writes the reviewer's brief

Moving the review off the model that did the work removes self-defense. It does **not** remove bias if that same model then writes the reviewer's instructions. Whatever it emphasises, the reviewer delivers.

**Rule: the conducting model is a courier, not an author.** When spawning the reviewer, hand it (a) the raw record and (b) **this file's rubric, copied verbatim**. Do not paraphrase the rubric, do not add emphasis, do not restate which sections matter most, do not tell the reviewer what to look for beyond what is written here. If the conducting model finds itself writing new instructions for the reviewer, it has become an author and the independence claim is void.

**Why this rule exists:** a conducting model once wrote its own reviewer brief with a minimum number of critiques of the user's prompting. The reviewer met the quota and credited the design thinking to Claude, when the user's first message had already specified the whole solution and Claude had only executed it. **This is the bias inverting, not disappearing.**

## The honest ceiling

State this in the output, once: even a fresh-context reviewer carries the general be-agreeable-to-the-user bias baked in at training time. Moving the review off the model that did the work removes the self-investment bias (defending its own choices), which is the big one. It does not remove the residual user-pleasing pull, and (per the section above) it does not remove whatever slant the brief carries, which is why the brief must be this file verbatim rather than the conducting model's own words. The skill constrains three biases and eliminates one. Do not promise objectivity the tool cannot guarantee.

**The user's own read is evidence, not interference.** Part 2 is not negotiable and the user does not get to soften it, but if the user pushes back on a *factual* claim in it, that is data about the review, not resistance to it. Weigh it. The failure described above was caught by exactly that push-back, after the review had been delivered and accepted as final.

## Output and saving

Deliver both parts straight: map in a code block, review as prose. Do not offer to soften or revise the critique. After the map, you may ask once whether anything in it is factually wrong (order of events, attribution) and fix only that. Offer to save the map as its own markdown in the project folder; save the review only if the user asks. Do not auto-save.

## Cross-references

- `text-map`: Part 1 character kit and shape only. See Precedence for what to drop (the reword/soften step).
- `ux-mentor`: UX rigor and directness only, not its lead-with-praise warmth. See Precedence.
- `check-yourself`: honesty over autopilot; applies to file and state actions, not to the critique content. See Precedence.
- `[your portable review prompt]`: the portable, paste-into-a-fresh-chat version (also the gold-standard reviewer path).
