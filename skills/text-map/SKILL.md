---
name: text-map
description: "Turn any workflow, process, or pipeline into a clean ASCII text-map in a plain-and-clear house style: boxes, arrows, and labels built from [ ] | + v -- // === characters and arrows, rendered in a code block so it pastes anywhere. Use whenever the user wants to SEE a workflow instead of reading about it: \"text map,\" \"make a text map,\" \"map this out,\" \"draw it in text,\" \"ascii diagram,\" \"simple diagram,\" \"//[]-- style,\" \"diagram my process,\" \"capture this workflow,\" \"show me this as a flow,\" \"turn my process into a picture,\" or any time the user has just described a multi-step process and a visual would land better than prose. Especially for capturing the user's own working methods (research pipeline, portfolio process, VA handoffs, any repeatable workflow) to show a mentor, a VA, or their future self. Plain language, never technical. Output is monospace ASCII inside a fenced code block; offer to save it as a .txt or .md when the user wants to keep or share it."
---

# Text-Map

Turn a workflow into a clear picture made of plain text characters. No rendering, no app, no jargon. It pastes into Notion, an email to a mentor, a markdown file, a message to a VA, or anywhere else monospace works.

This exists because dense diagrams read as confusing, and this plain format reads at a glance. The win is restraint: the simplest shape that tells the story, in words anyone can read.

## What it looks like

A title, a top-down flow of labelled boxes joined by arrows, and a payoff at the bottom. Built only from these pieces:

```
[ box ]            a step or thing                 (1-4 word label)
[[ box ]]          the result / payoff             (emphasis)
  |                a connector
  v                "flows down to"
  -->   ->         "flows into" (inline)
  +-----+-----+    a split or a merge
  =====  X  =====  a section header
  ===========      a rule under the title
  //               a note, credit, or skill name
```

## The shape (skeleton)

```
        TITLE IN CAPS
        one-line subtitle (optional)
        ====================

   [ input ]
       |
       v
   [ step ]                  <- side-notes go under the box, not inside it
       |
       +---------+---------+      <- only split when the work splits
       v                   v
 [ thing A ]          [ thing B ]
   label who/what        label who/what
       |                   |
       +---------+---------+
       |
       v
   ===== SECTION =====       <- only when there's a real phase change
       |
       v
   [[ RESULT ]]
   one-line payoff

  // note or credit
```

## House-style rules

- **Plain words, short labels.** 1-4 words in a box. Detail goes on sub-lines beneath the box, never crammed inside it.
- **Label, don't colour.** Text has no colour, so when two actors or streams run in parallel, name them: `[ CLAUDE pulls ]` vs `[ DESIGNER brings ]`. Who-does-what is carried by words.
- **Title at the top, payoff at the bottom.** Lead with what it is; end with what came out of it. The result is the point.
- **Only add structure the workflow has.** No parallel streams unless something really runs in parallel. No section headers unless there's a real phase change. Default to a single top-down line.
- **Say what happened, not what didn't.** "every contradiction surfaced," not "nothing was buried." Positive framing reads as discipline.
- **One screen.** If it's getting tall or wide (past ~64 characters), split it into two stacked maps rather than cramming.
- **Always a code block.** Render inside a fenced ``` block so it stays monospace and the alignment holds.
- **ASCII only.** Stick to the character kit above so it pastes anywhere without broken glyphs.

## How to build one

1. Get the workflow. If the user hasn't spelled out the steps, ask for them. Don't invent a process.
2. Find the parts: the input, the actor(s), the main sequence, any real split, and the output/payoff.
3. Draft it in the skeleton above, in a code block. Start simple; add a split or a section only if the workflow has one.
4. Read it back plainly and offer to adjust wording. Common adjustments: flipping a negative to a positive, renaming a box, trimming a label.
5. Offer to save it (see below). Don't save without asking.

## Worked example (the canonical one)

The research-synthesis workflow that this skill came out of, from a past project:

```
        RESEARCH SYNTHESIS PIPELINE
        how 6 interviews became 7 evidence-backed insights
        ==================================================


                      6 raw transcripts
                             |
              +--------------+--------------+
              |                             |
              v                             v
      [ CLAUDE pulls ]             [ DESIGNER brings ]
       - verbatim quotes              - their own insights
       - its observations             - voice-noted, from
         (use or ignore)                doing the interviews
              |                             |
              +--------------+--------------+
                             |
          kept separate -- the AI can't overwrite their read
                             |
                             v
             [ back & forth --> 6 captures locked ]
                             |
                             v
               =====   WHAT CAME OUT   =====
                             |
         +-------------------+-------------------+
         |                   |                   |
         v                   v                   v
   [ Quote Bank ]     [ contradictions ]    [ insights ]
     13 themes           7, each ruled       7, designer's
         |                   |                   |
         +-------------------+-------------------+
                             |
                             v
                      [[ SCOPED MVP ]]
                  every cut backed by quotes


  ran on these skills:
    // interview-synthesis-pipeline  --  the 3 modes
    // check-yourself                --  AI proposes, designer decides
```

## A simpler example (most maps should look more like this)

A plain linear workflow with one split. This is the default register, not the complex one:

```
        DAILY INBOX -- HOW IT GETS SORTED
        =================================

   [ stuff lands in the inbox ]
              |
              v
   [ morning sort reads each file ]
              |
       +------+------+
       v             v
 [ routed to ]   [ action items ]
   right folder    --> today's note
       |             |
       +------+------+
              |
              v
       [[ inbox empty ]]
```

## Saving it

When the user wants to keep or share a map, offer to save it as a `.txt` or `.md` in the relevant project folder (e.g. a process map for a project goes in that project's folder). Ask which format and confirm the destination before writing. A `.md` is best if it's going next to other notes; a `.txt` if the user just wants the raw block.

## Hard rules

- Render in a fenced code block, every time.
- ASCII characters only: the kit above. No Unicode box-drawing, no emoji.
- Name actors and streams in words; never rely on colour or shading.
- Start with the simplest shape. Only elaborate if the workflow has real parallel work or distinct phases. When unsure, fewer boxes.
- Title at top, result at bottom.
- Offer the file save; don't auto-save.

## Cross-references

- Companion to `interview-synthesis-pipeline` or any skill where a workflow is worth showing rather than describing.
- For polished HTML diagrams in a site's own style, use a separate HTML tool. Text-map is for plain text: quick and paste-anywhere.
