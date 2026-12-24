---
name: figma-naming
description: How to name layers, frames, components, and variants in Figma with one consistent house convention, and how to audit and fix names that were derived from placeholder content. Use this skill whenever the user is naming or renaming anything in Figma, cleaning up a messy layer panel, auditing a file for naming consistency, deciding what to call a component or variant, or asking "is this named right." Also triggers on any Figma file cleanup, design-system tidy pass, layer-panel hygiene, or prep-for-handoff/portfolio work where names matter. Prefer this skill over winging names. Content-derived names are the single most common naming bug, and this skill exists specifically to avoid re-introducing them.
---

# Figma Naming

This skill is about naming things in Figma well: components, variants, and especially the inner layers that the layer panel is full of. It also covers auditing an existing file for bad names and fixing them without breaking anything.

It is intentionally general. Project-specific rules (which page, which components, who decides) live in the project's CLAUDE.md. Read and defer to that first. For the mechanics of driving the Figma MCP (page-load shims, write rollback, the tool surface), see the **figma-mcp-helper** skill. For how naming fits the build contract between sketches and a design system, see **project-design-system**. This skill is the naming layer on top of those.

## The one principle everything else serves

**Name by structure, not by content.**

A layer's name should describe what the thing *is* in the design, not what text happens to be sitting inside it right now. Placeholder content lies. The same card shows "Morning Walk" on one screen and "Evening Hike" on the next. The same nav row shows "Lesson 1" in one state and "Lesson 5" in another. If you name the wrapper after the text it currently holds, the name is wrong the instant the content changes, and it will be wrong on every other instance of the same structure.

This is not a style preference. It is the difference between a name that stays true and a name that quietly rots. The whole audit method below is just a way of finding names that broke this rule, and the whole rename method is a way of fixing them without collateral damage.

The classic bug, and the reason this skill exists: a previous content-inference pass walked the file and named each container after the text inside it. Lesson 1's container got named "Lesson 5 Container" because that variant happened to be displaying lesson 5. Structurally it was never lesson 5. The number was placeholder data wearing a structural name's clothing.

## The house convention

### Components and component sets

Slash-hierarchical, Title Case, singular nouns. The slash creates folder grouping in the assets panel, so the first token is a category and the second is the specific thing:

```
Card/Photo
Card/Course
Nav/Main Bar
Nav/Lesson Item
Filter/Activity Log
Badge/Milestone
Icon/Bookmark
```

This is the standard for design-system libraries and matches how Figma's own published libraries (Material, iOS) are named. Keep categories consistent: don't have both `Card/Photo` and `PhotoCard`.

### Variant property keys

Real property names, never Figma's `Property 1=` defaults:

```
Type=        State=       Size=
Color=       Direction=   Width=
Level=       Selection=
```

Values are Title Case and structural. No `V2`, `V3`, `Variant33`, or `Frame 304` leaking into a value. A variant axis describes a real dimension of difference (a state, a size, a level), so the value should read as a point on that dimension: `State=In Progress`, `Level=2`, `Size=Small`.

### Variables / tokens

Primitives: `family/step`, lowercase: `purple/500`, `neutral/100`, `spacing/4`. Scale numbers, not adjectives (`purple/500`, never `purple/dark`).

Semantic: `role/context`: `surface/default`, `button/primary/bg`, `text/muted`. Usage words, never color words (`button/primary/bg`, not `button/purple`).

The two-layer structure is figma-mcp-helper's rule (core principle 7); this is how the names read. Same logic as components: slash groups, last token is the thing.

### Inner layers

Structural-role names, Title Case. Name the slot, not the sample text in it:

```
Header        Body          Title
Lesson        Lesson Container
Photographer  Step Title    Next Badge
```

There are three common industry styles for inner layers: structural roles (`Header`, `Body`, `Title`), auto-layout semantics (`Row`, `Stack`, `Spacer`), and BEM-flavored (`card__title`). This convention uses structural roles. Stay in that style.

### The Container / Wrapper / Group suffix

This convention leans on `<Subject> Container` for wrappers (`Lesson Container`, `Step Title Container`), with `Group` and `Wrapper` showing up too. This suffix is a stylistic choice, not an industry standard. Some teams drop it and just use the role (`Title`, `Header`, `Item`). Either is fine. The rule that matters: be consistent within a file, and don't let the suffix carry the structural meaning by itself. `Container` alone says nothing; `Lesson Container` says what it wraps.

### Vocabulary: plain English over design jargon

Learned the hard way. Name things the way a non-designer would recognize them. `Photographer`, not `Author Name Container`. `Step Title`, not `Step Heading Container`. Avoid both extremes: over-generic names (`Body`, `Content`, `Container`) that say nothing, and over-jargony names (`Heading Container`, `Label Wrapper`) that sound like engineering. If you can't say out loud what the thing is in two or three plain words, you don't understand the structure yet. Figure that out before naming it.

## Auditing a file for bad names

The goal of an audit is to find names that were derived from content, not to rename everything. Most of a file is usually fine. Be surgical.

### What a content-derived name looks like

- The layer name equals the text inside it: a `Container` named `Morning Walk` because it wraps the text "Morning Walk."
- A number in the name reflects placeholder data, not structural position: `Lesson 5` sitting in slot 1, or three state-variants of one component named `Lesson 5`, `Lesson 1`, `Lesson 3`.
- A name carries a count, price, percentage, date, or proper noun: `40 Photos Container`, `Lakeside Park Container`.

