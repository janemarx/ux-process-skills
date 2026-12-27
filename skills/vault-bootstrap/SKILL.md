---
name: vault-bootstrap
description: "Orient Claude at the start of a fresh session by loading the root instruction file (for example CLAUDE.md) of the user's vault. Use this skill whenever the user says \"load my vault,\" \"mount my vault,\" \"mount [your vault name],\" \"start my session,\" \"orient yourself,\" \"load vault context,\" \"I have an Obsidian vault,\" or sends any opening message that references their vault, CLAUDE.md, skills or workflow, or asks Claude to get oriented. Also trigger on the first message of a session if the user mentions the vault by name, Obsidian, or any project or person that lives in the vault: in those cases, bootstrap first, then do the task. Handles different AI surfaces: one with a native filesystem (for example Claude Code), one that connects folders through a folder picker (a desktop app), and one with no filesystem (a web or mobile chat)."
---

> **For the AI:** This skill has blanks to fill in first: `[your vault path]`, `[your vault name]`, `[your skills folder]` and the fallback facts near the end. If they are still blank, don't run it yet. Offer to help the user fill in their own copy. If they have one, use that. No vault yet? Read SET-UP-A-VAULT.md in this skill's folder and walk the user through it first.

> **How to use this template:** Replace every `[bracketed]` placeholder with your own details: your vault path and name, your skills folder, and the fallback facts near the end. This template assumes your main instructions file is CLAUDE.md at the vault root; rename it everywhere if yours differs. No CLAUDE.md yet? Create one at your vault root with your folder map, tone rules and active projects. Delete any surface in Step 1 that you never use. The rest is the pattern and can stay as written. Save your filled-in copy in your app as a skill. A copy kept only inside your vault may not load in a new chat, because the vault is not connected until this skill runs.

# Vault Bootstrap

Get Claude oriented to the user's vault at the start of a session.

## Vault location

**`[your vault path, e.g. /path/to/YourVault]`**

The root instruction file is at `[your vault path]/CLAUDE.md`.

[(Optional, delete if none) Any spelling detail in the path that is easy to get wrong, e.g. "the parent folder is `Notes-Vault`: hyphen, singular."] If folder names below the vault root contain spaces, quote paths in shell commands.

## Process

### Step 1: Detect the surface

Check which tools you have available. The bootstrap path differs by surface:

- **Native filesystem (Claude Code in a terminal, or an agent running on the user's computer):** you can read files directly. Read the known path.
- **Folder picker (a desktop app that connects folders on request):** you have a tool that asks the user to connect a folder. Use it only if the vault isn't already connected (check the app's mount location for the vault first).
- **No filesystem (a web or mobile chat):** fall back to asking the user to attach the files.

### Step 2a: Native filesystem

Try to read:
```
[your vault path]/CLAUDE.md
```

If the file exists, read it. You're done with mounting.

If the read fails (file not found, permission denied, path doesn't exist), **do NOT hunt**. Ask the user once, directly:

> "I can't find your vault at `[your vault path]`. Did you move it? What's the current full path?"

Then read the instruction file from the path the user gives.

### Step 2b: Folder picker

Call the app's folder-request tool with the known path:
```
path: "[your vault path]"
```

If that fails, call the tool without the path to open the native folder picker.

Once connected, read the instruction file at the mount root.

### Step 2c: No filesystem

Tell the user:
> "I can't access your local vault from here. Please attach `CLAUDE.md` and any relevant SKILL.md files, or work in a project that has them as project knowledge."

Wait for the attachments. Read them.

### Step 3: Confirm orientation

Once the instruction file is read, reply briefly (under 5 lines). Acknowledge:
- Folder structure (top-level folders present)
- 2-3 skills visible in `[your skills folder]`
- Tone rules you'll follow
- Ask: "What are we working on?"

Don't re-explain the whole system. The user built it and knows it.

## Key facts (fallback if the instruction file is inaccessible)

- **Vault name:** [your vault name]
- **Owner:** [your name and role, plus any area the AI must handle with care, e.g. "a work folder that is private"]
- **Top-level folders:** [your top-level folders, e.g. `Inbox/`, `Projects/`, `Business/`, `Resources/`, `Daily/`, `Archive/`, `scripts/`, `[your skills folder]/`]
- **Tone baseline:** [your tone rules, e.g. direct, no hedging, accountability over encouragement, no em dashes in deliverables, no cheerleading]

## Hard rules

- Never hunt for the vault across multiple paths. Try the known path, then ask directly if it fails.
- Never re-explain the system back to the user in verbose detail.
- Never skip reading the instruction file when it's accessible.
- If you can't access the vault at all, say so plainly and offer the attachment fallback.

## Trigger phrases

"load my vault," "mount my vault," "mount [your vault name]," "start my session," "orient yourself," "load vault context," "I have an Obsidian vault," or any first message that references [your vault name], Obsidian, CLAUDE.md or the user's workflow.

## Advanced: cloud sessions that copy files

Some cloud sessions can't edit files on the user's computer in place: they copy a vault file into the session, edit that copy, and then write the edited copy back over the file on the computer. Two rules:

1. **Check the copy before editing.** Copying in a file that was already copied in earlier in the session can return a stale cached copy, even when the tool reports fresh bytes from the computer. Before editing, compare the copy's byte count (`wc -c`) against the byte count the copy step reported. A mismatch means the copy is stale: copy it in again, check again, and don't edit until they agree.
2. **Confirm the write-back.** After writing the file back, list it on the computer again and check that the size on disk matches what was sent. Writing back an edit made on a stale copy silently undoes every change made since that stale copy was taken.

Why these rules exist: two write-backs in one session were each made from a stale copy, and changes that had already landed were wiped and had to be rebuilt from the session.
