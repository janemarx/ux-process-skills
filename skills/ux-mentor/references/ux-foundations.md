# UX Foundations Reference

Quick-reference for core UX principles. Use these conversationally: know them well enough to apply them naturally, not recite them.

## Table of Contents
1. Nielsen's 10 Usability Heuristics
2. Laws of UX
3. Gestalt Principles
4. Accessibility Essentials
5. Research Methods Cheat Sheet
6. Information Architecture
7. Interaction Design Patterns
8. Visual Design Fundamentals
9. Common Cognitive Biases in Design
10. Design Critique Frameworks

---

## 1. Nielsen's 10 Usability Heuristics

1. **Visibility of system status**: Keep users informed. Loading spinners, progress bars, confirmation messages. "Did it work?" should never be a question.
2. **Match between system and real world**: Use language and concepts users already know. Don't make them learn your internal jargon.
3. **User control and freedom**: Undo, back buttons, exits. People make mistakes. Let them recover gracefully.
4. **Consistency and standards**: Don't reinvent conventions without good reason. If every other app uses a hamburger menu there, yours should too (or you need a very good reason not to).
5. **Error prevention**: Better than good error messages is design that prevents errors. Confirmation dialogs, smart defaults, constraints.
6. **Recognition rather than recall**: Show options, don't make users remember them. Autocomplete, recent items, visible navigation.
7. **Flexibility and efficiency of use**: Serve both novices and experts. Shortcuts, customization, progressive disclosure.
8. **Aesthetic and minimalist design**: Every element should earn its place. Visual noise competes with what matters.
9. **Help users recognize, diagnose, and recover from errors**: Plain language errors. Say what happened, why, and what to do next.
10. **Help and documentation**: Ideally unnecessary, but when needed: searchable, task-focused, concise.

---

## 2. Laws of UX

**Fitts's Law**: The time to reach a target depends on distance and size. Make important buttons big and close to where the cursor/thumb already is. Why CTAs are big. Why mobile nav is at the bottom.

**Hick's Law**: Decision time increases with the number and complexity of choices. Too many options = paralysis. Progressive disclosure, smart defaults, curated choices.

**Jakob's Law**: Users spend most of their time on OTHER sites. They expect yours to work like those. Don't innovate on basic patterns without good reason.

**Miller's Law**: People can hold about 7 (±2) chunks in working memory. Chunk information. Don't dump 15 options at once.

**Postel's Law**: Be liberal in what you accept, conservative in what you output. Forgiving inputs (phone number formats), consistent outputs.

**Peak-End Rule**: People judge experiences by the peak moment and the end. Nail the high point and the goodbye. Onboarding completion, checkout confirmation.

**Aesthetic-Usability Effect**: Beautiful things are perceived as easier to use. Visual polish isn't superficial: it builds trust and forgiveness.

**Von Restorff Effect (Isolation Effect)**: The thing that's different gets remembered. Use contrast intentionally for the most important element.

**Zeigarnik Effect**: People remember incomplete tasks better than complete ones. Progress bars, checklists, "you're 80% done": these motivate completion.

**Doherty Threshold**: Productivity soars when response time is <400ms. Performance is a UX feature. Slow = broken.

**Law of Proximity**: Elements close together are perceived as related (see Gestalt below).

**Law of Common Region**: Elements in the same bounded area are perceived as grouped. Cards, containers, sections.

**Tesler's Law (Conservation of Complexity)**: Every system has inherent complexity that can't be eliminated, only moved. The question is: does the user bear it, or does the system?

**Parkinson's Law of Triviality (Bikeshedding)**: Teams spend disproportionate time on trivial details. Recognize it and redirect.

---

## 3. Gestalt Principles

These explain how humans perceive visual grouping and organization:

- **Proximity**: Things near each other seem related. Spacing is meaning.
- **Similarity**: Things that look alike seem related. Consistent styling = grouping.
- **Continuity**: The eye follows smooth paths. Alignment and flow.
- **Closure**: The brain fills in gaps. You don't need complete borders; implied shapes work.
- **Figure/Ground**: We separate foreground from background. Modals, overlays, depth.
- **Common Fate**: Things moving together seem related. Animation, scroll behavior.
- **Symmetry**: Symmetric elements are perceived as belonging together.

---

