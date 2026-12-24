# Diagram system

> Template: fill in the roles table and the `[bracketed]` parts with your own roles and colors.

The diagrams are the signature of this style. They turn a process into a picture where the reader can see, at a glance, [what your role colors separate]. That legibility is the whole point, so the rules below protect it. Read this before building any diagram.

## The one idea: color carries role, and one role leads

Every box in a diagram is one of a few roles, and each role has a fixed color. The accent is reserved for [your lead role] so the eye always lands there first. Never spend the accent on anything else.

| Role | Meaning | Fill | Stroke | When |
|------|---------|------|--------|------|
| **[Lead role]** | [what it stands for] | `[hex]` | `[accent hex]` | [where it shows up] |
| **[Role 2]** | [what it stands for] | `[hex]` | `[hex]` | [where it shows up] |
| **[Role 3]** | [what it stands for] | `[hex]` | `[hex]` | [where it shows up] |
| **[Quiet role]** | [the background of the picture] | `[hex]` | `[hex]` | [where it shows up] |
| **[Checkpoint]** | [a review point, if your diagrams have them] | `[ground hex]` | `[hex]` 2px + [your checkpoint treatment] | [where it shows up] |
| **[Outcome]** | [the result, if your diagrams show one] | `[ground hex]` | `[hex]` 2px + [your outcome treatment] | [where it shows up] |
| **[Thesis]** | [a stated principle] | no box | text color, structural font, larger | [where it shows up] |

Use as many rows as your diagrams need and delete the rest. Keep the set small. A reader can hold only a few roles.

Edges and arrows: 1.5px `[edge hex]` with matching arrowheads. Edge labels in the structural font, about 12 to 14px, `[hex]`, on a chip in the ground color so they sit cleanly over lines.

[If checkpoints and outcomes get a treatment beyond color (a heavier border, a shadow, a different corner), describe it here once, with the CSS and the SVG way to draw it, and say what it should make them feel like.]

## Two ways to build one. Pick by shape.

**HTML/CSS cards:** for stage maps and anything with a lot of words, such as a pipeline of stages, each split into two roles side by side. Text stays selectable and reflows on mobile for free. Use the `.node-*`, `.checkpoint`, `.outcome` and `.split` classes in `foundation.css`.

**Hand-authored inline SVG:** for tight flow and decision diagrams: a sequence, a branch, a loop, a fork. You want precise arrows and geometry. Author the SVG by hand using the role hexes above.

When unsure: if it is mostly boxes of prose, use cards. If it is mostly arrows and forks, use SVG.

## Hard rules (these are what keep it from looking generic)

1. **Static only. No Mermaid, no runtime JS, no external assets.** Mermaid needs a script and a network call, and it renders late or not at all on many site builders. Hand-authored inline SVG (or CSS cards) renders instantly and identically every time. If you have a Mermaid source, treat it as a spec to redraw, not as something to embed.

2. **Responsive and legible at 360px.** Every SVG uses `viewBox="..." width="100%" height="auto"`. Prefer vertical, stacked flows over wide horizontal ones: a phone is a tall thin column. Keep effective text at or above about 11px on a 360px screen. If a label is forced smaller, shorten the wording or split it onto two lines. Don't shrink it. For a diagram that needs width (side-by-side lanes), author a wide SVG and a stacked narrow SVG and swap them with a `@media (max-width:560px)` rule.

3. **The structural font for diagram text.** Labels, role tags, edge labels, the thesis line: all in the structural font. Longer descriptive sentences inside a card may use the reading font. This is what makes a diagram read as part of the site and not a stock flowchart.

4. **A diagram should carry a decision.** Especially inside a case study, embed the one diagram that shows a decision (a fork that was taken one way on purpose). Decoration diagrams dilute. Decision diagrams persuade.

## Minimal SVG node snippets

Lead-role node:
```svg
<g>
  <rect x="60" y="60" width="240" height="64" rx="6" fill="[lead fill hex]" stroke="[accent hex]" stroke-width="1.5"/>
  <text x="180" y="86" text-anchor="middle" font-family="[structural font],monospace" font-size="12" fill="[accent hex]">[ROLE TAG]</text>
  <text x="180" y="108" text-anchor="middle" font-family="[structural font],monospace" font-size="16" fill="[text hex]">[The decision]</text>
</g>
```

Checkpoint:
```svg
<g>
  <rect x="60" y="156" width="232" height="56" fill="[ground hex]" stroke="[checkpoint hex]" stroke-width="2"/>
  <text x="176" y="182" text-anchor="middle" font-family="[structural font],monospace" font-size="11" fill="[checkpoint hex]">[CHECKPOINT TAG]</text>
  <text x="176" y="200" text-anchor="middle" font-family="[reading font],sans-serif" font-size="12" fill="[text hex]">[what gets checked here]</text>
</g>
```

Always include a small legend (structural font, about 11 to 12px) mapping the role swatches the diagram uses, so a first-time viewer can decode it without a caption.
