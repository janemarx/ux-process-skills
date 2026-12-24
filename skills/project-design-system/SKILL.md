---
name: project-design-system
description: "Scaffolds and maintains the Design System.md file for each design project (bootcamp projects, capstones, future projects). The Design System.md is the build contract: it maps the designer's sketches and concepts to specific Figma components and codifies the creative direction only the designer decides. Without this file, builds become guesswork. Use this skill whenever the user is working on the design language for a project (palette, typography, spacing, components, patterns), or when figma-mcp-helper needs the build contract for a project, or when the user says \"set up the design system,\" \"design language for [project],\" \"component inventory,\" \"creative direction notes,\" \"what components do we use for X,\" or any reference to design system files. Especially trigger at the start of the design phase of a new project. The skill writes Design System.md files to `[project]/Design System.md` and works in tandem with figma-mcp-helper (which consumes the file during build proposals)."
---

# Project Design System

Per-project design system files. The build contract between the designer's sketches and the Figma file. Each active project has one. Without it, builds become guesswork and the figma-mcp-helper has nothing to reference.

## Where the file lives

`<project>/Design System.md`

One per project. Updated as design decisions get made during the project. Read by `figma-mcp-helper` during build proposals.

## What the file contains

The standard structure below. Sections can be empty placeholders early in a project; they fill in as decisions get made. Don't invent decisions to fill placeholders; leave them blank and ask the designer.

Brand-hours fields (`brand_hours_used`, `brand_hours_cap`, the Status line, the Hours budget section): if your brief caps brand hours, track them here; otherwise delete these fields.

```markdown
---
type: design-system
project: <project name>
source: obsidian
last_updated: YYYY-MM-DD
brand_hours_used: <X>
brand_hours_cap: <Y>
---

# <Project Name>: Design System

## Status
Current as of YYYY-MM-DD. Brand hours used: X / Y (per brief cap).

## Design language
- **Aesthetic:** <short descriptor, e.g., "civic editorial," "indie zine," "warm utility">
- **Mood references:** <3–5 visual touchstones: websites, brands, artists, design movements>
- **Where this is and isn't:** <constraints: what NOT to do>
- **Mood board:** <file path and/or Figma node-id>. REQUIRED before any visual build. Empty = stop condition, same as the other empty-section stops in figma-mcp-helper.

## Palette

### Primitives (raw values, scale-named, no usage meaning)
| Token | Hex | Notes |
|---|---|---|
| purple/500 | #HEX | |

### Semantic (usage-named; each row aliases a primitive, never raw hex)
| Token | Aliases | Use |
|---|---|---|
| surface/default | neutral/50 | screen background |

Figma variables mirror these two layers exactly (figma-mcp-helper, core principle 7).

## Typography
| Token | Font | Weight | Size | Line height | Use |
|---|---|---|---|---|---|

## Spacing scale
<list, e.g., 4, 8, 12, 16, 24, 32, 48>

## Component inventory
What kinds of things exist in this design. By category.

### Cards
- <variant name>: <one-line> (<Figma node-id when known>)

### Tiles
- ...

### Forms
- ...

### [add categories as needed]

## Component states & tiers (a checklist to ASK, never autopilot)
For every interactive component, record which of these the designer wants:
- States: Default / Hover / Focused / Pressed / Disabled
- Buttons additionally: Primary / Secondary / Tertiary tiers
- **Minimum tap target for this project:** <e.g. 48 × 48>. Applies to EVERY interactive control. The visible mark may be smaller than the target; only the hit region has to meet the number.
Unrecorded = undecided = ask the designer. The skill never auto-builds states the designer hasn't ruled on. (This is the standard set; the designer decides per project.)

## Component-to-Figma mapping
Once the Figma library is set up, list specific instances with node-ids:
- <pattern name>: <component name> @ <node-id>

This is the precision spec figma-mcp-helper uses during builds.

## Pattern templates
Where the same pattern appears across multiple screens, document it once.

### <Pattern name>
Structure: <description>
Components used: <list>
Notes: <creative direction>

## Creative direction (the things only the designer decides)
Hard rules from the designer that are non-negotiable for this project. Surface contradictions when the designer gives ambiguous direction.

- <Rule>
- <Rule>

## Pages / screens
- <Screen name>: not started | sketched | wireframed | hi-fi | shipped

## Hours budget (brand-specific)
Per the brief, brand work is capped at <X> hours. Track here.
Running total: <Y> hours.
```

