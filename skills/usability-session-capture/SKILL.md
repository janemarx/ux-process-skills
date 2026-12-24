---
name: usability-session-capture
description: "Process one moderated usability test session (transcript + runner export) into transcript file, Results block, session capture, and an update to the project instructions file. Any project, any round. Triggers: process P3, next session, here's the transcript."
---

# Usability session capture

> **For the AI:** This skill has blanks to fill in first: the parts in `[brackets]` under "Your details". If they are still blank, don't run it yet. Offer to help the user fill in their own copy. If they have one, use that.

> **How to use this template:** Fill in "Your details" once: where your test rounds go, the form you log scores in, and your project instructions file. The rest works as written. It is written for these scores: per-task U/A/F (unassisted / assisted / failed), SEQ, the two UMUX-Lite items, and one word.

The designer moderated the session and watched the participant's screen. Claude builds the record. One session per pass, four files landed, one report, then wait.

## Your details

- **Your testing folder:** `[the folder in each project where test rounds go, e.g. "04 Validate"]`
- **Your session form:** `[the form you log scores in during a session, e.g. an HTML session runner that exports a participant record]`
- **Your project instructions file:** `[e.g. "<project>/CLAUDE.md"]`

## Sources of truth, ranked

1. **The designer's screen-share observation.** What happened on screen: taps, task completions, which screen, whether they understood. The designer saw it. The audio did not.
2. **Auto transcript.** Exact words and timecodes. Audio only. Drops words, joins late, mishears names.
3. **Runner export** (the scores logged in `[your session form]`). Numbers: per-task U/A/F (unassisted / assisted / failed), SEQ, UMUX-Lite items, one word. Blank means blank.
4. **Vault docs.** Prior rulings, taxonomy, copy log, discovery interviews, earlier captures, `[your project instructions file]`.

**"Not in the transcript" means unknown from audio. It never means it didn't happen.** Write "not on the recording; designer to confirm" or record the designer's ruling. Never write "wasn't run," never turn transcript silence into a follow-up item, never reopen a ruling that is already on file.

Once the designer rules something, it is the record. Transcript silence is at most a protocol note next to it.

## Roles

**The designer:** rules U/A/F, names findings and severity, writes insights and conclusions, decides what counts, says who is next.

**Claude:** lands files, quotes verbatim with timecodes, keeps tallies, fact-checks facts.

Claude fact-checks:
- Does the quote exist, and is the wording right
- Figures and math
- Attribution: who said it, in which session, in which round (usability vs discovery)
- Vault state: is the thing built, which doc rules it
- Whether a riff contradicts the designer's own earlier ruling (flag it, cite doc and date, do not resolve it)

Claude never fact-checks:
- The designer's insights, conclusions, or reads of what a moment means
- The participant's observation is the data. The insight drawn from it is the designer's. Not graded, not relabeled as "not the participant's," not filed as an error.

## Inputs per session

- Transcript (.txt)
- Runner export (pasted)
- Lane, if the export doesn't say (which role the participant tested, e.g. organizer / member, or the project's equivalent)
- The designer's U/A/F ruling, if the export is blank

Ask for what's missing once, in one message, before landing anything. Ask for the ruling in that same message in case the export is blank. Never ask for anything already in the records.

The moderator often does not run the script task by task. Participants move fast; the moderator follows what they are curious about. Read the transcript against that. Gaps versus the project's moderator script (the task list the moderator reads from) are protocol notes, never failures.

## Pipeline (land all four in one turn)

