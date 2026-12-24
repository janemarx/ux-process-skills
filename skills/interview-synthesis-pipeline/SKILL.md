---
name: interview-synthesis-pipeline
description: "Standardized path from raw user interview to defensible synthesis. Use this skill when the user is doing UX research interviews for a design project (a bootcamp capstone or any other study) and needs to capture, tag, or affinity-map quotes. Three modes: capture (raw notes → structured quote bank), tag (quote bank → theme tags, the user confirms), affinity (confirmed tags → cluster-ready format). Trigger on phrases like \"synthesize this interview,\" \"process this transcript,\" \"build a quote bank,\" \"tag these quotes,\" \"affinity map,\" \"P3 just finished,\" or any sentence referencing interview participants by initial/number, transcript files, recorded interviews, or research synthesis. The skill writes everything to Obsidian under the project's `01 Discover/` phase folder (`Interviews/`, `Transcripts/`, `Synthesis/`). Hard rule: never paraphrase quotes, never invent insights, always attribute by participant."
---

# Interview Synthesis Pipeline

**My setup.** *A note from the author: this skill uses my folder names and test forms. Have your AI adapt it to yours.*

A structured path from raw interview material to a defensible synthesis. Three modes. Use whichever fits the moment. Outputs always go to Obsidian.

## The premise

Synthesis is the user's job, not Claude's. This skill prepares raw material in a form that makes synthesis fast and defensible. **Claude does not cluster, name patterns, or write insights.** Preliminary theme tags are Claude's guess; the user confirms or rewrites them. Claude captures verbatim, formats consistently, and surfaces contradictions when explicitly asked.

The research bottleneck is moving from raw interview material to publishable themes. The fix is consistent structure, not faster AI inference.

## File conventions

Paths follow numbered phase folders (01 Discover and so on); adapt them to yours.

All outputs live in the project's `01 Discover/` phase folder:

```
<project>/01 Discover/
├── Interviews/
│   ├── YYYY-MM-DD - P1.md
│   ├── YYYY-MM-DD - P2.md
│   └── ...
├── Transcripts/
│   └── ...                (raw transcripts)
├── Synthesis/
│   ├── Quote Bank.md          (all quotes from all interviews, tagged)
│   ├── Affinity Clusters.md   (post-clustering, written by the user with Claude formatting)
│   └── Synthesis Insights.md  (5-8 insights, each with quote backing; the user writes, Claude formats)
├── Personas/
│   ├── <Name>.md          (one per persona, Obsidian source of truth)
│   └── ...
└── Journey Maps/
    ├── <flow-name>.md     (one per major user flow)
    └── ...
```

## YAML frontmatter on shareable artifacts

Personas, journey maps, and any synthesis artifact that may eventually be mirrored to Notion should carry frontmatter that tracks the mirror state. This lets a sync check keep Obsidian as the source of truth.

Standard frontmatter:

```markdown
---
type: persona | journey-map | insight | quote-bank
project: <project name>
source: obsidian
notion_url: <paste when mirrored to Notion, leave blank otherwise>
last_synced: <YYYY-MM-DD of last push to Notion, blank if never>
---
```

`source: obsidian` declares that this file is the canonical source and Notion (if linked) is a publication mirror. This is the default for synthesis artifacts.

(Some other files use `source: notion` to declare that Notion is canonical and Obsidian holds a pulled copy. Different convention, different direction. The `source:` field disambiguates which way sync should flow.)

When writing a persona or journey map for the first time, populate `type`, `project`, `source: obsidian`; leave `notion_url` and `last_synced` blank. When the user mirrors to Notion manually, they (or you, on their instruction) update `notion_url` and `last_synced` to point at the Notion mirror.

Interview files (`01 Discover/Interviews/YYYY-MM-DD - P<#>.md`) don't need this frontmatter: they're working files, never mirrored to Notion.

## Three modes

### Mode 1: Capture

**Trigger:** The user shares raw interview notes, a transcript, or a recording-derived dump. Common phrases: "process this interview," "P3 just finished," "here's the transcript."

**Input:** Free-form notes, transcript, or audio-to-text dump. May include the interviewer's questions interleaved with answers if the interview was recorded.

**What Claude does:**
1. Create the participant file at `01 Discover/Interviews/YYYY-MM-DD - P<#>.md` using the template below
2. Extract verbatim quotes: anything the user or the participant said that's substantive. Don't paraphrase.
3. Tag each quote with one or more PRELIMINARY themes (these are guesses; the user confirms in Mode 2)
4. Note Claude's own observations in a separate section, clearly marked, so the user can use or ignore them

**Participant file template:**

```markdown
# P<#>
**Date:** YYYY-MM-DD
**Duration:** ~MM min
**Format:** in-person | Zoom | phone
**Recruitment source:** <how they got to us: flyer, network, cold call, etc.>
**Recording:** yes/no | <link if applicable>

## Participant context
<Their role / org / experience, 1-3 lines>

## Quotes

### On <preliminary theme>
> "Verbatim quote." (P<#>, <timecode if available>)

### On <preliminary theme>
> "Verbatim quote." (P<#>)

## Observations (Claude's, for the user to use or ignore)
- <Observation>
- <Observation>

## Open follow-up questions
- <Things this interview surfaces that need probing in later interviews>
```

