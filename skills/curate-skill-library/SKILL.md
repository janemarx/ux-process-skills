---
name: curate-skill-library
description: "Keep all of the user's AI skills in one library folder in their vault, and get changes from there into the AI they use: packed as their own plugin for Claude, or copied over for another agent. Use whenever the user says \"update [skill],\" \"fix this skill,\" \"make it live in [your app],\" \"publish my skills,\" \"rebuild the plugin,\" \"sync my skills,\" \"use my skills in another agent,\" or edits any SKILL.md and wants the app to see it. One script run plus one install click, and the user never has to watch the plumbing. Also owns the NEW SKILL CHECKLIST. Trigger on any skill-editing request, AND whenever a new skill is created, a draft is promoted from the drafts folder, a skill is retired or absorbed, or the user asks \"is this skill everywhere it's supposed to be.\""
---

> **For the AI:** This skill has blanks to fill in first: the parts in `[brackets]`, starting with `[your app]` and `[your build script]`. If they are still blank, don't run it yet. Offer to help the user fill in their own copy. If they have one, use that. If they only want their skills in another agent, go straight to `OTHER-AGENTS.md`.

> **How to use this template:** Replace the `[bracketed]` placeholders: `[your app]`, `[your app's skills settings]`, `[your skill library folder]` (its path in your vault), `[your plugin folder]`, `[your drafts folder]`, `[your skills index file]`, `[your build script]` (its path) and `[your-plugin-name]`. The plugin steps fit an app that loads skills only from an installed plugin, like the Claude app. For any other agent, use `OTHER-AGENTS.md`, in this skill's folder.

# Curating your own skill library: how to

Your skill library is one folder of skills in your vault. You add to it, fix it and retire what you stop using. This skill keeps that folder in order and gets it into the AI you use.

```
YOUR INSTRUCTIONS FILE
   |  points to
   v
YOUR SKILL LIBRARY      (a folder in your vault, edit here)
   |
   +--> CLAUDE          packed into one plugin file you install
   |
   +--> OTHER AGENTS    copied over with the converter readme
```

1. **Your instructions file points to the library.** Add this line to it: "My skill library is in [your skill library folder]. Edit skills there and nowhere else."
2. **The library holds the originals.** Every change is made there first.
3. **The plugin is a copy.** It is one file, packed from the library, that you install in Claude. Don't edit it. Change the library and pack it again.
4. **The plugin file has one home:** `[your plugin folder]`, a folder you pick. Save each new one there, so you know where the newest one is.
5. **Using another agent?** Skip the plugin and use `OTHER-AGENTS.md`, in this skill's folder.

## The one rule that matters

**The vault edit IS the update. The sync to the app is plumbing: do it silently.**
The user should see exactly two things: a one-line "done" and (if they work in [your app]) a single install button. Do NOT narrate staging, validation, zipping, version bumps, or "why it's a plugin." If the rebuild hits a snag, fix it yourself; only surface a decision the user has to make.

Why this rule exists: narrating the plumbing is what made publishing miserable before.

## Why a rebuild is needed at all (context, not something to explain unprompted)

If [your app] auto-loads any skills folder it finds inside a connected folder, the library must be a folder with a different name. Otherwise the app loads every skill twice: once from the folder and once from the plugin.

Vault skills reach [your app] only through the installed `[your-plugin-name]` plugin, a sealed snapshot. Editing the vault file updates the source of truth (Claude Code sees it at once only if it loads skills from this folder, for example through a symlink), but the app keeps showing the old snapshot until the plugin is rebuilt and reinstalled. Installed plugins have no per-skill editor, so the whole bundle is reinstalled. That is the platform, not a choice.

## Procedure

### 1. Make the vault edit
The original lives at `[your skill library folder]/<name>/SKILL.md`. Make a dated backup copy of the old version first (folder convention: `SKILL.md.bak-YYYY-MM-DD`). If the app reaches the vault through a remote shell, **edit through that shell**: write the new content to a temp file, then `cp` it into place, and check that the saved file matches. Or use Claude Code if it is available. The vault keeps full, rich descriptions; the packaging step handles the app's limits.

