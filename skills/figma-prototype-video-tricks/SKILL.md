---
name: figma-prototype-video-tricks
description: "Practical playbook for the two Figma prototype tricks that come up when building walkthrough/intro videos: the typewriter \"typing it out\" text effect and the iOS-style screenshot moment (white flash + thumbnail slide-in) with on-screen callouts like \"you're taking a screenshot.\" Use this skill whenever the user is building a demo/intro/explainer video off a Figma prototype, asks how to animate text appearing or being typed in Figma, asks how to fake a screenshot or camera flash in a prototype, asks about adding callouts/captions/coach-marks to a recorded prototype, or is planning the shot list for any \"user takes a screenshot → feature screen appears\" walkthrough. Triggers on casual phrasings like \"how do you do that typing animation,\" \"make text appear word by word,\" \"do the screenshot flash,\" \"the little note on top.\" Prefer this skill over freelancing: the recommendations here are calibrated to a prototype-plus-recorded-video deliverable."
---

# Figma Prototype Video Tricks

A small playbook for the two patterns that come up over and over when the designer is recording a walkthrough video off a Figma prototype: typing text into a field on-screen, and recreating the iOS screenshot moment with an explainer callout.

This skill is opinionated and short on purpose. It assumes the deliverable is a **video** built from a Figma prototype, not the interactive prototype itself. Where that assumption matters, it's called out.

## The big upstream decision: where does each piece of the video live?

Before touching Figma, decide what each element of the final video is going to be. There are three places things can live:

1. **Baked into the Figma frames**: appears automatically when the prototype is recorded in presentation mode.
2. **Drawn on top in the video editor** (CapCut, Premiere, Keynote, etc.): added after recording.
3. **Recorded live** by the designer doing the thing (typing into a real input, scrolling, tapping).

The rule of thumb: **anything that's narration *about* the demo belongs in the video editor.** Anything that's part of the interface or interaction belongs in Figma. Anything that has to feel "real" (text being typed) is easiest to record live if the prototype has an actual interactive input.

Fighting Figma frame-chains to do narration captions is wasted effort. Captions get retimed, restyled, and typo-fixed constantly during edit. That's the video editor's job.

## Trick 1: Typing text out in Figma

Figma has no native typewriter effect. The workarounds, in order of how much pain they cost:

### Option A: Record it live (best if the prototype has a real input)

If the screen the designer is recording contains an actual interactive text field (an HTML prototype or the built app has these; a Figma prototype does not, because Figma prototypes cannot accept typing), just type into it during the screen capture. This is the cleanest result by far: real cursor blink, real character timing, no maintenance.

Use this whenever the typing happens into a field that the app's user would type into in the real app.

### Option B: Do the typing in the video editor

Record the prototype as-is (with the input empty or pre-filled), then in the editor add a text layer that reveals character-by-character (CapCut "typewriter" preset, Premiere/AE typewriter effect, Keynote "Typewriter" build-in). Easy to retime, easy to fix typos.

