# Figma MCP Helper: the tool surface and `use_figma`

Part of the `figma-mcp-helper` skill. Read it at the step that needs it.

## The Figma MCP tool surface (as observed)

The Figma MCP exposes these tools (the exact tool-name prefix depends on how your client registers the server):

- **`get_metadata(fileKey, nodeId)`**: overview of structure for a node (XML-like layout of children with id, name, type, x/y/width/height). Great for orientation. Large results return as a file path that you query with `jq`.
- **`get_design_context(fileKey, nodeId)`**: like get_metadata but includes a rendered screenshot + reference code + asset URLs. Primary tool for design-to-code, also useful for sanity-checking node trees.
- **`get_screenshot(fileKey, nodeId, maxDimension, enableBase64Response)`**: renders a node to PNG. Set `enableBase64Response: true` to get the image inline in chat. `maxDimension` caps the longer edge. Cheap to call after every write. In cloud sandbox sessions base64 is the only option: the download URLs are sandbox-blocked (see Common failure modes in `references/failure-modes.md`).
- **`use_figma(fileKey, code, description)`**: runs JavaScript inside Figma's plugin runtime. **The workhorse for writes.** See gotchas below.
- **`get_variable_defs` / `search_design_system`**: for variables and design-system lookups.
- **`whoami`**: sanity check that you're authenticated.
- **`get_figjam`**: FigJam-only, irrelevant for Design files.

### Working with `use_figma` (the main write tool)

This is where most of the subtlety lives. The script you pass runs inside Figma's plugin runtime, so you have access to the `figma` global (Plugin API). What you `return` from the top-level script is what gets surfaced back to the agent.

**Page loading:**
- `figma.currentPage` is not reliable at the start of a call: it is often the file's first page and sometimes the page an earlier call left it on, so it may not be the page you are working on. Never assume it in a `use_figma` call.
- `await figma.getNodeByIdAsync('123:456')` works across pages (returns the node); but `findAll`, `findOne`, and recursive child enumeration on `figma.currentPage` or on a non-current page's frames will silently return empty for nodes that haven't been loaded.
- **Fix:** At the top of any `use_figma` script that does deep tree work, do `const target = await figma.getNodeByIdAsync('<page-id>'); await figma.setCurrentPageAsync(target);` before any other calls. This is the single most common reason queries return empty.
- `figma.loadAllPagesAsync()` is **not supported** in this MCP context. Don't try it. It throws.
- **Node creation lands on `figma.currentPage`, and you can't count on which page that is at the start of a `use_figma` call.** `createSection`, `createShapeWithText`, `createConnector`, `createFrame`, etc. take no parent: they append to whatever page is current. Positioning by coordinates is NOT enough: the coords will be perfect on the wrong page. Before ANY script that creates nodes, resolve the target page from the anchor node (walk `.parent` up to `type === 'PAGE'`) and `await figma.setCurrentPageAsync(targetPage)` FIRST. Applies to FigJam boards with multiple pages too. This rule exists because a flow section was built at the right coordinates on a board's first page while the flows lived on another page, and it had to be moved by hand.

**Returning values:**
- The tool wrapper *does* surface `return`-ed values from `use_figma` scripts (`return JSON.stringify({...})` works). Return values used to be swallowed; that was earlier behavior and is no longer the case. Checked 2026-12-26: the value comes back only when the script ends with a return statement. A script whose last line is a bare expression gets the message Code executed with no return value.
- However, `console.log(...)` output is *not* surfaced. Don't rely on logs.
- If something doesn't print, double-check that you `return`ed it.

**Errors and rollback:**
- **`throw new Error()` rolls back the entire transaction.** Every node created in the script is undone. This is the most important gotcha. If you want to surface a debug value, never throw; `return` it.
- Partial failures still happen: if a helper function silently errors on an iteration, you may end up with some nodes created and some not. Always verify with a fresh query after writes.

**Component instances and variants:**
- `(await figma.getNodeByIdAsync(componentId)).createInstance()`: creates a new instance of a component.
- Setting variants: `instance.setProperties({ Contact: 'Contact 2' })`: works if the master is part of a variant set.
- Switching variants on an existing instance: same `setProperties` call.
- `instance.mainComponent` may throw on some nodes; wrap in try/catch, or use `await instance.getMainComponentAsync()` as a fallback.
- `instance.swapComponent(otherComponent)` swaps which master the instance references.

**Combining components into a variant set:**
- `figma.combineAsVariants(componentsArray, parent)`: combines multiple components into a single Component Set with a variant axis. Components should be named with `Property=Value` syntax (e.g., `Contact=Contact 2`) BEFORE the call: Figma auto-extracts the variant property from the names.
- The resulting set is positioned at the location of the first component; reposition after if needed.

**Converting frames to components:**
- `figma.createComponentFromNode(node)`: converts an existing frame into a COMPONENT in place. Preserves all children and styling.