**Hard rules for Mode 1:**
- Quotes are verbatim. Period. If the participant said "um yeah I just like, you know, do it on Tuesdays," that's the quote. Clean up only obvious transcription errors (capitalization, "[laughs]" annotations, etc.)
- Replace the participant's name with P<#> everywhere in the saved files, transcript and quotes included. This is the one change allowed to a quote.
- Preliminary themes are Claude's guess. The user confirms or rewrites them in Mode 2.
- Observations are clearly labeled as Claude's. They're not insights: they're "I noticed X, you might want to follow up on Y."
- Never speculate about what the participant "really meant." Only what they said.

**Review widget:** After drafting a capture and before locking it, show a review view so the user can review without reading the full file: an inline review widget if your app draws one; otherwise a short HTML form or a checklist. Contents: metric cards (quote count, theme count, insight count, status), a highlight box for anything that forks with prior interviews, quotes grouped by theme in collapsible sections with timestamps, the user's insights verbatim, Claude's observations, open follow-ups, and two action buttons ("Lock" / "I have edits"). The widget is a view only. The Obsidian .md file is always the artifact of record; nothing lives in the widget that isn't already in the file. Lock = mark the file final and update any status notes you keep, then stop.

### Mode 2: Tag

**Trigger:** The user is reviewing accumulated quotes across interviews and wants to consolidate themes. Common phrases: "let's tag these," "consolidate the themes," "what themes are emerging?"

**Input:** Multiple participant files (already in Capture format).

**What Claude does:**
1. Build or update `01 Discover/Synthesis/Quote Bank.md`: all quotes from all participants, grouped by current preliminary themes
2. For each preliminary theme, count how many participants touched it
3. Surface contradictions: where do participants directly disagree on the same topic?
4. Propose theme consolidations or splits, with reasoning; the user confirms

**Quote Bank format:**

```markdown
# Quote Bank: <project name>
**Last updated:** YYYY-MM-DD
**Participants:** P1, P2, P3, ... (N total)

## Theme: <name>
Touched by: P1, P3, P4 (3/N)

> "Quote." (P1)
> "Quote." (P3)
> "Quote." (P4)

## Theme: <name>
Touched by: P2, P5 (2/N)

> "Quote." (P2)
> "Quote." (P5)

## Contradictions
- **On <topic>:** P1 said X, P3 said opposite. (See respective participant files.)
- **On <topic>:** P2 and P5 agree X, P4 directly disagrees. Real tension.

## Proposed theme consolidations (for the user to confirm)
- Combine "Checkout friction" and "Payment worries" → "Trust at checkout"
- Split "Notes" → "Organizer prep notes" + "Member recap notes" (different audiences)
```

**Hard rules for Mode 2:**
- Don't merge themes without surfacing the proposal first.
- Contradictions go in their own section. Don't bury them in theme groupings.
- Count by participants, not by quotes. Two quotes from P1 don't make a theme more popular than one quote from P1.

### Mode 3: Affinity

**Trigger:** The user is ready to cluster and synthesize. Common phrases: "let's cluster," "affinity time," "what are the insights?"

**Input:** Confirmed theme tags from Mode 2.

**What Claude does:**
1. Format `01 Discover/Synthesis/Affinity Clusters.md`: each confirmed theme as a section with all quotes that fit, ready for the user to cluster physically or digitally
2. After the user writes their insights, format them into `01 Discover/Synthesis/Synthesis Insights.md`: 5-8 insights, each with quote backing, attribution, and a confidence note

**Synthesis Insights template (the user writes, Claude formats):**

```markdown
# Synthesis Insights: <project name>
**Date:** YYYY-MM-DD
**Based on:** N interviews, M total quotes

## Insight 1: <the user's framing in one sentence>

**Backing quotes:**
> "Quote." (P1)
> "Quote." (P4)
> "Quote." (P7)

**Confidence:** strong | moderate | tentative
**Implication for design:** <the user's one-sentence read>

## Insight 2: <...>
[same format]
```

**Hard rules for Mode 3:**
- Claude does not write insights. The user writes them. Claude formats and pulls quotes.
- Every insight needs at least 2 distinct participants' quotes as backing. One participant is anecdote, not insight.
- Confidence labels are the user's call. Claude can suggest based on participant count but doesn't decide.

## Cross-references to other skills

- **A general research skill, if you have one:** topic research ("what do I know about X?") is a different job from interview synthesis.
- **`design-collaborator`:** voice rules, banned vocabulary, the plan-gate operating rule
- **`check-yourself`:** pre-action checklist before writing to your notes vault
- **`ux-case-study-writer`:** what to do with insights when writing the case study later

## Hard refusals

- Never paraphrase a quote. Verbatim only.
- Never invent an insight. Synthesis is the user's job.
- Never decide on theme names without the user confirming.
- Never bury contradictions.
- Never write a Synthesis Insights file without explicit input from the user. Claude's role there is formatting, not authoring.

## When in doubt

Same as the parent operating manual (`design-collaborator`): verify first against the project records; when the answer isn't there, ask, don't assume. Match the scope of action to the scope of request. If the user says "capture this," do Mode 1 and stop. Don't drift into Mode 2 or 3 without permission.
