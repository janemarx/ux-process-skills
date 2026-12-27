---
name: switchboard
description: "Keep one to-do board for all of the user's projects: an HTML page that lists every task with a status pill (your turn, in progress, not started, waiting, on hold, done), a short list of what the user can do right now, and a button per project that copies a handoff for a fresh chat. The AI builds the board from the project records and rewrites it whenever state changes. The user reads it and never fills it in. Use when the user says \"switchboard,\" \"status board,\" \"to-do board,\" \"where are we,\" \"what's next on everything,\" \"update the board,\" or \"what can I do while you work,\" when a session starts with a question about where a project stands, and at the end of any work block that changed a project's state."
---

> **For the AI:** This skill has blanks to fill in first: `[your board file]` and `[your projects]`. If they are still blank, don't run it yet. Offer to help the user fill in their own copy. If they have one, use that.

> **How to use this template:** Give this skill to your AI and ask it to set up your board. It needs two things from you, marked in `[brackets]` below: where the board file lives and which projects go on it. It finds the rest in your project records. You do not fill the board in yourself.

# Switchboard

One page that lists what is left to do on every project. The user opens it and sees each task, its status and what they can do right now, without asking and without re-explaining anything to a new chat.

The board is a to-do list. It holds tasks and status pills, a few words each. The history and the detail stay in the project records and behind the copy-handoff buttons.

The AI owns the file. The user reads it.

## Where it lives

`[your board file, e.g. Switchboard.html at the top of your vault]`

Start from `assets/switchboard-template.html`. Name the board's location in the user's main instructions file, so every session knows it is there and reads it before asking where things stand.

## What is on the board

- **A stamp** at the top: when the AI last changed the board.
- **A goal line**, optional: one short line for a deadline or a goal that matters across projects.
- **A count** of the tasks on the board by status.
- **Do now:** the tasks the user can do right now, in the order to do them, each with its note and its project's name. Five at most.
- **One card per project** (`[your projects]`). Each card has:
  - the project name and how many tasks are left. Tasks on hold are not counted. When nothing is left and a task is on hold, the card says "on hold".
  - **one row per task:** a status pill, the task in a few words, and a short note only when the row needs one. A row can link to the thing it is about: a web page, a file, or a link into an app.
  - **a copy-handoff button:** puts a compact brief on the clipboard for a fresh chat or another agent
  - **a header that closes and opens the card:** a click on it closes the card down to that one line, and another click opens it. The page remembers which cards are closed, in that browser. A closed card hides its rows and its copy-handoff button. Collapse all and Open all sit above the cards. Do now does not close.

The page puts the rows of a card in status order: Your turn, In progress, Not started, Waiting, On hold, Done.

## The statuses

Every row has one.

| Pill | When to use it |
|---|---|
| **Your turn** | Only the user can do it, or the user said they will: a decision, an approval, a step in their own accounts. If the task does not say what is needed from them, the note does. |
| **In progress** | Started and not finished. The note says what is left. |
| **Not started** | Nobody has begun, and nothing blocks it. |
| **Waiting** | It cannot move until something else happens: another task, or a person who is not the user. The note says what it waits on. A step of the user's own that someone else holds up is Waiting too, until the user can do it. |
| **On hold** | The user set it aside for now. It is the user's choice: nobody works on it until the user says. The note says what it comes back after, if the user said. A date is fine here. |
| **Done** | Finished, and the record or the finished work shows it. |

On hold is the user's call:

- Only the user puts a task on hold, and only the user takes it off. A task on hold keeps its row.
- A task the user set aside is On hold even when it also depends on something else. If it was set aside for a step of the user's own, that step still gets its own Your turn row.
- Write a hold into the project's records in the same pass, so the next chat keeps it. A hold on the board stays until the user lifts it, even when the records do not mention it: add it to the records then. This is the one place the board wins over rule 2.
- When what it was set aside for has happened, ask the user once whether it comes back. Keep a line in the handoff string that says you asked, until the user answers.
- Off hold, it gets whichever status fits it now.

## Rules