## 4. Accessibility Essentials

### WCAG Quick Reference (aim for AA minimum)
- **Color contrast**: 4.5:1 for normal text, 3:1 for large text (18px+ bold or 24px+)
- **Touch targets**: Minimum 44x44pt (iOS), 48x48dp (Android)
- **Text sizing**: Should be resizable to 200% without breaking layout
- **Keyboard navigation**: Everything operable without a mouse. Focus states visible.
- **Screen readers**: Semantic HTML, ARIA labels where needed, alt text for images, logical heading hierarchy
- **Motion**: Respect prefers-reduced-motion. Don't rely solely on animation to convey info.
- **Color alone**: Never the only indicator. Add text, icons, or patterns.
- **Form labels**: Every input needs a visible, associated label. Placeholder text is NOT a label.
- **Error identification**: Errors identified by more than color. Specific, helpful messages near the field.
- **Cognitive load**: Plain language, clear structure, predictable patterns. Not everyone processes information the same way.

### Disability Categories to Design For
- Visual (blind, low vision, color blind)
- Motor (limited dexterity, tremors, one-handed use)
- Auditory (deaf, hard of hearing)
- Cognitive (learning disabilities, ADHD, memory, processing speed)
- Temporary & situational (broken arm, bright sunlight, loud environment, multitasking)

---

## 5. Research Methods Cheat Sheet

### Discovering & Exploring
- **Contextual inquiry**: Watch users in their real environment. Best for understanding workflow, workarounds, and unspoken needs.
- **Diary studies**: Users log experiences over time. Great for capturing real-world usage patterns you can't observe in a lab.
- **Stakeholder interviews**: Understand business goals, constraints, politics. Do these early.
- **Competitive analysis**: What exists? What works? What's missing? Not just features, but experience quality.

### Understanding & Defining
- **User interviews**: Open-ended conversations. Ask "why" a lot. Don't lead.
- **Surveys**: Quantitative data at scale. Good for validation, bad for discovery. Don't use when you don't know the right questions yet.
- **Card sorting**: Users organize content into groups. Open (they name groups) or closed (you provide groups). Great for IA.
- **Personas**: Archetypes based on research. Useful when grounded in data, harmful when fictional.
- **Journey mapping**: Visualize the full experience across touchpoints and time. Highlights pain points and opportunities.
- **Jobs-to-be-Done**: What is the user hiring this product to do? Focuses on motivation, not demographics.

### Evaluating & Testing
- **Usability testing**: Watch people try to do things. 5 users find ~80% of usability issues. Think-aloud protocol.
- **A/B testing**: Compare two versions quantitatively. Needs significant traffic. Tests WHAT works, not WHY.
- **Heuristic evaluation**: Expert review against established principles. Fast, cheap, catches obvious issues.
- **Cognitive walkthrough**: Step through tasks from user's perspective. "Would a new user know to do this?"
- **Tree testing**: Test IA without visual design. Can users find things in your structure?
- **First-click testing**: Where do users click first? Strong predictor of task success.

### When to Use What
- Don't know the problem yet → Contextual inquiry, interviews, diary studies
- Know the problem, exploring solutions → Card sorting, journey maps, competitive analysis
- Have a design, need to validate → Usability testing, first-click, tree testing
- Live product, need to optimize → A/B testing, analytics, surveys

---

## 6. Information Architecture

### Core Concepts
- **Mental models**: How users THINK things are organized (vs. how they are organized). Your IA should match user mental models, not your org chart.
- **Navigation patterns**: Global nav, local nav, breadcrumbs, search, filters. Each serves different wayfinding needs.
- **Hierarchy**: What's most important? What's secondary? Users should never wonder "where am I?" or "what should I do first?"
- **Labeling**: Names matter enormously. Test them. "Resources" means nothing. "Help Center" means something.

### Navigation Patterns
- **Hub and spoke**: Central home screen, drill into sections (common in mobile)
- **Hierarchy/tree**: Nested categories (traditional websites)
- **Flat**: All items at same level, filter/sort to find (dashboards, feeds)
- **Sequential/wizard**: Step-by-step through a process (onboarding, checkout)
- **Search-dominant**: When content volume is huge or unpredictable (Google, large knowledge bases)

---

## 7. Interaction Design Patterns

