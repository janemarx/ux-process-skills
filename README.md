# UX Process Skills for AI

30 UX process skills for working with an AI collaborator, packed as a Claude plugin. I built them one at a time while designing, testing and shipping real projects in a UX bootcamp.

It is for designers who still want to do the designing. No skill picks the look for you: these help you build what you designed, much of it in Figma.

The skills slow the AI down, which puts you in control of the work. It reads the real file before it states a fact, shows a short plan and waits for your go, and asks again before it deletes or overwrites anything.

It also works in context: your project notes live in a vault, and the AI works from them. A vault is one folder on your own computer that holds everything. Don't have one? See [Set up a vault](#set-up-a-vault).

[Get it](#get-it)

I started putting these skills together in April 2026, each time something went wrong or I kept repeating myself. I still change them.

The house rule runs through all of them: **you research, sketch and think. The AI builds and proposes. You direct and design.**

The skills start from your work: your interview synthesis, your paper sketches, your own writing.

## Start here

How I start a session: I load vault-bootstrap and design-collaborator, then say what I want in my own words. It can be stream of consciousness. I add other skills as the conversation goes. Sometimes I ask the AI to consult the skill library to help harness the plan. Further into a conversation I might say: "What skills are we using? Let's consult the skill library to make sure we're harnessed correctly."

The box below is the rules I work by, written down. Put it in your instructions file once, so every chat starts with them and you don't have to repeat them.

Copy this into your main instructions file (in Claude Code, that is `CLAUDE.md`):

```
House rule: I research, sketch and think. You build and propose. I direct and design.

- One plan gate: a short plain-language plan, assumptions stated, real decisions
  named, then "Go?". On go, act.
- Verify first: read the real file, record or canvas before stating anything as fact.
- Ask again only before something destructive (delete, overwrite, sync, publish) or
  when the answer isn't in the project records.
- Anything you would be inventing (copy, structure, scope) is my decision. Mechanics
  (fit, spacing, sample data, record corrections) are your call, stated in the report.
- Records: each project has its own CLAUDE.md that says where it stands. Read it,
  and the newest handoff, before you answer. If they disagree, the newest handoff
  wins.
- If a project has no CLAUDE.md yet, offer to make one: what the project is,
  where it stands, decisions made, open items, the next step, and the date it
  was last updated.
- Keep the project's CLAUDE.md current: offer to update it when something is
  finished, a decision changes, or the session ends.
- When I say I'm done or ready to hand off, write a short file in the project
  folder, named handoff, the date and the topic (for example
  handoff-2026-12-24-plugin-page.md), with what was said and decided. Update
  the project's CLAUDE.md, and give me a line to paste into a new chat that
  points to the handoff.
- When a chat starts from a handoff, read it, then ask me what I want to add before
  you start. My answer can be stream of consciousness. Don't go from the handoff
  alone.
- When I say I'm frustrated, stop and check the records with me. Something is
  usually off: something to prune, or a CLAUDE.md to fix. Propose the fix and
  wait for my yes.
- Never prune or tidy my records without me. Propose it and wait for my yes.
```

This is not a skill. Skills load only when a task calls for them. Your instructions file loads at the start of a session: by itself where your app reads it (Claude Code does), or when you load vault-bootstrap.

In my experience, new models often skip skills for a while after they come out. Putting the rule in the instructions file gives it a better chance, because that file is read at the start of the session. A model can still ignore that file too, so this is a best effort, not a guarantee.

check-yourself and design-collaborator carry the plan gate too.

## How the records work

The skills work best when your AI can read what you already decided. I keep three kinds of record in my vault. CLAUDE.md is what Claude calls its instructions file. Other tools have their own name for the same file.

No vault yet? [Set up a vault](#set-up-a-vault) walks you through it.

- **One main CLAUDE.md.** It loads at the start of every session and points to each project. vault-bootstrap loads it.
- **One CLAUDE.md per project.** It says where the project stands right now. Put this line near the top so it stays current: "Whenever you work in this folder, offer to update this file when something is finished, a decision changes, or the session ends."
- **A handoff when I'm done with a chat.** I close out every conversation. I say I'm done, or ready to hand off, and the AI writes the handoff: a short file in the project folder, named handoff, the date and the topic (for example handoff-2026-12-24-plugin-page.md), with what was said and decided. Then it updates the project's CLAUDE.md. It is not fully automatic. You have to take part a little, so what happened in the chat doesn't stay only in the chat. If the handoff and the CLAUDE.md disagree, the newest handoff wins.

  **Don't lean on the prompt.** The AI also gives me a line to paste into the new chat. Sometimes it gets stuck on small decisions and slows me down. The handoff is already written, so I open the new chat by saying what I want in my own words, and let the AI read the handoff for the rest. Starting fresh this way also keeps the AI's context fresh.

**ripple is a different thing.** At important moments it makes sure every doc says the same thing across the board.

That is how a new chat starts out knowing the project, and how I can find what I decided months later.

**Pruning is yours.** This plugin does not keep your records organized for you. I don't schedule pruning, and it never happens without me. I'm there: the AI proposes what to prune, and I say yes or no. I only do it when I feel friction. When you start getting frustrated, that is the best time to open a new chat and say so. It usually means something in the records is off: something to prune, or a CLAUDE.md to fix.

## Spotlight

The most important skills, and the ones I use the most.

- **[check-yourself](skills/check-yourself/SKILL.md):** makes the AI stop and check your project records before it deletes, overwrites, states a fact or adds something you never decided. That includes your Figma canvas. ⚠ Heads up: it asks a lot. [Download](downloads/check-yourself.zip)
- **[director-mode](skills/director-mode/SKILL.md):** runs a design decision as a few options with a recommended pick and a quick picture, one decision at a time, with you as the director. Works best in Claude, which can draw the options as pictures right in the chat. [Download](downloads/director-mode.zip)
- **[vault-bootstrap](skills/vault-bootstrap/SKILL.md):** gets an AI oriented at the start of every session by loading your vault's main instructions file first, so you stop re-explaining your setup. Template. [Download](downloads/vault-bootstrap.zip)
- **[design-collaborator](skills/design-collaborator/SKILL.md):** an operating manual for an AI design collaborator. Template. [Download](downloads/design-collaborator.zip)
- **[figma-mcp-helper](skills/figma-mcp-helper/SKILL.md):** rules for reading and writing Figma through MCP without breaking the file. [Download](downloads/figma-mcp-helper.zip)
- **[loopdeeloop](skills/loopdeeloop/SKILL.md):** builds, has a fresh reviewer check the work cold, fixes, and repeats until a round comes back clean. ⚠ Heads up: it uses a lot of tokens, so set a round limit. [Download](downloads/loopdeeloop.zip)
- **[ux-case-study-writer](skills/ux-case-study-writer/SKILL.md):** you write your case study, and the AI keeps your words, checks the facts, organizes and marks the gaps. Claude only, for now. [Download](downloads/ux-case-study-writer.zip)

## The map

```
        UX PROCESS SKILLS FOR AI
        you research, sketch and think. the AI builds and proposes. you direct and design.
        ==================================================================================

   =====  START HERE  =====
   THE HOUSE RULE + THE PLAN GATE  (not a skill: goes in your instructions file)
   [ plan  ->  "Go?"  ->  you say go  ->  it acts ]
              |
   [ check-yourself ]                 checks your records before it acts   (⚠ HEADS UP: ASKS A LOT)
   [ vault-bootstrap ]                load your instructions first   (TEMPLATE)
   [ design-collaborator ]            an operating manual for your AI   (TEMPLATE)
   [ curate-skill-library ]           one library for all your skills   (TEMPLATE)
              |
              v
   =====  YOU DECIDE  =====
   [ director-mode ]                  one decision at a time, options + a picture   (WORKS BEST IN CLAUDE)
   [ review-gate ]                    approve a batch of items in one form
   [ sorting-board ]                  drag items into buckets yourself
   [ design-direction-bakeoff ]       compare looks side by side, then choose
              |
              v
   =====  1. RESEARCH  =====
   [ participant-recruitment ]        get the right people in the room   (TEMPLATE)
   [ interview-synthesis-pipeline ]   raw quotes -> themes you confirm   (TEMPLATE)
   [ usability-session-capture ]      one test session -> a clean record   (TEMPLATE)
   [ usability-metrics ]              SUS, SEQ, completion, severity
              |
              v
   =====  2. THINK IT THROUGH  =====
   [ concept-shaper ]                 early idea -> lean brief   (TEMPLATE)
   [ ux-mentor ]                      a colleague to argue the design with   (TEMPLATE)
   [ project-design-system ]          the build contract: sketch -> component
              |
              v
   =====  3. BUILD IN FIGMA  =====
   [ figma-mcp-helper ]               drive Figma through MCP reliably
   [ figma-naming ]                   layers named right
   [ figma-hygiene-audit ]            clean file before anyone sees it
   [ prototype-wiring-spec ]          screens -> a clickable prototype
   [ figma-prototype-video-tricks ]   typing and screenshot effects
   [ tweak-loop ]                     collect tweaks, apply in one pass   (TEMPLATE)
              |
              v
   =====  4. CHECK IT  (you call these on purpose)  =====
   [ loopdeeloop ]                    build, cold review, fix, repeat   (⚠ HEADS UP: USES A LOT OF TOKENS)
   [ honest-review-and-text-map ]     a retro graded by a fresh reviewer   (TEMPLATE)
   [ deliverable-consistency-audit ]  every surface tells one story
              |
              v
   =====  5. KEEP THE RECORD  =====
   [ figma-freeze ]                   lock an old iteration as a record
   [ ripple ]                         docs stay in step with the work   (TEMPLATE)
   [ switchboard ]                    one board: where every project stands   (TEMPLATE)
   next session, vault-bootstrap loads this record
              |
              v
   =====  6. SHOW IT  =====
   [ ux-case-study-writer ]           you write it, the AI keeps your words   (CLAUDE ONLY, FOR NOW)
   [ text-map ]                       show the workflow as a plain map
   [ house-style ]                    pages and diagrams in your own look   (TEMPLATE)
```

## Labels

- **Template:** fill in the parts in [brackets] before you use it.
- **⚠ Heads up: asks a lot.** It stops and asks before risky actions. It is slower, and it is meant to be.
- **⚠ Heads up: uses a lot of tokens.** It starts a fresh reviewer again and again. Set a round limit.
- **Claude only, for now:** depends on a Claude feature. I'm still working on a version that works with any AI.
- **Works best in Claude:** it is written to run in other tools, but I haven't tested that yet. Claude can draw the options as pictures right in the chat.

## All skills

### Start here

First: the house rule and the plan gate, above. They are not a skill. They go in your instructions file.

| Skill | What it does | Label | Download |
|---|---|---|---|
| [check-yourself](skills/check-yourself/SKILL.md) | Makes the AI stop and check your project records before it deletes, overwrites, states a fact or adds something you never decided. That includes your Figma canvas. | ⚠ Heads up: asks a lot | [zip](downloads/check-yourself.zip) |
| [vault-bootstrap](skills/vault-bootstrap/SKILL.md) | Gets an AI oriented at the start of every session by loading your vault's main instructions file first, so you stop re-explaining your setup. | Template | [zip](downloads/vault-bootstrap.zip) |
| [design-collaborator](skills/design-collaborator/SKILL.md) | An operating manual for an AI design collaborator. | Template | [zip](downloads/design-collaborator.zip) |
| [curate-skill-library](skills/curate-skill-library/SKILL.md) | Keep all your skills in one library folder, then get them into Claude as your own plugin, or into another agent. The plugin step needs your own build script. | Template | [zip](downloads/curate-skill-library.zip) |

### You decide

| Skill | What it does | Label | Download |
|---|---|---|---|
| [director-mode](skills/director-mode/SKILL.md) | Runs a decision as option chips with a recommended pick and a simple picture, one decision at a time. | Works best in Claude | [zip](downloads/director-mode.zip) |
| [review-gate](skills/review-gate/SKILL.md) | Builds an HTML form for approving a batch of items, then reads the answers back. |  | [zip](downloads/review-gate.zip) |
| [sorting-board](skills/sorting-board/SKILL.md) | Builds a drag-and-drop board so you rank or bucket items, then exports the result. |  | [zip](downloads/sorting-board.zip) |
| [design-direction-bakeoff](skills/design-direction-bakeoff/SKILL.md) | Builds competing visual directions side by side so you pick one. |  | [zip](downloads/design-direction-bakeoff.zip) |

### 1. Research

| Skill | What it does | Label | Download |
|---|---|---|---|
| [participant-recruitment](skills/participant-recruitment/SKILL.md) | Drafts short outreach emails to recruit research participants. Saves a draft in your email and never sends. | Template | [zip](downloads/participant-recruitment.zip) |
| [interview-synthesis-pipeline](skills/interview-synthesis-pipeline/SKILL.md) | Turns raw interviews into a quote bank and theme tags you confirm, quoted exactly and attributed. The AI does not write the insights. | Template | [zip](downloads/interview-synthesis-pipeline.zip) |
| [usability-session-capture](skills/usability-session-capture/SKILL.md) | Processes one moderated usability session into a transcript, results and a session record. | Template | [zip](downloads/usability-session-capture.zip) |
| [usability-metrics](skills/usability-metrics/SKILL.md) | Scores and checks SUS, SEQ, completion rates and severity ratings. |  | [zip](downloads/usability-metrics.zip) |

### 2. Think it through

| Skill | What it does | Label | Download |
|---|---|---|---|
| [concept-shaper](skills/concept-shaper/SKILL.md) | Gives an early idea structure (problem, audience, MVP, open questions) without killing it. | Template | [zip](downloads/concept-shaper.zip) |
| [ux-mentor](skills/ux-mentor/SKILL.md) | A UX colleague for critiques, usability questions and interaction patterns. It holds your work to your own design philosophy. | Template | [zip](downloads/ux-mentor.zip) |
| [project-design-system](skills/project-design-system/SKILL.md) | Keeps a project's design system file: the contract between sketches and Figma components. |  | [zip](downloads/project-design-system.zip) |

### 3. Build in Figma

| Skill | What it does | Label | Download |
|---|---|---|---|
| [figma-mcp-helper](skills/figma-mcp-helper/SKILL.md) | Rules for reading and writing Figma through MCP without breaking the file. |  | [zip](downloads/figma-mcp-helper.zip) |
| [figma-naming](skills/figma-naming/SKILL.md) | Names layers, frames, components and variants, and fixes names copied from placeholder text. |  | [zip](downloads/figma-naming.zip) |
| [figma-hygiene-audit](skills/figma-hygiene-audit/SKILL.md) | Audits a Figma page for placeholder text, layer debris, tap-target and text-style problems, then fixes them with a dry run first. |  | [zip](downloads/figma-hygiene-audit.zip) |
| [prototype-wiring-spec](skills/prototype-wiring-spec/SKILL.md) | Turns a folder of Figma screens into a wired, testable prototype. |  | [zip](downloads/prototype-wiring-spec.zip) |
| [figma-prototype-video-tricks](skills/figma-prototype-video-tricks/SKILL.md) | The typing effect and the screenshot moment for prototype walkthrough videos. |  | [zip](downloads/figma-prototype-video-tricks.zip) |
| [tweak-loop](skills/tweak-loop/SKILL.md) | Collects design tweaks while you click through, draws options, takes your rulings, then applies them in one pass. | Template | [zip](downloads/tweak-loop.zip) |

### 4. Check it

You call these on purpose.

| Skill | What it does | Label | Download |
|---|---|---|---|
| [loopdeeloop](skills/loopdeeloop/SKILL.md) | A quality loop: build, cold review by a fresh reviewer, fix, repeat until clean. Warning: no round limit built in. Set one when you run it, or it can use up all your usage. | ⚠ Heads up: uses a lot of tokens | [zip](downloads/loopdeeloop.zip) |
| [honest-review-and-text-map](skills/honest-review-and-text-map/SKILL.md) | An end-of-session retrospective with a map of how the work got done, run by a fresh reviewer. | Template | [zip](downloads/honest-review-and-text-map.zip) |
| [deliverable-consistency-audit](skills/deliverable-consistency-audit/SKILL.md) | Checks that every surface of a deliverable tells the same story. |  | [zip](downloads/deliverable-consistency-audit.zip) |

### 5. Keep the record

| Skill | What it does | Label | Download |
|---|---|---|---|
| [figma-freeze](skills/figma-freeze/SKILL.md) | Freezes an old Figma page so later component, style or variable edits can't change it. |  | [zip](downloads/figma-freeze.zip) |
| [ripple](skills/ripple/SKILL.md) | Keeps project docs in agreement with the work as it changes. | Template | [zip](downloads/ripple.zip) |
| [switchboard](skills/switchboard/SKILL.md) | One board for all your projects: a to-do list with a status pill on every task. The AI keeps it current. | Template | [zip](downloads/switchboard.zip) |

Next session, vault-bootstrap loads this record.

### 6. Show it

| Skill | What it does | Label | Download |
|---|---|---|---|
| [ux-case-study-writer](skills/ux-case-study-writer/SKILL.md) | You write the case study. The AI keeps your words, checks the facts, organizes and marks the gaps. | Claude only, for now | [zip](downloads/ux-case-study-writer.zip) |
| [text-map](skills/text-map/SKILL.md) | Turns any workflow into a plain ASCII map. |  | [zip](downloads/text-map.zip) |
| [house-style](skills/house-style/SKILL.md) | Builds pages and diagrams in your own house style: your palette, your two fonts, your diagram colors. | Template | [zip](downloads/house-style.zip) |

## Templates

- **[vault-bootstrap](skills/vault-bootstrap/SKILL.md):** gets an AI oriented at the start of every session by loading your vault's main instructions file first, so you stop re-explaining your setup. [Download](downloads/vault-bootstrap.zip)
- **[design-collaborator](skills/design-collaborator/SKILL.md):** an operating manual for an AI design collaborator. [Download](downloads/design-collaborator.zip)
- **[curate-skill-library](skills/curate-skill-library/SKILL.md):** keep all your skills in one library folder, then get them into Claude as your own plugin, or into another agent. The plugin step needs your own build script. [Download](downloads/curate-skill-library.zip)
- **[participant-recruitment](skills/participant-recruitment/SKILL.md):** drafts short outreach emails to recruit research participants. Saves a draft in your email and never sends. [Download](downloads/participant-recruitment.zip)
- **[interview-synthesis-pipeline](skills/interview-synthesis-pipeline/SKILL.md):** turns raw interviews into a quote bank and theme tags you confirm, quoted exactly and attributed. The AI does not write the insights. [Download](downloads/interview-synthesis-pipeline.zip)
- **[usability-session-capture](skills/usability-session-capture/SKILL.md):** processes one moderated usability session into a transcript, results and a session record. [Download](downloads/usability-session-capture.zip)
- **[concept-shaper](skills/concept-shaper/SKILL.md):** gives an early idea structure (problem, audience, MVP, open questions) without killing it. [Download](downloads/concept-shaper.zip)
- **[ux-mentor](skills/ux-mentor/SKILL.md):** a UX colleague for critiques, usability questions and interaction patterns. It holds your work to your own design philosophy. [Download](downloads/ux-mentor.zip)
- **[tweak-loop](skills/tweak-loop/SKILL.md):** collects design tweaks while you click through, draws options, takes your rulings, then applies them in one pass. [Download](downloads/tweak-loop.zip)
- **[honest-review-and-text-map](skills/honest-review-and-text-map/SKILL.md):** an end-of-session retrospective with a map of how the work got done, run by a fresh reviewer. [Download](downloads/honest-review-and-text-map.zip)
- **[ripple](skills/ripple/SKILL.md):** keeps project docs in agreement with the work as it changes. [Download](downloads/ripple.zip)
- **[switchboard](skills/switchboard/SKILL.md):** one board for all your projects: a to-do list with a status pill on every task. The AI keeps it current. [Download](downloads/switchboard.zip)
- **[house-style](skills/house-style/SKILL.md):** builds pages and diagrams in your own house style: your palette, your two fonts, your diagram colors. [Download](downloads/house-style.zip)

Thirteen skills are templates: vault-bootstrap, design-collaborator, curate-skill-library, participant-recruitment, interview-synthesis-pipeline, usability-session-capture, concept-shaper, ux-mentor, tweak-loop, honest-review-and-text-map, ripple, switchboard and house-style. To use one, copy its folder from `skills/` into your own skills folder and fill in the parts in [brackets] there. One more skill has one fill-in: ux-case-study-writer (your case study questions).

You don't have to fill them in by hand. Give the template to your AI agent and have it help you fill it out. It may already know some of the answers. Give it your files too: a brand kit or style guide fills in the colors and fonts in house-style, and your instructions file fills in much of design-collaborator. Better: run a session in director-mode, load each template, and make it your own. You get a feel for director-mode that way, because it presents options for you to pick from.

If you install the plugin, edits inside the installed copy are lost when it updates, so keep your filled-in versions in your own skills folder. Then add your filled-in copies to your app as skills. In the Claude app, zip the folder and upload it as a skill (first turn on code execution, under Settings, Capabilities). In Claude Code or another agent, put the folder in the agent's own skills folder. The blank ones from the plugin still load, so start each of your descriptions with "My filled-in copy, use this one." vault-bootstrap needs this most. A copy kept only in a folder inside the vault may not load in a new chat, because the vault is not connected until this skill runs.

## Set up a vault

### What a vault is

A vault is a folder. Mine holds everything: markdown files, HTML files, my project files, PDF exports, audio recordings and transcripts. Markdown is easy for the AI to read. HTML is easy for me to read.

Obsidian is a free program for viewing markdown files. The folder works without it. Syncing between computers is the part Obsidian charges for, $5 a month. Syncthing does it for free.

It's the first time in my life I've had the file system I imagine in my head, in real life.

### How to set one up

1. **Get your chats.** Download your data from ChatGPT and everybody else. Or go through one by one and have each AI write a markdown summary of the conversation.
2. **Talk out your folders.** Talk to your AI, ask it a bunch of questions, and figure out a folder structure based on your life.
3. **Make the rules.** Ask it about sorting. Ask it about naming. You make all the choices. One of mine: the AI is not allowed to make its own top level folders.
4. **Put the chats in.** Use Obsidian and an import plugin to bring everything in and sort it. I used Nexus AI Chat Importer. Expect a few rounds of telling the AI where things go.
5. **Tell /vault-bootstrap.** Have your AI customize the skill to you and the vault you set up, so it knows where things go based on the topic you're on.
6. **Work from it.** After that you don't import anything. The AI writes the file paths into your project files and writes itself handoffs.

### One prompt to start

Paste this into your AI and it walks you through all six.

```
We're setting up my vault. A vault is one folder on my computer that
holds everything: notes, project files, PDFs, recordings,
transcripts.

You take the reins and walk me through it. Ask me one question at a
time and wait for my answer. If you can't do something yourself,
walk me through it one step at a time.

1. Ask who I am, what I do, and what I want the vault for.
2. Ask if I have my chats yet. If I don't, tell me how to export
   them from each AI I use, or how to have each one write a markdown
   summary of a conversation. If an export takes a while, keep going
   and come back to it.
3. Ask me questions about my life and my work until we have a folder
   structure. Ask where on my computer the vault goes and what to
   call it. Show it to me. I approve it before you make anything.
4. Ask me about sorting and naming: where each kind of thing goes,
   how files get named, what happens when something doesn't fit. I
   make every choice. Write my choices down as rules in one
   instructions file at the top of the vault (in Claude, that is
   CLAUDE.md).
5. Help me install Obsidian, which is free, and a chat import
   plugin. Nexus AI Chat Importer is one. Bring my chats in and sort
   them by my rules. Ask me about anything that doesn't fit.
6. If I have the /vault-bootstrap skill, update it to match this
   vault and these rules.

Rules for you: never make a top level folder without asking me.
Never delete anything. Before you move files, tell me the plan in
plain words and wait for me to say go.
```

### If you use more than one computer

```
Help me set up Syncthing so my vault folder stays the same on all my
computers. It's free. Walk me through it one step at a time. Turn on
file versioning before the first sync, so a file deleted on one
computer can be brought back. Tell me when to close Obsidian.
```

### Pruning

The vault can overflow. I don't automate that. I want to be in the loop, so we talk it out when it comes up. Have fun pruning. You're on your own with that.

The same how-to comes with the plugin as a file: [SET-UP-A-VAULT.md](skills/vault-bootstrap/SET-UP-A-VAULT.md).

## Get it

No vault yet? [Set up a vault](#set-up-a-vault) walks you through it.

**The easy way: paste this into Claude**

```
Install the "UX Process Skills for AI" plugin by Jane Marx:
github.com/janemarx/ux-process-skills

1. Read the README and skim the skills first. Tell me what's in
   there, and if anything looks off to you.
2. Install the whole plugin. If you can't do it yourself, walk me
   through it one step at a time.
3. Show me the whole box under "Start here" in the README: the house
   rule and every line under it. When I say go, add all of it to my
   instructions file, or tell me where to paste it. If I have no
   instructions file yet, hold the box until we make one in step 5.
4. Read the director-mode skill and use it for every choice in this
   session: show me options, recommend one, and let me pick. Facts
   about me are plain questions, not options.
5. Ask if I have a vault: one folder on my computer that holds my
   notes and project files. If I don't, read SET-UP-A-VAULT.md in
   the vault-bootstrap skill and walk me through it before the
   templates. Do its vault-bootstrap step with the templates, in
   step 7.
6. Thirteen of the skills are templates with blanks. Tell me what each
   one does in one line and which are quick to set up. Recommend two
   or three to start with, and ask which ones I want to set up.
7. Take me through those one at a time. Before we start, ask me once
   for the files that already hold the answers: my brand kit or style
   guide, my site's CSS, my instructions file. Fill the blanks from
   those and from what you already know about me. Ask me only for
   what is left, as plain questions. If I don't know, leave the blank
   and take out its example. Don't make anything up.
8. Show me each finished skill. When I say go, save the whole skill
   folder as my own copy, outside the plugin, so an update can't
   erase it. Start its description with "My filled-in copy, use this
   one." Swap the template notes at the top for: "My copy. If a
   blank is left, ask me once, write my answer into this copy, then
   carry on." If saving the folder does not add it to my app as a
   skill, also give me a zip to upload. Always do this for
   vault-bootstrap.
9. At the end, tell me what you saved and where, what is still
   blank, and whether I need to restart.
```

**Everything, in Claude Code:**

```
claude plugin marketplace add janemarx/ux-process-skills
claude plugin install ux-process-skills@janemarx
```

Each skill then runs as `/ux-process-skills:<skill-name>`.

To get the newest version in Claude Code, run these two. Zips don't update.

```
claude plugin marketplace update janemarx
claude plugin update ux-process-skills@janemarx
```

The whole plugin adds up to about 5,800 tokens to every session. If you want a few skills, take the zips.

**Everything, in the Claude app:** add this repo as a plugin marketplace on the Plugins page, then add the plugin.

**One skill at a time:** every skill has a zip in `downloads/`. In Claude, upload the zip as a skill. To upload a zip in Claude, first turn on code execution, under Settings, Capabilities. In any other agent, unzip it into the agent's skills folder, or paste the message in the [converter readme](skills/curate-skill-library/OTHER-AGENTS.md) and have the agent do it.

If you plan to change a skill, take its zip. If you also have the plugin, both copies load.

The Figma skills need the Figma MCP server connected to your AI. Figma's free plan and view-only seats get up to 20 AI calls a month, which runs out fast.

**Read first:** open any `skills/<name>/SKILL.md` and copy what you need.

## License

MIT. Made by Jane Marx, [janemarx.com](https://janemarx.com).