**Sections vs Frames (a real gotcha):**
- Sections in Figma are visual containers but the plugin API treats them inconsistently. A frame that *visually appears inside* a section may not be a `child` of the section in the data model; it can be a sibling of the section at the page level, just positioned within the section's bounds.
- `Section.clone()` may not clone visually-contained-but-not-truly-childed frames. The clone comes up empty even though the original looks full.
- To find what's visually inside a section: iterate `page.children` and filter by bounds intersection. Don't trust `section.children`.

**Cloning + reparenting:**
- `node.clone()` parents the duplicate under **`figma.currentPage`**, never under the original's parent, even when the original is a section child and you're already on the right page, and equally in Design files (a clone of an auto-layout item lands on the page, not back in the column). The recipe is unconditional: **clone → `parent.appendChild(clone)` (or `insertChild`) → then set x/y.** Coordinates set before reparenting are page-space and will strand the node over whatever occupies those coords. Writes report success the whole time; the only tells are `clone.parent.type === 'PAGE'` and the screenshot. This rule exists because clones in both FigJam and Design files floated over a sitemap section while every write returned clean IDs.
- `parent.appendChild(clone)` reparents (adds to the end of children = top of z-order).
- `parent.insertChild(index, clone)` reparents at a specific z position.
- After reparenting, `clone.x` and `clone.y` are relative to the new parent.

**Z-order:**
- Children are rendered in document order: earlier in the array = lower in z. Later = on top.
- To bring a node to the top, re-append it: `parent.appendChild(node)` moves it to the end.
- This matters for chrome overlays: if your status bar isn't visible after a write, check whether something got added after it that's now covering it.

**Text:**
- Always `await figma.loadFontAsync(node.fontName)` before setting `characters`. Common error is "Cannot write characters when font is not loaded."
- For mixed-font text nodes, `node.fontName === figma.mixed`. Iterate per character range with `getRangeFontName` / `setRangeFontName`.
- Order matters: set `characters` first, *then* read `text.width` and position. If you set position before characters, you're positioning a 0-width node.
- `textAutoResize: 'WIDTH_AND_HEIGHT'` (default) makes the text fit its content. Use `'HEIGHT'` with a fixed width to wrap.

**Arrows (the right way):**
- Figma's native Arrow tool produces a VECTOR with a `vectorNetwork`, not a simplified `vectorPaths`. The arrowhead lives as `strokeCap: 'ARROW_EQUILATERAL'` on the end vertex inside `vectorNetwork.vertices`.
- The simplified `vectorPaths` accessor doesn't show this. To read or write arrowheads, you have to go through `vectorNetwork`.
- To create a native arrow programmatically:
  ```javascript
  const v = figma.createVector();
  v.vectorNetwork = {
    vertices: [
      { x: 0, y: 0, strokeCap: 'NONE', strokeJoin: 'MITER', cornerRadius: 0, handleMirroring: 'NONE' },
      { x: 100, y: 0, strokeCap: 'ARROW_EQUILATERAL', strokeJoin: 'MITER', cornerRadius: 0, handleMirroring: 'NONE' },
    ],
    segments: [{ start: 0, end: 1, tangentStart: {x:0,y:0}, tangentEnd: {x:0,y:0} }],
    regions: [],
  };
  v.strokes = [{ type: 'SOLID', color: { r: 0.43, g: 0.43, b: 0.45 } }];
  v.strokeWeight = 1;
  v.fills = [];
  ```
- For curved arrows (bezier loop-backs), use non-zero `tangentStart` / `tangentEnd` on the segment: these are vectors from the vertex to the bezier control point. Equivalent to SVG cubic bezier `M x1 y1 C cx1 cy1, cx2 cy2, x2 y2` with `tangentStart = (cx1-x1, cy1-y1)` and `tangentEnd = (cx2-x2, cy2-y2)`.
- For dashed arrows, set `vec.dashPattern = [4, 3]` (or whatever pattern).

**Connectors:**
- `figma.createConnector()` is **FigJam-only.** In Design files it throws "no such property." For arrows in Design files, use vector with vectorNetwork (above).

**Cloning images:**
- Cloning a Rectangle with an image fill preserves the `imageHash`: same image, no re-upload. Resizing preserves the image (subject to `scaleMode`).

**Status bar / home indicator overlays:**
- iOS UI Kit `nav.status-bar` instances are *transparent overlays with white content*. They pick up appearance from the frame fill behind them. On a light background, the white text is invisible. To make them readable on light: add a black rectangle backdrop at (0, 0) sized 402×62 *between* the background content and the status bar instance.

### `get_metadata` returning a file instead of inline content

For large responses, `get_metadata` returns a JSON array `[{type, text}]` saved to a temp file at `/var/folders/...`. The text contains the XML-like metadata. Read the file with `jq`:

```bash
F='/var/folders/.../mcp-...-get_metadata-...txt'
jq 'type, length' "$F"
jq -r '.[0].text' "$F" | head -c 2000
```
