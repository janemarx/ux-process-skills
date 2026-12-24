---
name: "loopdeeloop"
description: "Run a quality loop: build, have a fresh-context reviewer check it cold, fix, repeat until a round is clean, then three final fresh checks. Use when the user says loopdeeloop, loop it, or loop for quality."
---

# Loopdeeloop

> **⚠ Heads up: uses a lot of tokens.** Every round starts a new reviewer that reads the work from scratch, and the loop ends with three more.
>
> **Warning: set a round limit when you run this.** There is no limit built in, on purpose, so you can choose how many rounds each time. Tell it your limit when you start it (for example, "loop it, 5 rounds max"). Without one, a problem that keeps coming back keeps the loop going, and if you leave it running unattended, overnight for example, it can use up all your usage.
>
> If you always want the same number of rounds, add a line with your limit to your copy of the skill.

A name for an agentic quality loop. The point: the model that did the work is a poor judge of it, so every check is done by a fresh helper that has never seen the work or the reasoning behind it.

## The loop

1. **Build.** Do the work the user asked for.
2. **Fresh check.** Start a new subagent with no shared context. Give it only:
   - the finished work (file, Figma frame, data, code)
   - the user's ask, in their own words
   - the user's standing rules that apply (for example: a minimum text size, AAA contrast, plain words, nothing made up, placeholder copy flagged)
   - the reviewer role for this kind of work (see below)
   Never give it your own summary or your opinion of the work. It reads cold.
3. **Fix.** Fix everything the reviewer found. If a finding is wrong, note why and move on; don't argue it into the work.
4. **Repeat.** Each round uses a brand new reviewer, never the same one twice.
5. **Stop rule.** Stop the first time a round finds nothing real. There is no set number of rounds. A small job may be clean after 2; a big one may take 10 or more.
6. **Final checks.** Run three more fresh reviewers. If any finds something, fix it and go back to step 2.
7. **Report.** Tell the user in plain words: what was built, how many rounds it took, what the last round and final checks found (or that they found nothing), and anything left for the user to decide. Never claim more was checked than was.

## Reviewer roles

- **Design (Figma, screens, copy):** a first-time reader. Cold-read it: what is this, what does each control do, what would I click, what confuses me. For work aimed at older readers, read as an older reader.
- **Data:** spot-check records against their own source (the source's text, date, links, tags). Flag anything guessed rather than taken from the source.
- **Search or features:** run real tasks a user would do and record which gave the right result. Keep the same test set across rounds so the score is comparable.
- **Code:** run the tests, read the change for bugs, check it does what the ask said.

## What counts as a finding

Something that is wrong, confusing, missing from the ask, or breaks one of the user's rules. Nitpicks and taste preferences are not findings. Zero findings is a valid result.

## Limits

- Never deploy, publish or send anything as part of a loop.
- Copy, structure and scope stay the user's decisions; a reviewer can flag them but the loop doesn't invent them.
- If a loop runs long with findings still coming each round, stop and tell the user what keeps coming back instead of looping forever.