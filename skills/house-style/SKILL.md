---
name: house-style
description: "Produce HTML pages and diagrams in the user's own house style: their palette, their two fonts and their role-coded diagram system. Use whenever the user wants to build, restyle or lay out portfolio-facing HTML (a process map, a how-I-work page, a case study section, a decision or flow diagram, a one-pager), or says something should \"look like my site,\" even if they never name a stylesheet, a font or the words \"house style.\" Trigger on phrases like \"make this look like my site,\" \"build a process diagram,\" \"style this as a case study section,\" \"turn my notes into one of those diagrams,\" or \"make something that looks like this.\" The content is different every time. The look is the constant, and this skill supplies the constant."
---

> **For the AI:** This skill has blanks to fill in first: the parts in `[brackets]`, starting with the palette, the two fonts and the diagram roles. The same values go in `assets/foundation.css` (the lines marked REPLACE), `assets/template.html` and the two files in `references/`. If they are still blank, don't run it yet. Offer to help the user fill in their own copy: ask for their brand kit, style guide or site CSS first, fill the blanks from it, and ask questions only for what the files don't answer. If they already have a filled-in copy, use that.

> **How to use this template:** If you have a brand kit, a style guide or your site's CSS, give it to your AI and have it fill in the blanks from that. Replace every `[bracketed]` placeholder with your own look: your site name, your palette, your two fonts, your diagram roles and your copy rules. Fill in the same values in `assets/foundation.css`, `assets/template.html` and the two files in `references/`. Then put one finished page of yours in `examples/`. The method can stay as written.

# [Your site] house style

This skill makes any content come out looking like [your site]. The input changes every time: a process map, a case study section, a one-pager, a single decision diagram. What stays constant is the look, and that look is what this skill carries: [your palette in a few words], a [structural font] + [reading font] pairing, a calm reading column, and a diagram system where color tells the reader [what your role colors separate].

The deeper point of the style is an argument: **[the one thing your style argues]**. The diagrams put [your lead role] in the accent color so it reads first, and the copy centers the same thing. Keep that intent in view. It is why the pieces look the way they do.

## Start here

1. **Load the foundation.** Put the two fonts and `assets/foundation.css` in the `<head>`. `assets/template.html` is a ready skeleton: copy it and replace the content. The fonts:
   ```html
   [your font link tag, or a note that your site already serves the fonts]
   ```
2. **Pour the content into the primitives** (below). Wrap everything in `.wrap`.
3. **Build any diagram** per `references/diagrams.md`. The role colors are the non-negotiable part.
4. **Write the copy** per `references/voice.md`.
5. **Look at `examples/[your reference page].html`**: the full system in one file. When in doubt about spacing, hierarchy or how a diagram should sit, match it.

## The palette (do not substitute)

| Token | Hex | Use |
|---|---|---|
| [Text color name] | `[hex]` | body text, section headings |
| [Second color name] | `[hex]` | links, [a diagram role] |
| [Quiet color name] | `[hex]` | captions, eyebrows, edges |
| [Accent name] | `[hex]` | THE accent, reserved for [your lead role] |
| [Ground name] | `[hex]` | page background |

The accent is the one strong color. Spend it only on [your lead role]: those boxes in a diagram, a pull quote's rule. If everything is accented, nothing is. (The full token set, including diagram fills, is in `foundation.css`.)

## The type pairing

- **[Structural font]** is structural: eyebrows, labels, the big display title, captions, and all text inside diagrams. It ties the artifact to the site.
- **[Reading font]** is editorial: body copy and section headings.

Never set body copy in the structural font or labels in the reading font. The contrast between the two is doing the work.

## Layout primitives

Build sections from these classes (all defined in `foundation.css`):

- `.wrap`: the centered reading column. Everything lives inside it.
- `.page-eyebrow` + `h1.page-title`: a small kicker over a big display title, both in the structural font. A thesis line reads better here than a plain page name.
- `section.sec` containing: `.eyebrow` (label) -> `h2.sec-h` (a heading that makes a claim) -> body `<p>` -> `.diagram` -> `.caption`.
- `.pull`: a principle in the structural font with an accent left rule, for the one line that deserves to be the headline.
- `.split`: a two-column layout for two roles side by side. It stacks on mobile.
- `ul.reuse`: the cross-link list ("see it run: [project], [project]").

Sections are separated by generous space (the largest step of the spacing scale in `foundation.css`). Let the page breathe. The calm is part of the look.

## Two recurring formats

**Standalone page:** an intro or thesis header, then a stack of `section.sec` blocks, each pairing copy with one diagram, closing with a reuse list. Mirror `examples/[your reference page].html`.

**Embedded decision block** (a process moment dropped into a case study): one eyebrow, an optional `.pull` principle, two or three body paragraphs, one diagram, one caption, wrapped so it reads as an inset. Mirror `examples/[your embedded block].html` if you keep one. The rule for case studies: embed only the single diagram that carries a decision, and link out to the full method page for the rest. One decision in context beats five diagrams of machinery.

## Diagrams

The diagrams are the signature. **Read `references/diagrams.md` before building one.** The essentials:

- Color carries role. Each role has one fixed fill and stroke, and the accent belongs to [your lead role] only: [your roles and their colors in one line].
- **Static only:** hand-authored inline SVG or the `.node-*` CSS cards. No Mermaid, no runtime JavaScript, no external assets. They render late or break on many site builders.
- **Legible at 360px:** `viewBox` + `width:100%`, vertical stacked flows, text at or above about 11px. When a diagram needs width, swap the wide SVG for a stacked one below 560px.
- Diagram text is in the structural font. Include a small legend.

## Voice

The copy is part of the artifact. **Read `references/voice.md`.** Headline: [your copy rules in one line]. Every number traces to a real file.

## Deploying to [your site builder]

[What your site builder keeps and strips, and how a page gets there.] Find out these four things first:

- Does it strip `<script>` tags and `<style>` blocks from page code? If it does, never rely on either, and keep all diagrams as static inline SVG or CSS.
- Do classes defined in the site's own CSS panel work on page content? If they do, keep the house style there as one block and use those classes in the page code.
- For a one-off block pasted into an old page, write its styles inline.
- If the site already serves your two fonts, the font link is not needed.

Why this section says to find out: the first version guessed at what the site builder strips, and it was wrong until it was tested on the real site.

## Files in this skill

- `assets/foundation.css`: the drop-in stylesheet (tokens, type, layout, node classes). The heart of the skill. Fill in your colors and fonts at the top.
- `assets/template.html`: a starter skeleton with one sample section and diagram.
- `references/diagrams.md`: the diagram system. Read before building a diagram. Fill in your roles.
- `references/voice.md`: the copy rules. Fill in yours.
- `examples/`: holds only a note. Put your reference page here, and an embedded block if you use that format.
