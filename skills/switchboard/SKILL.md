---
name: switchboard
description: "Keep one status board for all of the user's projects: an HTML page with a lane per project that shows where it stands, the one next action, who is holding it, and a button that copies a handoff for a fresh chat. The AI builds the board from the project records and rewrites it whenever state changes. The user reads it and never fills it in. Use when the user says \"switchboard,\" \"status board,\" \"where are we,\" \"what's next on everything,\" \"update the board,\" or \"what can I do while you work,\" when a session starts with a question about where a project stands, and at the end of any work block that changed a project's state."
---

> **For the AI:** This skill has blanks to fill in first: `[your board file]` and `[your projects]`. If they are still blank, don't run it yet. Offer to help the user fill in their own copy. If they have one, use that.

> **How to use this template:** Give this skill to your AI and ask it to set up your board. It needs two things from you, marked in `[brackets]` below: where the board file lives and which projects get a lane. It finds the rest in your project records. You do not fill the board in yourself.

# Switchboard

One page that shows the state of every project at once. The user opens it and knows where each project stands, what is next and whose turn it is, without asking and without re-explaining anything to a new chat.

The AI owns the file. The user reads it.

## Where it lives

`[your board file, e.g. Switchboard.html at the top of your notes vault]`

Start from `assets/switchboard-template.html`. Name the board's location in the user's main instructions file, so every session knows it is there and reads it before asking where things stand.

## What is on the board

- **A stamp** at the top: when the AI last changed the board.
- **A short list for the user:** what they can do on their own, in order, while the AI is in the middle of a pass.
- **One lane per project** (`[your projects]`). Each lane has:
  - the project name and a one-line description
  - **who is holding it:** the user, the AI, or blocked
  - **where it stands:** short dated lines, newest first
  - **next:** one action, not a list
  - **without me:** something the user can do on this project without the AI
  - **a copy-handoff button:** puts a compact brief on the clipboard for a fresh chat or another agent

## Rules

1. **The AI rewrites the board when state changes.** A decision is ruled, a deliverable is handed in, the next action changes, or the project changes hands. Also at the end of a session that changed a project. The user does not have to ask for it and does not edit it.
2. **Verify first.** Every line comes from a real record: the project's instructions file, the newest handoff, the canvas. Nothing comes from memory of an earlier chat. If the records and the board disagree, the records win and the board gets fixed.
3. **Card copy is plain English.** The user reads the cards. No ids, no jargon, no file paths without a reason.
4. **Handoff strings stay technical.** They are written for the next AI, not for the user: date and time, state, exact file names, what was verified, what is next. They get pasted into a fresh chat.
5. **One next action per lane.** If there are three, pick the first. The rest go in "where it stands" or in the handoff.
6. **Say who is holding it.** A lane that waits on the user says so, and says for what.
7. **Bump the build stamp on every rewrite.** The page reloads itself, and the stamp is how it knows to show the "changed" bar.
8. **Edit the config block only.** The lanes are one block of data at the top of the page's script. Change that block, the list for the user and the stamps. Leave the rest of the page alone.

## Setting it up

1. Read the user's main instructions file and each project's own instructions file.
2. Make one lane per active project from what those files say. Ask the user only for what the records do not answer.
3. Save the board at `[your board file]` and add its location to the main instructions file.
4. Show the user the board and correct any lane they say is wrong.

## How it fits with the other skills

- vault-bootstrap loads the main instructions file at the start of a session. Once that file names the board, every session finds it.
- design-collaborator lists a status board among the project records to read before asking the user anything.

## Files in this skill

- `assets/switchboard-template.html`: the board with two sample lanes. Sample content is in [brackets]. It ships with a default palette (warm neutrals); swap the CSS variables for your own.