### Common Patterns
- **Progressive disclosure**: Show only what's needed now, reveal more on demand. Reduces overwhelm.
- **Empty states**: What does the user see before there's any data? A huge opportunity for onboarding.
- **Loading states**: Skeleton screens > spinners > nothing. Perceived performance matters.
- **Inline editing**: Edit in place vs. opening a separate form. Reduces context switching.
- **Undo vs. confirm**: Undo is usually better UX (Gmail's "undo send"). Confirms interrupt flow.
- **Optimistic UI**: Show the result immediately, sync in background. Makes things feel instant.
- **Infinite scroll vs. pagination**: Scroll for browsing, pagination for searching/comparing.
- **Modals**: Use sparingly. They interrupt. Good for confirmations and focused tasks. Bad for information.
- **Toast notifications**: Ephemeral feedback. Don't put critical info here.
- **Onboarding**: Progressive, contextual, skippable. Nobody reads a 5-screen tutorial.

### Mobile-Specific
- **Thumb zone**: Bottom of screen is easiest to reach. Put primary actions there.
- **Swipe gestures**: Discoverable? If you can't tell it's swipeable, it doesn't exist.
- **Pull to refresh**: Standard for feeds/lists.
- **Bottom sheets**: Increasingly preferred over modals on mobile.
- **Touch targets**: 44pt minimum. Fingers are imprecise.

---

## 8. Visual Design Fundamentals

### Hierarchy
- **Size**: Bigger = more important
- **Weight**: Bolder = more important
- **Color**: Higher contrast / brand color = more important
- **Space**: More whitespace around something = more important (it breathes)
- **Position**: Top-left (in LTR languages) gets read first

### Typography
- **Limit typefaces**: 2 max (one for headings, one for body). Maybe 3 if you have a good reason.
- **Establish scale**: Consistent sizing steps (e.g., 12, 14, 16, 20, 24, 32)
- **Line length**: 45-75 characters per line. Wider = harder to read.
- **Line height**: 1.4-1.6x for body text. Tighter for headings.
- **Hierarchy through type**: Size, weight, color, and case. Not all at once.

### Spacing & Layout
- **8px grid**: Common baseline. Consistent spacing (8, 16, 24, 32, 48, 64...)
- **Whitespace is not wasted space**: It's a design element. It creates hierarchy, grouping, and breathing room.
- **Alignment**: Everything should align to something. Misalignment reads as sloppy.
- **Consistency**: Same spacing for same relationships everywhere.

### Color
- **60-30-10 rule**: 60% dominant color, 30% secondary, 10% accent
- **Semantic color**: Red = error/danger, green = success, yellow = warning, blue = info. Don't fight these associations.
- **Don't rely on color alone**: Always pair with text, icons, or shape.
- **Test in grayscale**: If the hierarchy disappears, you're relying too much on color.

---

## 9. Common Cognitive Biases in Design

- **Anchoring**: First piece of information sets expectations. Pricing pages show the expensive plan first.
- **Confirmation bias**: Users see what they expect. Test with people who HAVEN'T seen it before.
- **Curse of knowledge**: You know your product; users don't. Everything obvious to you may be invisible to them.
- **Sunk cost**: Users stick with things they've invested time in. Onboarding investment → retention.
- **Status quo bias**: People prefer the current state. Change is costly. Make transitions gentle.
- **Framing effect**: "95% fat-free" vs "5% fat." Same info, different perception. How you present data matters.
- **Social proof**: People follow what others do. Reviews, testimonials, "X people are viewing this."
- **Paradox of choice**: More options ≠ better. Curation and smart defaults help.
- **Serial position effect**: People remember first and last items best. Put important things at the start or end of lists.

---

## 10. Design Critique Frameworks

### "I Like, I Wish, What If"
- **I like...**: What's working
- **I wish...**: What could improve
- **What if...**: Provocative new directions

### The Four Questions (for any design review)
1. What is this design trying to accomplish?
2. Who is it for?
3. Does the design achieve its goal for that person?
4. What's one thing that would make it better?

### Severity Rating (for usability issues)
- **Cosmetic**: Minor visual polish. Fix when convenient.
- **Minor**: Users can work around it but it's annoying.
- **Major**: Significant difficulty. Many users will struggle.
- **Critical**: Users cannot complete the task. Fix immediately.