These all share the same failure: swap the content and the name becomes a lie.

### What is NOT a bug (do not churn these)

- **TEXT layers whose name equals their characters.** Figma sets a text layer's name to its content by default. That is expected. Only rename a text layer if it plays a reused structural role and the literal text would mislead (e.g. the same text node appears across instances with different copy).
- **Section names where the content is the structural meaning.** A filter group named `Category`, a login section named `Returning Users`: the name describes what the section *is*, not placeholder data. Leave them.
- **Variant art named for what it draws.** A vector named `Photos Badge 2` living inside `Level=2` correctly describes the level-2 artwork. Not a bug.
- **Component instances.** An instance's name comes from its master. If the master is named right, the instance is right. Never rename an instance to patch a naming problem. Fix the master and it propagates.

### Use structural cues instead of content

When you do need a structural name, derive it from:

- **Auto-layout role**: is this the heading row, the body stack, a spacer, an icon slot?
- **Position among siblings**: first/last, header/footer, the title vs the subtitle.
- **Sibling pattern**: if several siblings are structurally identical, give them the *same* role name. The variant key or list position carries the difference, not the layer name. Three state-variants of one nav row should all hold a `Lesson` text and a `Lesson Container`, not three different lesson numbers.
- **The master's purpose**: the component-set name tells you what the thing is for. `Nav/Lesson Item` tells you its inner label is a lesson, regardless of which lesson is showing.

### When in doubt, skip and report

The bug this skill fixes was *caused* by an over-eager automated pass. Do not repeat that. If you cannot tell what a layer's structural role is, leave the name alone and surface it to the human with what you see. A slightly-off name the human can fix in five seconds is far better than a confident wrong guess applied across 30 layers. Skipping is a valid, expected outcome for a meaningful share of candidates.

## Renaming without breaking the file

A live prototype is fragile in specific ways. Renames are safe *if* you hold these lines.

### Hard rules

- **Rename only. Never move anything.** No change to x/y/width/height, no reparenting, no section reorg. Capture position before and after and confirm it is identical.
- **Do not touch prototype connections.** Run a count before and after: total connections, broken connections, and the start frames. The numbers must match exactly. Renaming does not affect wiring (reactions bind to node IDs, not names), so any change in the count means something else went wrong. Smart Animate is the exception: it matches layers by name and hierarchy, so rename before the prototype is wired, or check the animated pairs after (see `figma-hygiene-audit`). Stop and investigate.
- **Do not rename top-level screen frames.** Those are the information architecture and the human owns them (`1.0 Homepage`, `4.2 Activity Log Detail`). Only inner layers. **Screen-frame numbers trace to the project's IA / sitemap master: one unique number per screen. If a node is walked as multiple screens, expand it in the master first, then the frames inherit; a frame that surfaces another node cross-references it (→ 1.4.10) rather than adopting its number. The project CLAUDE.md owns the specifics.**
- **Do not rename inside component instances.** Instance-descendant node IDs are prefixed with `I` (e.g. `I123:456;789:1011`). Renaming there either fails or creates a stray override. Fix the master component once; every instance inherits it.

### The batch rhythm

1. **Screenshot** the section or component you're about to touch, so the human can see the before state. Verify first: read the real canvas before stating anything about it as fact.
2. **Plan-gate.** Propose the renames as one list: old → new, with a one-line reason each, assumptions stated. Cap a batch at ~30. If the audit surfaced far more than expected, say so and let the human triage rather than bulk-fixing. End with "Go?"
3. **On go, act.** Do not rename before the go.
4. **Execute** the approved batch in one pass.
5. **Verify**: re-read the renamed nodes (confirm new names landed and positions are unchanged) and re-count prototype connections. Report every change made and confirm the count held.

List every change when you hand back. No silent renames.

## Gotchas from real sessions

- `figma.loadAllPagesAsync()` is **not supported** in this MCP context. It throws. Use `await page.loadAsync()` on the specific page, or `figma.getNodeByIdAsync(id)` for individual nodes.
- Return values from `use_figma` surface via `return JSON.stringify(...)`. `console.log` output does **not** surface. If you didn't return it, you won't see it.
- For an audit that collects a lot of data, stash intermediate results with `figma.root.setSharedPluginData(namespace, key, value)` and read them back in a follow-up call. There is a **100 kB per-entry limit**: chunk large datasets across multiple keys.
- Prototype reactions bind to node IDs, so renaming layers and moving frames between sections does not break wiring. Renaming can still break Smart Animate, which matches layers by name. **Deletes do**: deleting a node that other nodes point to leaves orphaned reactions that read as broken links. If you find pre-existing broken connections, they're almost always from an earlier delete pass; flag them, don't silently absorb them into your baseline without noting it.
- Figma sections silently auto-shift their position when an adjacent section expands. Don't script-rearrange screen frames that have a hand-laid story flow; let the human drag those.

## Cross-references

- **figma-mcp-helper**: MCP mechanics (page-load shims, the write-rollback-on-throw gotcha, the tool surface, verifying writes landed).
- **project-design-system**: the build contract; naming is part of keeping that contract coherent.
- **Portfolio work**: a tidy layer panel becomes a portfolio-readiness signal for reviewers.
- The project's own **CLAUDE.md** always wins over this skill's defaults.