Use this when the typing is part of the narration, not part of the interaction (e.g., showing what *the app's user could* search for).

### Option C: The Figma frame-chain hack (only when A and B don't fit)

The brute-force in-prototype approach. Use this only when the typing absolutely must happen inside the prototype playback (e.g., the prototype is also a deliverable, not just a video source).

1. Duplicate the screen once per "step" of the text. Per-word is much less tedious than per-letter and reads fine on video at normal playback speed.
   - Frame 1: empty field
   - Frame 2: `Crispy`
   - Frame 3: `Crispy chicken`
   - Frame 4: `Crispy chicken thi…`
   - …etc.
2. **Keep the text layer named identically across every frame** (only matters if you use Smart Animate). Without this, Smart Animate can't track it and the trick breaks.
3. Wire each frame to the next with an **After Delay** trigger, ~60–120ms, transition set to **Instant**. Smart Animate isn't needed for plain text appearing; Instant is cheaper to render and looks the same on video.
4. For the blinking cursor: add a thin vertical rectangle to the right of the text. Smart-animate its opacity 100→0→100 on a fast loop, or just leave it static; at video speed nobody notices.

**Plugin shortcut:** the Figma Community has plugins that auto-generate the frame chain. Search "typewriter" or "Typing" in the plugin browser. Worth trying before doing it by hand if the string is long.

### When to pick which

- The screen has a real input + you want it to feel real → **A (live)**
- The "typing" is narration, not interaction → **B (video editor)**
- The prototype itself is a deliverable people will click through → **C (frame chain)**

For a typical intro video, A or B will cover ~everything. Reach for C only if the prototype gets reused as a standalone artifact.

## Trick 2: The iOS screenshot moment

When the walkthrough hits the "user takes a screenshot" beat (a whole onboarding flow can hinge on this), there are two pieces: making the screenshot itself feel real, and adding the explainer callout that says "you're taking a screenshot."

### Making the screenshot feel real

iOS's actual screenshot tell is two things happening at once:

1. **A white flash**: full-screen white overlay that snaps in and fades out fast.
2. **A thumbnail that slides into the bottom-left corner** and lingers for a few seconds before sliding off.

To recreate in Figma:

- **Flash:** white rectangle covering the full screen, on the destination frame. Use Smart Animate from a frame where its opacity is 0 to a frame where it's ~100, with a transition of around 40–80ms. Then chain to another frame where it's back to 0. Quick in, quick out.
- **Thumbnail:** a small rounded-rectangle preview of the just-captured screen, positioned just off the bottom-left corner of the destination frame. Smart Animate it sliding in (off-screen → resting position) over ~250ms, hold for 2–3 seconds, then slide out. To make it look like a real preview, fill it with a scaled-down copy of the screen that was just captured.
- **Optional:** the iOS shutter sound. Drop it in during video edit, not Figma.

This whole sequence is short enough that frame-chaining it once and reusing the master component everywhere a screenshot happens is worth it.

### The "you're taking a screenshot" callout

Two valid approaches; pick based on the deliverable:

**Option 1: Bake the callout into the Figma frame**

Add the callout as an overlay layer (text label + arrow + soft drop shadow) on the destination frame. It shows up automatically in the recorded prototype playback.

Use this when:
- The prototype itself is going to be shared as an interactive artifact, not just a video source.
- The callout needs to point at a specific UI element and stay anchored to it.
- The timing needs to be deterministic (always appears at exactly this moment).

**Option 2: Add the callout as a caption in the video editor**

Record the clean prototype flow, drop the caption in during edit.

Use this when:
- The deliverable is a video (this is the usual case).
- The caption is narration, not annotation ("this is what just happened" vs. "tap this thing").
- The phrasing or timing might still change. Captions in the editor are trivially fixable; captions baked into Figma require re-recording.

**Default for intro/explainer videos: Option 2.** The reason is workflow friction. Every time the caption text or timing changes, Option 1 means going back to Figma, editing the frame, re-exporting/re-recording, and re-cutting. Option 2 is a 30-second edit in CapCut.

The exception: if the callout is doing something the video editor can't easily do (like pointing precisely at a moving UI element with an arrow that needs to track motion), bake it into Figma so it moves with the element.

## Shot list scaffold for the screenshot → feature screen flow

For a screenshot-to-feature walkthrough (and structurally similar ones), here's a starting shot list. Adjust per project.

1. **Setup shot**: the source screen (recipe webpage, Instagram post, screenshot of a text from a friend, etc.). Hold for 1–2s so viewers register what we're looking at.
2. **The screenshot moment**: flash + thumbnail slide-in. Caption appears here: "you're taking a screenshot."
3. **Beat / dwell**: hold on the thumbnail for ~2s. This is where the callout reads. Don't rush it.
4. **The feature trigger**: whatever the actual interaction is that surfaces the feature (tap thumbnail, swipe up on screenshot, notification, etc.).
5. **The feature screen**: the payoff. Hold without captions for a moment so it lands, then layer in narration explaining what the viewer is looking at.

The mistake to avoid is racing through steps 2–4. The whole point of an intro video is showing people what to *do*; if the screenshot moment is over in half a second, the viewer doesn't internalize the trigger. Slow it down. Video editor handles the slowdown. Figma frame timings shouldn't be slow, because that compounds when you record at presentation speed.

## Recording the prototype itself

A few practicalities that bite on the first take:

- **Record at the largest viewport you can.** Recording a phone-frame prototype small and scaling up later looks bad. Set the prototype device frame to the largest size that still fits your screen, record full-screen, then scale down in edit if needed.
- **Hide the Figma chrome.** In presentation mode use "Fit to screen" and the keyboard shortcut to hide the player UI (cursor over the canvas → press the `\` key, or use the Present settings panel to set "Show Figma UI" off).
- **Disable the cursor unless you need it.** For an explainer voice-over video, a wandering cursor is distracting. If the prototype needs a cursor to show a tap, replace it visually with a stylized tap circle (small rounded shape that pulses on Smart Animate).
- **Watch it back after edit.** Once captions are in and timing is set, watch the whole thing back once before exporting. The screenshot beat is the one that almost always needs to be longer than feels natural.

## What this skill is not

This skill does not cover:

- Smart Animate deep dives or easing curve tuning: out of scope, fall back to general Figma docs.
- Interactive prototype patterns where the viewer is meant to click through (variants, conditional logic, hover states). That's prototype design, not video production.
- Video editing technique itself (captions, color, sound). Skill is the Figma side of the pipeline.

If a Figma-prototype-video question doesn't fit cleanly into "typing animation" or "screenshot moment with callout," answer it from first principles and consider whether the pattern recurs enough to extend this skill.
