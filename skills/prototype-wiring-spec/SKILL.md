---
name: prototype-wiring-spec
description: "Turn a folder of Figma screens into a wired, testable prototype - by reading the live canvas as the source of truth, writing a mechanical connection spec, dry-running it on a cloned page, then applying it. Use whenever the user needs a prototype wired or re-wired for usability testing, says a prototype is \"not clickable yet,\" asks what stands between their screens and a tester's thumb, needs a flow connected in Figma, or is preparing a guerrilla or moderated test and the screens exist but nothing taps through. Also use when a reskin, rebuild, or screen change has broken existing prototype connections and they need rebuilding. Trigger on \"wire the prototype,\" \"make it clickable,\" \"connect the screens,\" \"get this testable,\" \"hook up the flow,\" \"the prototype dead-ends,\" or any mention of prototype connections, hotspots, flow starting points, overlays, After-delay timing (trap 8: ~1 s a frame), or state that must persist across screens, like a box that fills on Save (prototype variables and conditions)."
---

# Prototype wiring spec

The job: take screens that exist and make them tap through, without the designer
having to hold the whole file in their head.

The method has one non-negotiable idea. **Project docs give you intent. The canvas
gives you truth. Where they disagree, the canvas wins and you log it.** A spec
written from `.md` files alone will name frames that were renamed, elements that
were never built, and counts that changed three sessions ago. Every time this has
been run, the canvas has corrected the docs in at least three places.

## Order of operations

Do not skip step 0 or step 2, and do not reorder 4 and 5.

### 0. Clean the file first

Run **`figma-hygiene-audit`** before you spec anything, and fix what it finds.

Order matters and it is not reversible. Smart Animate matches layers by name and
hierarchy, so a rename or a regroup after wiring silently breaks animation chains.
Cleaning is cheap on an unwired page and expensive on a wired one. The hygiene
skill has a gate for the wired case, but the gate exists because someone did it in
the wrong order.

Skip this only when the page is already known clean, or when the wiring is a quick
throwaway for one demo path. Say which, out loud, so the choice is on the record.

Related: **`figma-naming`** owns the naming rules the audit checks against. If a
reskin is pending, see trap 7 below - wire after it, not before.

### 1. Read the intent

- The root `CLAUDE.md` of the user's vault, then the project's own `CLAUDE.md`.
- The canonical flow doc, usually a `User Flows*.md` or `Task Flows*.md` file in the
  project's design folder. Note which one the project file names as canonical; there
  are often two and one is stale.
- The project's latest notes or handoff, if you keep them. They win over the
  project `CLAUDE.md` where they lag.

You are looking for: what the flows are, which ones are locked, what was
deliberately left undesigned, and any ruling that already answers a question you
would otherwise ask.

### 2. Read the canvas

Use the Figma MCP. Load Figma's own `figma-use` skill first (it ships with the Figma plugin); it is mandatory before `use_figma`
and the tool description says so.

Read the live page and pull, for every frame in scope: real layer name, node id,
width, height, and existing reaction count. Then go one level deeper on the
frames you will wire and pull the actual tappable children by name and id.

Do not write anything yet. This pass is read-only.

Log every place the canvas disagrees with the docs. Put those corrections at the
**top** of the spec, not buried in it. They are the most valuable thing in the
document.

### 3. Write the spec

One table per flow. Every row is one connection and names everything needed to
execute it without a decision:

| # | On this frame | Tap this element | Action | Destination | Notes |

- Source frame: **real layer name AND node id**. Both, always.
- Element: the actual name on canvas. Never invent one. If you cannot determine
  it, write `element TBD - <what to look for>` rather than guessing.
- Action: `Navigate` / `Open overlay` / `Close overlay` / `Back`.
- Destination: real name AND node id.
- Notes: transition, state caveat, blast radius.

Nested instance children use the `I<instance>;<child>` id form. Call that out in
the how-to-use header so the user knows to double-click into the instance.

Then four sections that are not optional:

**Back edges and returns.** Every screen that needs a back or close, and where it
goes. Missing back edges are the most common dead-end.

**Unresolved tap targets.** Every element on a wired frame that a participant will
plausibly tap and that has no destination. For each: the options, and whether it
needs a ruling or is mechanically dead. **This section is what separates a
prototype that demos from one that tests.** A demo only has to survive the path
you walk; a test has to survive a stranger's thumb.

**Empty-field problem** (any form screen). Figma prototypes cannot accept typing.
List every input a participant would expect to type into, and recommend per field:
a filled twin frame, or a scripted moderator line. Twins are usually better and
often double as a destination for some other unresolved target.

**Gaps.** Numbered, each marked *user must rule* or *mechanical*. Include missing
screens - confirm dialogs for destructive actions, post-action states, terminal
states. Destructive actions with no confirm screen show up in almost every file.

### 4. Dry run on a cloned page

Never wire the live page first, even when the write is non-destructive.

Clone the page, rename the clone `WIRING DRY RUN <date>`, and build an
original-to-clone id map by **parallel structural traversal** - the clone has
identical child order, so walking both trees together maps every id. Do not try
to match by name; names repeat.