## When to invoke this skill

- **At the start of a project's design phase:** scaffold the Design System.md with placeholders
- **When the designer makes a design decision:** record it in the right section
- **When figma-mcp-helper needs to propose a build:** it reads Design System.md as the spec
- **When the user asks "what component should I use for X":** check the inventory and mapping; if missing, propose adding it

## Working pattern

### Scaffold mode (new project)

1. Read the project's brief and brief-related decisions from the project's state file (e.g., `<project>/CLAUDE.md`)
2. Create `Design System.md` with the template structure
3. Pre-fill what's already decided (brand-hour cap from the brief if it sets one, status, project name)
4. Leave the rest as placeholders with a TODO comment
5. Confirm with the designer that the placeholders match their current thinking

### Update mode (decision happens during project)

1. Read current Design System.md
2. Identify the right section for the new decision
3. Plan-gate: show the designer the proposed addition in a line or two (which section, what it says), then "Go?". Write it on go.
4. Update `last_updated` in frontmatter

### Build-spec mode (figma-mcp-helper is about to propose)

1. Read Design System.md fully
2. Surface the relevant section to the build proposal (component inventory + pattern template + creative direction notes)
3. If something the build needs isn't in the Design System.md, stop and ask the designer to decide; don't invent

## Hard rules

- **Anything that carries a prototype reaction must be a component instance.** Never a raw TEXT node, never a bare primitive. A text glyph can't hold variants, can't carry states, and (critically) sits outside the type ramp, so nothing constrains its size and it drifts silently. Deliberate hotspot rectangles are the one exception; name them `Hotspot / <what>` so they read as intentional.
- **Componentizing a container is not componentizing the control inside it.** This rule exists because a `Header` master was built correctly and ticked off as done while the back chevron *inside* it stayed a raw text glyph, and more copies of the same control grew loose on screens outside any header: two sizes, no text style, no tap-target standard met, while the `Title` node in the same master sat on the ramp and never moved. **When a master is built, check every interactive child, then sweep the page for the same control living outside the master.** See `figma-hygiene-audit` Scan 4.
- **When a master's measured numbers change, restate every table that quotes them, not just the changelog.** This rule exists because a master's size change was logged correctly in the changelog while the anatomy line and the component table above it kept the old figures, and the kit captions then copied the stale lines. After any master edit, grep the file for the old figures and fix each one.
- **Never invent design decisions.** If a section is empty and a build needs that decision, ask the designer. Don't fill in placeholders with reasonable-sounding defaults.
- **Never copy from the designer's portfolio-site design system** unless the designer explicitly says to. The portfolio's aesthetic belongs to the portfolio. Each project has its own visual direction.
- **Always show updates before writing.** Design system decisions are the spec; they never get added silently. Show the update as a short plan, then "Go?".
- **Update `last_updated` and brand_hours_used (when tracked)** every time the file changes.
- **Respect the brand-hours cap.** If your brief caps brand hours, track them in this file; otherwise delete the brand-hours fields. When the running total approaches the cap, flag it.

## Cross-references

- **`figma-mcp-helper`:** reads Design System.md during the propose step of any build. The Design System.md is the precision spec figma-mcp-helper has been missing.
- **The project's state file** (e.g. `<project>/CLAUDE.md`): each project's state file should reference its Design System.md location.
- **`design-collaborator`:** operating manual. Doesn't conflict with this skill; design-collaborator covers HOW to work with the designer; this skill covers WHAT the design system is for a specific project.
- **Notion mirror:** Design System.md has `source: obsidian` and can be mirrored to Notion if needed; the Obsidian file stays the source.

## Exception: projects using an existing design system (like adding a feature to an existing app)

If the project is extending an existing design system (e.g. Apple's Human Interface Guidelines for a feature added to an iOS app), the Design System.md is much thinner:

- **Design language:** the existing system's
- **Palette/Typography/Spacing:** "use existing system's" + link to source
- **Component inventory:** map of "my screen / interaction → existing component name + node-id"
- **Creative direction:** the variant choices the designer is making within the existing system

The skill still applies; the file is just shorter.

## When in doubt

Ask. The Design System.md is the contract between the designer's intent and the Figma file. Building without it is guesswork. Building with stale or invented decisions is worse than guesswork.