If saving the file puts a file card in the chat, that card is plumbing: tell the user to install the plugin, not to save the skill card (a saved standalone copy would duplicate the plugin's).

### 2. Does the change need to be live in *this* app right now?
- If the user is banking a change for later, or uses a tool that reads this folder directly: stop after step 1. Say it's updated. Done.
- If the user is working in [your app] now and needs it visible here: continue.

### 3. Rebuild the plugin (one command)
You need a script that packages your skill library folder into a plugin. The script is not part of this repo. It should:
- include every skill in `[your skill library folder]` except the ones on its exclude list, and skip junk (`.bak` files, `.DS_Store`)
- enforce the app's installer rules (for example description ≤ 1024 chars, no `<xml>` tags) on the packaged copy only, never on the original
- keep an overrides list: a hand-written shorter description for any skill whose description is too long to trim cleanly
- give a warning that names the skill when a description is too long and has no override, instead of cutting it
- bump the plugin version
- write `[your-plugin-name].plugin` into `[your plugin folder]`, then print its path, the new version and the skills it included

Run it:
```
python3 "[your build script]" --out "[your plugin folder]"
```
If the script already knows both folders, `python3 "[your build script]"` is enough. Read its output:
- The plugin path → the file to present.
- A too-long-description warning → add a proper entry to the script's overrides list, rerun. Don't ship a mangled trigger.

### 4. Hand over the button
Present the `.plugin` file with the app's file-sharing tool. Tell the user: click install. It has the same plugin name, so it replaces the old one and doesn't duplicate it. That's the only manual step the app's design requires.

## New skill checklist (born → everywhere)

A new skill is NOT done until every box below is checked. Run the list explicitly at the end and show the user the pass/fail. Only when all seven pass may Claude say **"everywhere it's supposed to be."** That phrase is a certification, not a vibe.

```
1. LIBRARY   SKILL.md exists at [your skill library folder]/<name>/
2. STAGING   if it started in [your drafts folder]:
             MOVE the folder in (move, don't copy), or mark the draft file
             PROMOTED/APPLIED with date + pointer to the live location.
             Never leave a live-looking draft behind: that's how drift starts.
3. INDEX     new skill: add a row to [your skills index file],
             bump the Total count and the Last updated date.
             CHANGED TRIGGER: rewrite that skill's existing row so the index
             says what the description now says, and date the change in the
             row. A stale index row is drift.
4. PACKAGING if the rebuild warns about a long description, add a proper
             entry to the build script's overrides list and rerun.
             Never ship a truncated trigger.
             CHANGED TRIGGER: check the overrides list for that skill first.
             An override silently ships the OLD description over the new one.
             Delete or update the entry before rebuilding.
5. PLUGIN    rebuild + hand the user the one install click (steps 3-4 above)
6. VERIFY    build output lists the skill and the version bumped; confirm
             no duplicate standalone copy is loaded in the app (if one is,
             point the user to [your app's skills settings] to remove it)
7. RETIRE    if this skill replaces or absorbs an old one: RETIRED banner
             at the top of the old SKILL.md, prepend RETIRED to its
             description so it stops auto-triggering, add it to the build
             script's exclude list, and fix every skill / instruction-file
             line that still points at the old name
```

**Retiring a skill runs the same list in reverse:** banner + neutered description on the original (never delete), remove it from the skills index count or mark it retired in its row, fix inbound pointers, add it to the build script's exclude list, rebuild, verify it dropped out of the build output.

**Why this checklist exists:** a validated patch sat unapplied in staging and finished skills never shipped, because "I'm pretty sure it's everywhere" wasn't checkable. Now it is.

## Adding / removing which skills ship
Membership is exclude-based: new skills ship automatically. To hold one back, add its folder name to the build script's exclude list. To ship a skill that's currently excluded, remove it from that list.

## Guardrails
- The vault is the source of truth; the plugin is a generated snapshot. Never hand-edit the packaged copy as the fix: fix the vault or the script, then rebuild.
- Keep the manifest `name` as `[your-plugin-name]` so reinstalls replace cleanly.
- If two `[your-plugin-name]` entries ever appear after install, the install registered as parallel: help the user remove the older one.
- Don't burn the user's time narrating any of this.