1. **The AI rewrites the board when state changes.** A decision is ruled, a deliverable is handed in, a task is finished or a new one appears, or a task changes hands. A task that is no longer needed comes off the board. Also at the end of a session that changed a project. The user does not have to ask for it and does not edit it.
2. **Verify first.** Every row comes from a real record: the project's instructions file, the newest handoff file, the design file, or what the user said in this chat. Nothing comes from memory of an earlier chat. Where two records disagree, the newer one wins. If the records and the board disagree, the records win and the board gets fixed.
3. **One task per row, in a few words.** Every row is something to do and starts with a verb. Eight words at most. No sentences, no dates, no ids, no jargon, no file paths. If it cannot start with a verb, it is not a task and does not go on the board. The note is optional: five words at most, under the same limits. Example: the task "Pick the error message version", with the note "two options drawn".
4. **Tasks only.** No "where it stands" paragraphs, no history and no explanations on the page. If something is worth knowing and is not a task, it goes in the handoff string or the project records.
5. **List every task that is left.** Do not show one next action and put the rest in notes. Why this rule exists: a board that shows one next action per project hides the rest of the work, and the user cannot see what is left.
6. **A task is one piece of work with an end the user can check.** Small steps of the same piece of work are one row, except a step only the user can take (rule 7). A card with more than twelve open rows has too many: group the steps.
7. **Say whose turn it is.** A step that only the user can take is its own row, marked Your turn. A task that step holds up is a second row, marked Waiting, and its note names the step in a few words. Do not mark a task Your turn when the AI could do it, unless the user said they will do it.
8. **Do now is the user's list.** Mark up to five Your turn rows with `now`, numbered in the order to do them: what unblocks the most other work goes first, and when nothing sets an order, the order of the cards. The page lists them at the top. Mark only rows the user can act on today. When more than five wait on the user, the five that unblock the most other work get the places, and the rest stay on their cards. When nothing waits on the user, mark none and the page leaves the list out.
9. **Done rows stay short.** A finished task stays on its card as one row. Keep five done rows at most on a card, the newest first, and take older ones out of the block. When the records give no times, keep the order the records list them in. They are still in the project records. The page does not do this for you. At setup only the newest finished work goes on, five rows at most on a card. When every task on a project is done, ask the user once whether to take its card off.
10. **Handoff strings stay technical.** They are written for the next AI, not for the user: date and time, state, exact file names, what was verified, what is next. They get pasted into a fresh chat. Keep each string on one line. Put a backslash before any double quote inside it, and double any backslash. Rewrite a project's handoff string in the same pass as its rows.
11. **Bump the build stamp on every rewrite.** The page reloads itself, and the stamp is how it knows to show the "changed" bar. Read the time from the system for both stamps. Do not guess it. UPDATED is written for the user to read: day, date, time. BUILD is the same moment in any form, as long as it changes on every rewrite.
12. **Edit the config block only.** The tasks, the goal line and the two stamps are one block of data at the top of the page's script. Change that block. Leave the rest of the page alone, except the palette variables when the user wants their own colors.
13. **Check the page after every rewrite.** Open it in a browser, open any card that is closed, and confirm the rows show and every pill says one of the six statuses. A status word the page does not know shows as written, so a wrong word is easy to see. With no browser, check that the script has no syntax error. One wrong quote mark in the data leaves the page empty.

## Setting it up

1. Read the user's main instructions file, and each project's own instructions file and newest handoff file.
2. Make one card per project and list its tasks from what those files say. If a project has no such files, ask the user what is left on it. Ask the user only for what the records do not answer.
3. Save the board at `[your board file]` and add its location to the main instructions file.
4. Show the user the board and correct any row they say is wrong.

## When the user asks where things stand

1. Read the records and fix the board first.
2. Answer in a few lines: what is theirs to do now, and what changed since they last looked.
3. Point them to the board for the rest. Do not write the board out again in the chat.

## How it fits with the other skills

- vault-bootstrap loads the main instructions file at the start of a session. Once that file names the board, every session finds it.
- design-collaborator lists a status board among the project records to read before asking the user anything.

## Files in this skill

- `assets/switchboard-template.html`: the board with two sample projects. Sample content is in [brackets]. It ships with a default palette (warm neutrals); swap the CSS variables for your own.
