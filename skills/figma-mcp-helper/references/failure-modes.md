# Figma MCP Helper: failure modes

Part of the `figma-mcp-helper` skill. Read it at the step that needs it.

## Common failure modes and how to handle them

**Prototype reactions on instance children are per-instance OVERRIDES keyed to the MASTER's child node id.** Override paths read `I<instanceId>;<masterChildId>`, e.g. `I123:456;789:1011`. Verified across many header instances. Consequences:

| Edit to the master | Wiring outcome |
|---|---|
| Restyle the existing child **in place** (resize, reposition, recolor) | **Survives**: same node id, override path still resolves |
| Replace that child with a different node | **Destroyed on every instance**: new id, path dead |
| Swap the instance to a different master | **Destroyed** |
| "Reset all overrides" on any instance | **Destroyed**: `reactions` IS the overridden field |

Read `InstanceNode.overrides` to confirm before touching anything: `[{ id: "I…;…", overriddenFields: ["reactions"] }]`. **Before any master surgery on a wired file, dump every affected reaction (trigger, action type, destinationId resolved to a name, navigation, transition) to a dated file in the project records first.** That record is what turns a frightening swap into a scripted one. This rule exists because on a back-control swap nearly every reaction was the same `ON_CLICK → BACK`, so with the dump reapplying was one pass; without it, every reaction would have been a hand-drag with no way to tell what had been lost.

**`ON_DRAG` cannot be written through the plugin API.** Tested exhaustively on a single node: `ON_CLICK`, `ON_PRESS` and `ON_HOVER` all set fine. `MOUSE_DOWN` is rejected by the trigger enum. **`ON_DRAG` is rejected with `Reaction at index 0 was invalid` regardless of the action attached**: CLOSE, BACK and NODE/NAVIGATE all fail, as does an empty actions array. The trigger exists in the Figma UI; it is simply not settable via `setReactionsAsync` here. Drag-to-dismiss on sheets is a by-hand job. Don't iterate on reaction shapes. The shape is not the problem.

**Overlay geometry is read-only through the plugin API: Manual position and close-on-click-outside are by-hand jobs.** `overlayPositionType`, `overlayBackground` and `overlayBackgroundInteraction` are all read-only on `FrameNode`; assigning throws `TypeError: node.overlayPositionType: read-only property on FRAME node`. Because the frame stays at its default `CENTER`, passing `overlayRelativePosition` on the action is rejected too: `Actions only support overlayRelativePosition when navigation is "OVERLAY" and the destination is a frame with overlayPosition equal to "MANUAL"`. The script fails atomically, so nothing half-lands. Drop `overlayRelativePosition` and the overlay writes fine at CENTER. For a full-bleed overlay over a same-width base that is a 1px difference and not worth fixing; set Manual 0,0 in the Figma UI only when the overlay is smaller than the frame it covers. Same family as `ON_DRAG` above: the trigger and the setting exist in the Figma UI, they are simply not settable from here.

**A full-bleed overlay has no outside, so close-on-click-outside is not an escape.** A 390-wide overlay on a 390 device covers the viewport edge to edge. `CLOSE_ON_CLICK_OUTSIDE` has nothing to receive the tap, and it is read-only anyway (above), so an overlay frame that fills the screen **must carry its own close affordance** or it is a one-way door. Catch it at spec time, not at wiring time: for every OVERLAY row, name the element that closes it. This rule exists because one overlay passed (its `Never mind` button closed it) while another failed: the frame it opened had no close control.

**Never pass `node.reactions` straight back into `setReactionsAsync`.** Figma returns BOTH `action` (singular, legacy) and `actions` on every read. Resubmitting that object throws ``Please update the `actions` field instead of the `action` field in order to prevent data loss.`` Worse, if you `concat` a read-back reaction with a new one, the error surfaces as the unhelpful `Reaction at index 0 was invalid` and sends you debugging the wrong reaction entirely. Build reaction objects by hand, `actions` only:

```js
await node.setReactionsAsync([{ trigger: { type: 'ON_CLICK' }, actions: [{ type: 'BACK' }] }]);
// NODE nav shape, mirroring what Figma itself writes:
// { type: 'NODE', destinationId, navigation: 'NAVIGATE'|'SWAP'|'OVERLAY',
//   transition: null, resetVideoPosition: false, resetScrollPosition: true }
```

To preserve an existing reaction while adding another, copy its fields explicitly; never the object.

**State toggles wired with NAVIGATE break the back button: wire toggles with SWAP.** Studio rule: *toggles never mess up the back button.* A toggle between sibling frames (segmented format switch, alternate views of the same screen, day switchers on editing sheets) wired as NAVIGATE stacks one history entry per flip, so a participant who toggles three times has to hit Back four times to escape. Wire every toggle segment with `navigation: 'SWAP'`: it replaces the current frame in prototype history, so flipping is free and one Back exits to wherever the user came from, with came-from behavior preserved for every inbound source. Same family: **CLOSE on a navigated-to frame is a silent no-op** (CLOSE only closes overlays). A sheet-style screen reached by NAVIGATE needs a BACK action on its scrim, not CLOSE. This rule exists because a view toggle wired with NAVIGATE was caught breaking the back button, and the fix was applied prototype-wide.

**Sandbox blocks Figma download URLs (cloud sandboxes).** In cloud sandbox sessions the download/asset URLs Figma MCP tools return (`get_screenshot` without base64, `get_design_context` asset URLs, `download_assets`) point outside the sandbox's network allowlist: every fetch fails. This is the environment, not a Figma error; don't retry, don't diagnose. Default in cloud: call `get_screenshot` with `enableBase64Response: true` for anything you need to see, and skip `download_assets` entirely. If the user needs exported asset files on disk, that's a Claude Code / on-computer task.

