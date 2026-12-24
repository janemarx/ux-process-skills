---
name: design-direction-bakeoff
description: "Creative-director-led exploration of competing design directions for a design project. Use when the user wants to explore, compare, or choose between MULTIPLE visual directions for a design system, not refine a single locked one. Triggers on \"present me options and let me choose,\" \"I want to be the creative director,\" \"make a second/another design system,\" \"build this one as an option,\" \"explore a different direction,\" \"head-to-head,\" \"bake-off,\" \"which direction,\" \"compare these two looks,\" or any time the user is weighing 2+ aesthetic directions and wants to decide by seeing them in context. Also triggers when the user wants competing options mocked side by side in Figma before committing. AI proposes options; the user decides every call. Hard rule: never modify or overwrite the user's current/locked design system; new directions are always new, distinctly-named files. Owns the explore, compare, decide loop; pairs with project-design-system and figma-mcp-helper."
---

# Design-Direction Bake-Off

The designer runs design-system decisions as a creative director: they want to *see* options in context and pick, not be handed one answer. This skill is the method for exploring competing directions, building them to equal depth, comparing them head-to-head, and helping the designer choose, without ever disturbing what they have already locked.

## When to use / not use

- **Use** when there are (or should be) 2+ competing visual directions and the goal is to decide between them.
- **Don't use** for maintaining a single agreed design system: that's `project-design-system`. Don't use for Figma plugin mechanics: that's `figma-mcp-helper`. This skill calls both; it doesn't replace them.

## The dynamic (non-negotiable)

- **AI proposes, the designer decides.** Every aesthetic call is the designer's. Propose concrete options; never pick an unspecified design decision yourself.
- **Rhythm:** Verify first (read the real files before stating anything as fact). One plan-gate: a short plain-language plan, assumptions stated, real decisions named, then "Go?". On go, act. Ask again only before something destructive (delete, overwrite, sync, publish) or when the answer isn't in the project records. Mechanics (fit, spacing, sample data) are the AI's call, stated in the report. One decision lever at a time.
- Capture each choice with option chips, or a short list if your app has none. *Show* options with an inline visual if your app draws one; otherwise an HTML file. Pictures get faster reactions than prose.

## Hard guardrails

1. **Never touch the locked/current system.** The current `Design System.md` + `Design Tokens.json` are read-only here. New directions are always NEW files. Say it out loud; the designer needs to trust the boundary. Reassure by naming exactly which files you'll edit.
2. **New direction = new, distinctly-named files:** `Design System - <Name>.md`, `Design Tokens - <Name>.json`, `Style Tile - <Name>.html`. Never append to or overwrite the current ones. Mirror the current Design System.md structure/section order so options compare fairly.
3. **Never delete content without confirming.** When the designer kills an option, ask park-vs-delete (the default rule is never-delete; the designer can override). If your AI tool blocks deletion (`rm` returns "Operation not permitted"), deletion needs the user's permission in that tool first.
4. **Verify before claiming done:** WCAG AA on every text/fill combo, valid JSON, names don't collide, and a checksum (shasum) before and after proving the locked files are unchanged.

## Workflow

1. **Read the current system first** (`Design System.md` + tokens) so options build on it, not against it. Confirm which mode you're in (building from scratch vs. against an existing library).
2. **Set the field.** Establish what's being compared: the current/locked direction is the anchor; each new option is a peer. Ground new options in prior exploration (e.g. the project's original moodboard/aesthetic-comparison) rather than a blank slate.
3. **Present options in context, one lever at a time.** Show choices on a *real component* (e.g. the project's main card), not abstract swatches. Lead with the highest-leverage lever (usually the brand accent), then type, then component feel. Keep everything else constant so the designer is comparing one variable. Let the designer pick via a "use this →" affordance or plain answer.
4. **Build chosen directions as full parallel systems.** Each gets doc + tokens + style tile, to equal depth. **Delegate one subagent per direction** with the exact palette/type/spacing so subagents don't re-decide. Tell each subagent the guardrails (don't touch locked files; new names; WCAG; return file list).
5. **Verify** (see guardrails) and report.
6. **Head-to-head.** Render the directions on the SAME surfaces (the everyday object AND the differentiator screen) so the difference stops being cosmetic. Provide a scorecard graded against the *project's actual research*, not generic taste. Give an honest recommendation, then hand the call to the designer.
7. **Mock side by side in Figma** (via `figma-mcp-helper`): probe the file first, build each direction as its own board next to the others, never disturb existing boards, verify on canvas, report node ids. This is where the designer decides.
8. **Tune + close out.** Expect post-Figma tweaks. When tuning one token, watch coupled constraints: moving a brand accent toward a state hue forces that state to move (e.g. a yellow accent can force a yellow warning state to move to another color). After the designer is happy, sync the chosen option's files to the final values, write a handoff/kickoff brief, and flag that the project's state file (e.g. `<project>/CLAUDE.md`) is now stale and must be updated.

## Gotchas / lessons

- **Reassure on the locked system, repeatedly.** Imprecise phrasing like "I'll write it into the tokens" reads as "you're editing my current system." Always name the exact file.
- **Coupled tokens.** A brand/accent change can collide with the semantic state palette; resolve by hue + placement + shape, and re-record the WCAG math.
- **Building screens from the chosen direction** is a separate, later step. This skill ends at "direction picked."

## File conventions

- Options live in the project folder (e.g. `<project>/`) as `Design System - <Name>.md` / `Design Tokens - <Name>.json` / `Style Tile - <Name>.html`.
- Naming collisions: append `-2`. Never overwrite.

## Cross-references

- `project-design-system`: the single build contract a winning direction becomes.
- `figma-mcp-helper`: Figma execution.
- `usability-metrics` / `review-gate`: the "AI proposes, the user decides" guardrail pattern this skill shares.
