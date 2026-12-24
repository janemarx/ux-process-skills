---
name: deliverable-consistency-audit
description: "Audit a deliverable across surfaces and reconcile it so every part tells the same story. Use when the user has updated one place and needs the rest to match, or wants two artifacts checked against each other: \"make the prose match the table,\" \"does the brief match my site,\" \"the Notion writeup and the results file disagree,\" \"I changed the table, fix the surrounding words,\" \"make these two say the same thing.\" Catches stale numbers, contradicted claims, and scope mismatches between a brief and a portfolio site."
---

# Deliverable consistency audit

Recurring job: the user edits one surface (a table, a brief, a portfolio page) and the surrounding prose or a paired document still tells the old story. This skill audits and reconciles them.

## Method

1. **Name the source of truth.** Which surface is now correct? If it's not obvious, ask. Everything else conforms to it.
   - For Obsidian ↔ Notion mirrors (personas, journey maps, synthesis artifacts), the Obsidian note is the source and the Notion page is the copy. This skill handles the broader case (brief vs. site, prose vs. table, results file vs. writeup).
2. **Enumerate the claims.** Pull every checkable assertion from each surface: counts ("40 surveyed"), names/dates, status labels, scope statements ("helps teams plan trips"), numbers, rubric bars.
3. **Diff.** List each mismatch explicitly (old value → correct value) and note which surface is wrong.
4. **Propose edits.** Give exact find/replace text for each fix. For scope/framing mismatches, lay out the options (broaden A vs. tighten B) and recommend one; the user chooses.
5. **One plan-gate, then apply**, one surface at a time. Don't touch the source of truth.

## What to check for specifically

- **Number drift:** totals in prose that no longer match the table (counts, n=, channels, scores).
- **Status-key / label mismatches:** legend text that doesn't match the rows.
- **Scope mismatch:** a brief and a portfolio site describing different products (for example, the brief says the product "helps teams plan trips" and the site describes something else). Flag it loudly; this is the one a reviewer notices.
- **Throwaway criteria:** flag success-criteria lines that don't set a real bar; offer concrete rewrites.

## Hard rules

- Never edit the source of truth to match a stale copy. Fix the copy.
- Verify first: read every surface before stating a mismatch as fact.
- One plan-gate: show the diff as a short plain-language plan, assumptions stated, real decisions named, then "Go?". On go, apply it one surface at a time. Ask again only before something destructive (overwrite, sync, publish) or when the answer isn't in the project records. Reworded copy and scope are the user's decision; a stale number with a clear source is a record correction, the AI's call, stated in the report.
- Don't invent reconciling facts; if two surfaces conflict and neither is clearly right, ask which is true.