**Write silently no-ops.** You told the MCP to create a frame; the MCP responded with something resembling success; nothing appears on canvas. Cause is usually a malformed parent reference or a permission issue. Read back the parent frame, confirm the child is missing, and retry with the parent node-id re-fetched from a fresh read.

**Wrong component variant lands.** You asked for `Button / Primary / Large` and got `Button / Primary / Medium`. Usually a variant property name mismatch. Re-probe the component set to see the exact variant property names and values, then retry.

**Primitive shows up when a real component was expected.** You tried to use a component but the MCP fell back to a primitive rectangle. This typically means the component reference didn't resolve. Delete the primitive, re-fetch the component's node-id from a fresh read, and retry with an explicit instance-from-component call. (Only a failure mode in stages 4 and 5, when components are the expected output. In stages 1–3, primitives are correct.)

**Auto-layout is off or wrong direction.** Auto-layout parameters on the MCP are fussy. If a frame you built has children stacked wrong, the fix is usually re-applying auto-layout to the parent with explicit direction, spacing, and padding values rather than trying to nudge children individually.

**Absolute x/y ignored inside a cloned template: children center-stack.** You cloned a reusable frame (e.g. a phone shell) and appended rects/text with absolute x/y, but they pile up centered in the middle instead of landing at their coordinates. Cause: a sub-frame of the template (often a "Content area") is an AUTO-LAYOUT frame, which ignores x/y and stacks/centers its children. Fix: set that sub-frame's `layoutMode = 'NONE'` (and reset its fill if the layout added one) before positioning. Rule: when you clone a template and absolute-position into one of its sub-frames, check `layoutMode` on that sub-frame first.

**Orphaned annotations after moving frames.** When you reposition a frame, move or re-anchor its annotations / stub notes with it (by adjacency or a connector) so it stays clear which frame they belong to.

**Sections grow over their neighbors silently: extend along the row, not down.** Pages that organize one section per screen in fixed-height rows make downward growth a collision: resizing a section taller runs it over every section below, no error, no warning. The overlap is only visible on canvas. Before resizing ANY section: (1) read every sibling section's x/y/w/h and find the clear axis; (2) extend along the page's row axis (usually rightward) and keep the row height; (3) state sets and variants spread left to right in groups (for example: Empty → Seeded → Filled), never stacked as rows inside the section. This is the section-level version of "probe current geometry before placing anything." This rule exists because a set of state screens once shipped as stacked rows that grew a section over the sections below it; every write reported success and screenshots of the section alone looked perfect. The overlap was only caught on canvas.

**Wrapping text collapses to a one-letter-wide column.** Setting a wrapping TEXT node's width to `FILL` inside an auto-layout frame gets silently ignored: Figma falls back to hug, the text stacks one letter per line, and the tall thread blows up the whole frame's layout. Fix: give wrapping text an explicit FIXED width (`resize(w, h)`) plus `textAutoResize='HEIGHT'`, never `FILL` alone. Set characters first, then the width.

**Changes bleed onto another page.** You were supposed to be on page A and something landed on page B. Almost always a stale page reference. Before the next write, re-read the file structure and pass the correct page node-id explicitly. For *created* nodes the cause is subtler: every `use_figma` call starts on whatever page is current (the file's first page at the start of a session, otherwise the page an earlier call switched to), so creation scripts without a `setCurrentPageAsync` shim create there. Look for the stray node on both pages. See Page loading in `references/use-figma.md`.

**Can't find the component the user named.** Search the component set by name (often components are nested inside a component set with a different name). If still missing, stop. Do not substitute a primitive. Ask the user whether the component lives in a different library file that needs to be read too.

**Throwing an Error at the end of `use_figma` rolls back the entire transaction.** This is the single most subtle gotcha. The `use_figma` tool runs your JS in Figma's plugin runtime, and older versions of the tool wrapper swallowed successful return values (`return ...`, last-expression-as-result, `JSON.stringify(...)`, `figma.notify(...)`): you saw "Code executed with no return value." You still see that message when a script has no return statement. A bare last expression and a notify call surface nothing. When that happens it is tempting to `throw new Error(JSON.stringify(...))` at the end so the result surfaces as an error message. **Don't.** When the script throws, Figma treats the whole plugin run as failed and undoes every node you created. You will see a fresh frame in the metadata afterwards with zero children, even though the throw message reported `child count: 29` or whatever.

The right pattern: do all your writes in one `use_figma` call without throwing. Then use a separate `use_figma` call (or `get_metadata`) to query state, and `return` the answer from it (see Returning values in `references/use-figma.md`). Never throw to surface a result.

If you need a debug value from a write call, return it at the end of the script. Only if the return does not come back, write it into a side-effect node (rename a section to include the IDs, set `setSharedPluginData`, or create a temporary text label with the values) and read that back in a follow-up call. Do not throw inside the write.

**If a return value doesn't come back.** `return` normally surfaces (see Returning values in `references/use-figma.md`). First check that the script ends with a return statement; a bare last expression returns nothing. If it does and the value still doesn't come back, the reliable fallback channels for getting information back from `use_figma` are: (a) writing values into Figma nodes (names, plugin data, temporary labels) and reading them with a follow-up call, or (b) throwing, but only in a query-only call that does no writes you care about persisting.