```js
const clone = src.clone()
const map = {}
function walk(a, b) {
  map[a.id] = b.id
  const ac = a.children, bc = b.children
  if (!ac || !bc || ac.length !== bc.length) return
  for (let i = 0; i < ac.length; i++) walk(ac[i], bc[i])
}
for (let i = 0; i < src.children.length; i++) walk(src.children[i], clone.children[i])
```

Then apply reactions on the clone and set the flow starting points. Hand the user a
deep link to the clone's starting frame and let them press play.

### 5. Apply live, then delete the dry run

Only after the user has walked it themselves.

## The API, working

`setReactionsAsync` is the write. Reactions are non-destructive - they add
prototype behavior and change nothing visual - so a mistake costs one script to
clear. The write replaces the node's whole reaction list, so carry over any
reaction already on the node (see `figma-mcp-helper`: copy its fields, never the object).

```js
function nav(destId, transition) {
  return {
    actions: [{ type: 'NODE', destinationId: destId, navigation: 'NAVIGATE',
                transition: transition || null, resetScrollPosition: true }],
    trigger: { type: 'ON_CLICK' }
  }
}
await node.setReactionsAsync([nav(destId)])
```

- `navigation`: `'NAVIGATE' | 'SWAP' | 'OVERLAY' | 'SCROLL_TO' | 'CHANGE_TO'`
- Back: `{ actions: [{ type: 'BACK' }], trigger: { type: 'ON_CLICK' } }`
- Transitions: `{type:'MOVE_IN', direction:'LEFT', matchLayers:false, easing:{type:'EASE_OUT'}, duration:0.25}`
- Flow starting points, one per chain, set on the page:

```js
page.flowStartingPoints = [
  { nodeId: '1:2', name: 'Flow A' },
  { nodeId: '1:3', name: 'Flow B' }
]
```

