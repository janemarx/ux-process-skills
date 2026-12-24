# Figma MCP Helper: patterns

Part of the `figma-mcp-helper` skill. Read it at the step that needs it.

## Patterns that paid off

**Probe → propose → execute → verify**: the working rhythm in the skill's "core principles" section worked well. The one tweak: for small, low-risk fixes (renames, color swaps), it's fine to compress the propose step to one sentence rather than a multi-line plan.

**Component variant sets for repeated content**: when you find the same instance appearing in multiple places showing the same content (e.g., 4 share-sheet avatars all rendering as the same person), look for an existing variant set first (`mainComponent.parent` if it's a `COMPONENT_SET`). If the existing variants don't cover the use case, build a new variant set from the source pieces using `figma.combineAsVariants`.

**Page-load shims at the top of write scripts**: always include `const target = await figma.getNodeByIdAsync('<page-id>'); await figma.setCurrentPageAsync(target);` at the top of any `use_figma` script. Costs nothing, prevents the most common silent failure.

**Verify with screenshots, not metadata**: for layout, color, and z-order issues, `get_screenshot` after each write is faster than parsing metadata. Use `enableBase64Response: true` for inline visual feedback in chat.
