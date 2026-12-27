---
name: ux-case-study-writer
description: The designer writes their own case study or portfolio page, and the AI keeps their words, checks the facts, organizes and marks the gaps. Use whenever the user says "case study," "portfolio piece," "write up my project," "case study draft," "connective tissue pass," or "well... what? pass," or starts dictating or free writing about a project for their portfolio. A participatory skill. It needs the user's free writing, dictation, sketches or handwritten pages, and a document with tabs, suggestions, comments and checkboxes. Built and tested in Claude Docs. It does not produce a case study on its own.
---

# UX Case Study Writer

**Claude only, for now.** *A note from the author: for now this one works in Claude only, because it uses Claude Docs. I'm still working on a version that works with any AI.*

> **For the AI:** This skill has one blank: `[your case study questions]`, in step 2. If it is still blank, ask the user for it, then carry on.

The user writes the case study. Claude keeps their words, checks the facts, organizes, and marks the gaps. This skill needs the user in it: free writing, dictation, sketches or handwritten pages. It does not produce a case study on its own.

## Why it works this way

An early draft of one case study was mostly Claude's sentences. The designer read it and said: "is it mine. it feels like yours." Since then the designer writes and Claude organizes.

## What this needs

Built and tested in Claude only, on its Docs. It depends on four features of the document:

- **Tabs** keep the raw words, the draft and the records apart.
- **Suggestions** let each shaped paragraph be accepted, edited or rejected.
- **Comments** ask for a change at the exact spot.
- **Checkboxes** mark the gaps.

Google Docs has all four. Without suggestions, the AI's text goes in another color. Without tabs, use separate documents with the same names. Not tested outside Claude Docs.

One fill-in: `[your case study questions]` in step 2.

## The rule under everything

- The user's words stay theirs. Sentences move. They don't get rewritten.
- Claude drafts a sentence only when the user asks. It is shown word for word and marked as Claude's.
- Every sentence traces to the user's words or to a record.

## The tabs

- **Read me first:** the first tab in every case study Doc. A new chat reads it before anything else. It holds five things:
  - what each tab is and what may be done to it
  - the point of the case study and how it ends
  - the user's rules for how this Doc is worked (rulings about the content stay in the one list in Records)
  - where everything else is: the live product, the design file, the shared folder, the decks
  - where things stand, with a date

  Anything that does not exist yet is written as "Not yet". Nothing is made up. The AI changes "Where things stand" and the date directly, with no suggestion, whenever they change. In a Doc that already exists, the AI asks before adding this tab. In a new Doc it is made with the Doc.
- **Decisions:** every decision about the design as it is made: the date, what it was before, what it is after, and the user's reason in their own words when they gave one, copied from the dictation tab. The AI adds each entry directly. Rulings about the case study's words stay in Records.
- **Draft:** sections, facts from the records, and the questions, each with "Your answer:".
- **Dictation, word for word:** everything the user says, types or hand-writes, exactly, with date, time and the question it answers.
- **Records:** facts, quotes, rulings and cut sections.
- **How this doc was made:** a timed list of each step.
- **New structure (draft):** the user's answers in the order the story needs.
- **Polished read:** the clean version the user reads top to bottom.
- At the end the tabs are cleaned to "1 · The page", "2 · Dictation, word for word", "3 · Records", and "Old · ..." for the rest. Read me first stays first and its list of tabs is changed to the new names. Decisions stays, after Records.

## The Doc can start when the project starts

The user can write the case study while they build. On day one the Doc has four tabs: Read me first, the dictation tab, Decisions and Records. Everything they say or type about the project goes in the dictation tab as it happens. Before the Draft questions exist, the bold line has the date, the time and what they were working on. Each decision goes in Decisions, and facts go in Records. Steps 2 to 7 wait until they say they are ready to write the case study.

When they ask for a new version of the draft, or a draft is reordered whole, it goes in a new tab. The old tab gets a name that says it is old (for example "Old · Draft") and is not edited. Small changes stay in the same tab.

## The steps

1. **Read the records first.** If the Doc has a Read me first tab, read it first. If it has none, read the other tabs and the records, then offer to add one, filled in from what you read. Offer a Decisions tab the same way if that is missing. Carry on with what the user asked while they decide. The records are the project's main instructions file, the newest handoffs, the user's other case studies and every dictation tab. Never ask what they answer.
2. **Set up the Draft tab.** The questions start from `[your case study questions: your course's case study prompts, or your own list]`, in an order such as Introduction, Research, Define, Design, Test, Conclusion, Timeline. The facts under each section come from the records.
3. **Run the loop, one question at a time.**
   - The user dictates or free writes, and the raw words go in the dictation tab, at the bottom, under a bold line with the date, the time and the question.
   - Claude checks dates, counts, names and order against the records. The records win on figures, and Claude says so in chat.
   - The user's design reasons, how they picture a design, and who shaped a persona are theirs and are not checked.
   - The shaped version goes under the question, marked new with the date.
   - Claude shows it in chat with which words are Claude's, what was checked and what was left out. Short.
   - One dictation often answers two questions. Each piece goes under the question it answers.
4. **Build the new structure.** The user's words are copied unchanged, and Claude's lines are marked **[FROM RECORDS]**. The order and titles are the user's to rule. A case study need not follow one formula.
5. **Do the "well... what?" pass** (also called the connective tissue pass). Claude reads it cold, as someone who has never seen the project.
   - Each spot where a reader would ask "well, what?" or "can I see it?" gets a checkbox with a writing prompt and context from the records, placed under the paragraph it is about.
   - There are three kinds: "Reader asks" (a term or claim never explained), "Missing" (something in the records the page leaves out), and "Connective tissue" (a missing hand-off between sections).
   - Claude drafts nothing for these, and first searches the user's other case studies and every dictation tab for words they have already written.
   - The user answers by typing under the box. Claude copies the answer into the dictation tab exactly, then lays one suggestion under it.
6. **Make the polished read**, in a new tab. Each shaped paragraph is a suggestion.
   - Where the user has given no words, it says "[Needs your words: ...]" and nothing is drafted.
   - Before the user reads a section, Claude compares it with the dictation tab so nothing of theirs is lost.
   - A tangled section is redone whole, as one suggestion. For a thin one, Claude checks the dictation tab first.
7. **Hand off.** Making the page easy to scan and building it are separate steps, done after the words are settled. If the user has a writing-voice guide, every reader-facing sentence goes through it.

## Standing rules

These come from the designer's own corrections while writing four case studies this way.

- **Cuts stay visible.** "i want the cut text left in just strikethrough it." Later cuts are saved word for word in Records.
- **Comment-only means comment-only.** "do not edit! only comment."
- **Approvals happen in the document, not in chat.** "I want veto power"
- **Voice matches the document.** Claude never uses the user's writing habits more than they do.
- **Never suggest cutting or rewording a line the user typed or picked.**
- **If the user has hand-edited Claude's text,** ask "I see you changed this, is that correct?" first.
- **Before moving or cutting a paragraph,** read the whole section and check how it ends afterward.
- **Check the live document,** not what a handoff says about it.
- **Trace a story to its first record** before writing who did what.
- **One rulings list** lives in the Records tab, so a new chat does not ask again.
- **Replies stay short.**