`figma.currentPage` is not reliable at the start of a call (it can be the file's first page or the page an earlier call left it on); call `setCurrentPageAsync` at the top of
every script.

## Prototype variables and conditions

Reach for these when the prototype has to *remember* something across frames: a
box that fills only on Save, a checkbox that stays ticked, a saved time shown
back later, a line that shows only while nothing is saved. Plain links cannot do
it. An overlay cannot change the screen underneath it, and a component's state
does not travel between frames in a way you can rely on (trap 10).

They run in the Figma prototype player. Pressed and passed in a real file.

**The pattern: a box that fills on Save.**

1. One collection per project, `<Project> / Prototype state`. One STRING
   variable per box, with values that are the variant names exactly
   (`Not free` / `Available`).
2. Bind the box's variant property to it:
   `cell.setProperties({ 'State': { type: 'VARIABLE_ALIAS', id: v.id } })`
3. The tap on the box only opens its sheet (Open overlay).
4. Save on the sheet sets the variable, then closes:

```js
await btn.setReactionsAsync([{ trigger: { type: 'ON_CLICK' }, actions: [
  { type: 'SET_VARIABLE', variableId: v.id,
    variableValue: { resolvedType: 'STRING', type: 'STRING', value: 'Available' } },
  { type: 'CLOSE' },
] }])
```

One reaction can carry several actions. They run in order.

**Shapes that work.**

- Copy one variable into another:
  `variableValue: { type: 'VARIABLE_ALIAS', resolvedType: 'STRING', value: { type: 'VARIABLE_ALIAS', id: other.id } }`
- If / else: `{ type: 'CONDITIONAL', conditionalBlocks: [{ condition, actions }, { actions }] }`
- A condition: `{ type: 'EXPRESSION', resolvedType: 'BOOLEAN', value: { expressionFunction: 'EQUALS', expressionArguments: [aliasArg, literalArg] } }`.
  `AND` and `NOT_EQUAL` nest inside the same shape.
- A count: `ADDITION` / `SUBTRACTION` with `resolvedType: 'FLOAT'`.
- Text that reads a variable: `text.setBoundVariable('characters', v)`.
  Show or hide a layer: `node.setBoundVariable('visible', boolVar)`.
- A conditional can pick the destination (filled box → marked sheet, empty box →
  plain sheet). That is the way round trap 2.
- Working values and saved values: keep a shared "working" pair for what the
  open sheet shows, and a saved pair per box. Load working from saved on the
  tap; write saved from working on Save.

**Limits. Each one was a failed press or a silent truncation.**

- **A CONDITIONAL keeps two blocks: if and else.** A 12-branch chain is stored
  as two, with no error. For a stepper, write a *sequence* of single-if actions,
  one per value, ordered so a value just changed is not matched again (plus:
  test the highest value first; minus: the lowest first).
- Do not put a conditional inside another. Keep them flat and use compound
  `AND` conditions.
- `scopes = []` works on STRING and FLOAT variables and throws on BOOLEAN. Leave
  BOOLEAN scopes alone.
- Variable and conditional actions have no destination, so they can live in a
  master. Navigate and Open overlay cannot: the destination is on another page.
  Those go on the instance on the screen.
- Variables are file-level. Bindings and links are page-level, so a dry run's
  wiring is redone on the live page by name.
- `findOne` / `findAll` skip hidden layers inside instances. Set
  `figma.skipInvisibleInstanceChildren = false`, or fetch the layer by id
  (`I<instance>;<child>`).
- Check the user's own rulings before making up a limit. This rule exists
  because a made-up cutoff once contradicted a time range the user had already
  ruled, and cost a round.

**A new mechanism gets one box first.** The first time a file uses a variable, a
two-action tap or a conditional, build ONE and let the user press it before
building the other forty. Reading a link back from the canvas proves it was
stored. Only the user's press proves the player runs it. Say which part is unproven, every time.

## Traps, learned the expensive way

1. **Overlays that are full-size frames with baked scrims must be Open Overlay,
   not Navigate.** Wire them as Navigate and the transition reads as a page jump.
   Leave position at the default Center for a full-size overlay; set Manual in the Figma UI only when the overlay is smaller than the frame (the plugin API cannot set overlay position, see `figma-mcp-helper`). **No added background** - the scrim is
   already in the frame.
   A sheet drawn at the bottom of a screen taller than the device is the same
   trap: it sits below the fold and the participant has to scroll to find it.
   Fix: a device-size overlay frame holding the sheet,
   with the scrim cut at the top of the panel. A tap falls through any layer
   that has no interaction to the one beneath, so a full-height scrim under the
   panel closes the sheet from anywhere.

2. **One element cannot hold two destinations.** When the same screen appears in
   two flows and its primary button should go somewhere different in each, Figma
   has no answer. Duplicate the frame per context. Catch this at spec time, not
   at wiring time - it is the single most common structural break.
   **Exception:** this is no longer absolute. A conditional on a prototype
   variable lets one element open different frames by *state* (a filled box
   opens the marked sheet, an empty one the plain sheet; see Prototype variables
   above). Context that is not state, such as which flow the participant is in,
   still needs the duplicate frame.

3. **Check the frame size before recommending a device.** A file built at
   375 × 812 letterboxes on a 390 × 844 device setting. Read it, do not assume.

4. **Multi-state screens: the wrong state must not be reachable.** A dashboard
   with five variants needs exactly one wired in, and the others left as stills
   or given their own flow.

5. **Text-only tap targets under 44px fail on a phone.** Flag every one. Either
   add a transparent hotspot rectangle or record mis-taps as a finding.

6. **Templates and retired frames must be unreachable.** List them explicitly in
   a "do not wire" section so they do not get picked up later.

7. **Hotspots on nested instance children can break when masters are swapped.**
   If a reskin is pending, wire after it, not before.

8. **Timed chains run at about 1 s a frame, never 2–3.** Every
   After-delay chain (loading, generating, restoring, any dot-cycle) is wired at
   roughly **1 s per frame, 1.5 s on the resolve frame, 0.5 s dissolve**. A chain
   at 2 s a frame plus 3 s on the last one is 11 seconds the reviewer sits through
   on every pass and it reads as broken, not as a loading state. Chains that mirror each
   other (regenerate and restore) get the same pacing, changed together. The
   wiring spec table carries the total chain time as a number, so it is checked at
   spec time and not felt at play time.

9. **A link set on an instance survives a variant change only if that layer
   exists under the same name and path in the new variant.** Put a
   Navigate on a button inside a card, let the card CHANGE_TO another variant,
   and the player looks for the same layer path there. No match, no link.
   Setting the link separately in each state does not help: the editor stores
   those and reads them back, the player ignores them. Fix: same layer name and the same nested
   component in every variant, and the link set **once**, in the starting
   variant. Check: set it once, switch variants in a script, read it back. If it
   follows in the editor it has followed in the player every time so far.

10. **The player carries a component's state between frames for instances that
    share a layer name.** This rule exists because sheet frames that each held
    an instance with the same layer name all opened showing the first one's
    state, and a filled box on one screen showed up on another screen that used
    the same box name. Fix: every generated frame's instance gets its own layer
    name (`Week card · Person B · Sun 20`).

11. **A link that has to exist in a state the instance does not start in gets
    its own frame.** Do not lean on trap 9 through a
    variable-driven change. Build two frames per state (plain sheet, marked
    sheet) and let the tap's conditional pick one. Every link then sits on a
    layer that exists from the start.

12. **Per-instance overrides do not follow a State change.** This rule exists
    because a thin outline set as a stroke override on each instance disappeared
    from cells whose state was switched by script. After changing a
    variant by script, re-apply what the untouched instances override, read
    from one of them.

## Hard rules

- Read the canvas before writing a single row of spec.
- Canvas beats docs. Always. Log the disagreement.
- Dry run before live. Every time.
- Never invent an element name.
- Rows that need a design ruling are marked and skipped, not guessed.
- A new mechanism gets one box, the user's press, then the rest.
- Stored on the canvas is not the same as running in the player. Say what is unproven.
- The user rules design. This skill executes.
