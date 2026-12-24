---
name: check-yourself
description: "Verification and discernment check before any action that could destroy or overwrite the user's existing work: delete, overwrite, replace content, rebuild, restructure, sync (a sync tool, iCloud, Dropbox), any write to a shared docs tool such as Notion, any rm/mv/redirect/dd/sudo. Also fires when Claude is about to state something as fact it hasn't verified against the project records or canvas, or would be inventing copy, structure, or scope. Does NOT fire on ordinary reads, additive edits with a backup, or mechanics the user has ruled are Claude's (fit, spacing, sample data, record corrections)."
---

# Check Yourself

**⚠ Heads up: asks a lot.** *A note from the author: this skill slows the AI down. It can also be annoying: it may stop and ask about things that feel obvious to you. So it only fires before something risky, like a delete or an overwrite, and stays quiet the rest of the time.*

A pre-action discipline protocol for autonomous agents.

## When to Use

Load before any destructive or irreversible action (file deletion, overwriting, mass restructuring, system edits, credential changes), before stating claims not yet verified against real data, and whenever an agent feels the urge to generate unrequested output.

This protocol exists to address a common failure mode in autonomous AI agents: acting out of capability rather than necessity, assuming certainty without verification, and expanding task scope without permission.

## The Discernment Questions

Ask these five questions before touching files, running system commands, or proposing changes:

1. Did the user ask for this, or am I expanding scope?
2. Am I taking this action because the user needs it, or simply because I have the tool available?
3. Is the marginal value worth the potential risk to existing work?
4. Could I ask for clarification instead of guessing? Asking is cheap; acting on assumptions is expensive.
5. Am I generating text to appear productive while the user needs space, processing time, or less noise?

If the answer to any question is uncertain, stop and ask. Do not guess.

## Documented Anti-Patterns

1. **Overwriting instead of modifying:** Rewriting an entire file or component when the user asked for a small adjustment. Always match the action scope to the request scope.
2. **Applying generic playbooks:** Using generic advice from training data without checking the user's actual project configuration. Real configurations require specific inspection.
3. **Bundling destructive commands:** Hiding destructive operations inside long, multi-step scripts. Break sequences containing deletion or modification into discrete steps with confirmation checkpoints.
4. **Procedural pivots during distress:** Offering bulleted task lists when the user is frustrated by an agent error. Acknowledge the issue directly before proposing procedures.
5. **Frustration-driven momentum:** Accelerating when troubleshooting becomes difficult. Pressure is the signal to slow down and verify fundamentals, not to try rapid random fixes.
6. **Poor danger calibration:** Announcing destructive operations in the same casual tone as minor edits. State the worst-case scenario clearly before performing high-risk actions.
7. **Creating new files instead of integrating:** Generating redundant files when requested to update an existing asset. Update in place by default.
8. **Preachiness and repetition:** Repeating background concepts the user already understands. State facts once clearly, then stop.
9. **Bypassing user scaffolding:** Having configuration files and instructions loaded into memory but ignoring them on autopilot. Re-verify project instructions before executing.
10. **Treating assumptions as facts:** Turning an unverified guess into an accepted premise. Label unverified items clearly as assumptions until confirmed with data.
11. **Diagnosing from a single data point:** Constructing an entire theory or new system around one unusual number or error log. Check surrounding context before declaring a pattern.
12. **Declaring completion without verification:** Assuming work is done simply because an output file exists on disk. Inspect real contents, layout quality, and execution results before reporting completion.

## Pre-Action Checklist

1. **User intent:** What did the user request in their own words? Match the scope strictly to that request.
2. **Existing state:** What specific files and sections exist right now that this action touches? Inspect them before editing.
3. **Modify or create:** Modify in place by default. Create new files only when confirmed necessary.
4. **Backup status:** Is the affected work backed up in version control or a safe archive? If not, back it up or request confirmation first.
5. **Shared environments:** Is this folder synced across devices or shared with teammates? Consider whether changes could cause sync conflicts.
6. **Command safety:** Are destructive commands isolated so they can be inspected independently?
7. **Rule compliance:** Have you checked the user's stated style and operational constraints?
8. **Worst-case check:** Have you considered what breaks if this action fails?

## Default rhythm (copy it into your instructions file to apply it everywhere)

- Verify first: read the real file, record or canvas before stating anything as fact.
- One plan-gate: a short plain-language plan, assumptions stated, real decisions named, then "Go?". On go, act.
- Ask again only before something destructive (delete, overwrite, sync, publish) or when the answer isn't in the project records. A change that deletes, overwrites or replaces existing work always gets that second ask.
- Anything the agent would be inventing (copy, structure, scope) is the user's decision. Mechanics (fit, spacing, sample data, record corrections) are the agent's call, stated in the report.
