---
name: usability-metrics
description: "Score and verify quantitative usability-test data: SUS, SEQ, completion rates, severity ratings. Use when the user is working with usability test numbers: \"score the SUS,\" \"what's the completion rate,\" \"calculate SUS for this participant,\" \"is this round comparable,\" \"rate severity,\" or when reconciling metrics across a results file and a Notion writeup. The quantitative companion to interview-synthesis-pipeline (which stays qualitative). Enforces the \"AI proposes, the user decides\" guardrails."
---

# Usability metrics scoring & verification

The user runs moderated usability tests for their projects and scores them themselves. AI's job is to do the arithmetic and lay out evidence, NOT to set rules, fill gaps, or declare verdicts. This skill encodes the standards the user enforces.

## SUS scoring (System Usability Scale)

- 10 items, alternating positive (odd) / negative (even), each 1–5.
- Odd items: score = response − 1. Even items: score = 5 − response.
- Sum the 10 adjusted scores, multiply by 2.5 → 0–100 (this is NOT a percentage).
- Report per-participant SUS and the mean. Show the per-item adjusted values when the user is checking a score.
- A perfect run (all-best answers) = 100.0. If a number looks off, recompute item-by-item before trusting it.

## SEQ (Single Ease Question)

- Per-task 1–7 rating. Report per-task mean; don't average across unrelated tasks.

## Completion rate

- **A completion rate isn't a fact until the user sets the pass/fail rule.** Ask: what counts as success for this task? (unassisted vs. assisted, time cap, etc.)
- Report as completed/total with the rule stated next to it. Don't infer pass/fail from a transcript.

## Severity rating

- Use the user's rubric (severity 1–4 or their own scale). If none is set, ask. Don't pick one.

## Hard rules (the guardrails)

- **A raw transcript is NOT a metrics source.** Don't manufacture SUS/SEQ/completion numbers from think-aloud text.
- **Don't reconstruct missing numbers.** If a participant's data is incomplete, say so and leave it blank for the user.
- **Only fully-instrumented runs are comparable.** Flag, don't average, when runs used different instruments or rules.
- **AI proposes; the user decides.** Surface candidate verdicts as proposals; the conclusions, persona casting, and "what counts as a finding" are the user's.
- When reconciling a results file against a Notion writeup, name the source of truth (ask if unclear) and diff against it rather than silently merging.

## Output

Show the math and the evidence. Reserve verdicts for the user.