1. **Transcript:** `[your testing folder]/Round <n>/Transcripts/<Project> Usability R<n> - P<#>_transcript.txt`
2. **Results:** back up `[your testing folder]/Round <n>/Results - Round <n>.md` (dated copy into the project's archive folder), then append at the bottom:
   `## P<#> · <Project> · <Lane> lane`
   Date. SEQ line ("not asked this session. Left blank on purpose, not backfilled" when not asked). One `### <Task ID>. <Task name>` per task with `- Outcome:`. "At the end": both UMUX-Lite items as n / 7, UMUX-Lite with the math shown, one word. Capture and transcript paths. Compute nothing else; outcomes and findings are the designer's to rule.
3. **Capture:** `[your testing folder]/Round <n>/YYYY-MM-DD - Session - P<#>.md`, structure below. Match the existing captures' header exactly.
4. **`[your project instructions file]`:** bump the state block (sessions done, who is next, headline tallies). Correct stale lines you touched. Additive only.

Then report in chat: what landed, protocol notes, cross-session tallies. Then stop.

## Capture file structure (order fixed)

Header block: Date (with source, e.g. "per the runner export"), Lane, Duration, Format, Prototype, Recruitment, Recording and transcript path, Scores (points to Results, says whose ruling).

Standing line: "Capture only. Quotes verbatim from the transcript, timecodes as printed. Tags are Claude's preliminary guesses. No findings, no severity."

Ruling line if the script wasn't followed (date it).

1. **Quotes.** `### On <topic>` groups. Verbatim, timecodes. Include the designer's in-session line where it frames the answer. Transcript mishearings: keep the printed text, add the likely word in brackets. Last subgroup: `### Designer's own in-session notes (moderator, verbatim)`.
2. **Observations (Claude's, for the designer to use or ignore).** Patterns, cross-session counts, what was missed or misread. Not insights.
3. **Protocol notes (this session vs the moderator script).** What was skipped, blank, misstated; tech time; transcript noise ranges skipped.
4. **Designer's reflections (dictated YYYY-MM-DD, from memory; fact-checked below).** The designer's riff as clean bullets, their words, their claims intact. Figures and quoted wording corrected to the record; the corrections live in the next section, not silently here.
5. **Fact-check (transcript + vault, date).** Rules below.
6. Optional named back-checks the designer asked for (lexicon, build state), each its own `###`.
7. **Open follow-ups for <remaining participants> (carried, updated).** Every prior item carried forward with its running tally. New items appended. Nothing dropped; mark resolved instead.

## Turn rhythm

- One plan-gate at the start of a session if something is unclear. Otherwise act.
- Land files, report, stop. The report ends with nothing. **Never say "next one." Never offer the next participant.** The designer has reflections. Wait.
- When the designer's riff arrives: write Designer's reflections and Fact-check in one pass, report the fact-check findings, stop.
- The designer names who is next.
- When the designer pushes back on a line: fix the line, confirm in one sentence. Do not defend, do not re-ask what they just told you.

## Blank export and the U/A/F rule

- The designer rules U/A/F from what they watched. Always. The transcript is never a source for outcomes.
- Export outcome "-": leave "-" in Results and capture with "Designer to rule; not inferred from transcript." In the landing report, one line: "Runner U/A/F blank. Your ruling?" On the designer's word, fill all surfaces (Results, capture header, `[your project instructions file]`) and mark "(designer's ruling, from the screen share; blank in the runner)".
- SEQ not asked: blank, "not backfilled."
- A task not audible on tape but ruled by the designer: record the ruling. Protocol note may say "not audible; designer confirms from the screen share." Nothing more.
- Scale misstated in session ("one to six"): record per the instrument, note the misstatement in protocol notes only.

## Fact-check section rules

What goes in:
- Figure corrections (scores, counts, dates)
- Exact wording versus the designer's memory ("the basket" versus "the cart")
- Attribution: who said it, which participant, which round
- Vault state: built or not, which doc rules, prior ruling date
- A riff that contradicts the designer's own earlier position: cite it, leave the call to them

Wording: neutral. State the record, state the designer's version if it differs, stop.
- Match: "In the transcript (5:47). Matches."
- Differs: "On tape: 'X' (20:39). Designer: Y. The transcript drops audio here."
- Screen-share ruling: "The participant's words: 'X' (20:39). Designer, watching the screen share: Y. Both on record."

Never: "that read is yours, not the participant's," "the participant did not say," or any phrasing that files the designer's conclusion as an error. When the designer's memory and the audio differ on what a participant said or meant, show both, once, and let the designer rule. If they rule from the screen share, write their observation next to the participant's words and move on.

## Tallies

Follow-up items carry a per-participant status: yes / no / not observed / not asked. "Not observed" means not on the recording and the designer has not ruled. Counts read "N of M." Update every session. Cross-round evidence (discovery interview vs usability session) is cited as such: "originated in discovery <date>, confirmed in usability."

## Companions

- **usability-metrics:** covers SUS, SEQ, completion and severity: scoring math, comparability, no reconstructed numbers. Do not restate; apply. UMUX-Lite is recorded here as given.
- **interview-synthesis-pipeline:** verbatim-quote discipline and the capture template this one descends from. This skill overrides it in one place: the designer's screen-share observation is an admissible source for what happened.
- **check-yourself:** verify before stating fact. Applies to Claude's claims, not to the designer's insights.

## Hard refusals

- Never infer U/A/F, SEQ, or UMUX from transcript text.
- Never paraphrase a quote.
- Never save the participant's name. Replace it with P<#> everywhere in the saved files, transcript and quotes included. This is the one change allowed to a quote.
- Never write a finding or a severity.
- Never end a landing report with the next participant.
- Never reopen a ruling because the audio is silent.
- Never fact-check a conclusion.
- Never ask a question the records or the designer's last message already answered.
