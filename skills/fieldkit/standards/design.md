# Design Principles and Guardrails

Applies to any user-facing surface: web, mobile, CLI output, email, or API ergonomics. Tags are defined in `standards/index.md`; acronyms in `standards/glossary.md`.

## Design-first

Decide the experience before the code. Nothing user-facing is built without a stated flow, states, and content. Depth scales with design impact, from a sentence in the spec to a tested prototype.

A project's design context file (e.g., `DESIGN.md`, or the design-system docs it points to) names its principles, brand and voice, token source, component inventory, inspiration sources, and guardrails. It overrides this file.

### Design impact

| Level | Change | Design depth |
|---|---|---|
| D0 | No user-facing change | None |
| D1 | Uses an existing pattern and existing components as they are | States and copy stated in the spec beside an annotated screenshot of where the change lands; a wireframe if layout moves; built to the existing pattern |
| D2 | New pattern, new component, or a meaningful change to an existing flow | Inspiration pass, at least two options, design spec, design review before build |
| D3 | New surface, new product area, or new visual direction | Research, divergent directions, prototype at the needed fidelity, usability evidence, design sign-off |

## Guiding principles

Defaults; a project may reorder, replace, or extend them.

| # | Principle | What it asks | Grounding |
|---|---|---|---|
| 1 | Start from the user's job | Design for the task, context, and constraints of real users, not for the data model | ISO 9241-210 human-centred design; Jobs-to-be-Done |
| 2 | Clarity over cleverness | Every element is understood without explanation; plain language beats jargon | ISO 24495-1 plain language; Nielsen heuristic 2 |
| 3 | Consistency and convention | The same thing looks and behaves the same everywhere; platform conventions win unless there is a strong reason | Nielsen heuristic 4; Jakob's law; Apple HIG, Material Design |
| 4 | Visible state and feedback | The user always knows what is happening, what just happened, and what will happen next | Nielsen heuristic 1; Norman's feedback principle; Doherty threshold |
| 5 | Hierarchy directs attention | One primary action per view; visual weight follows importance; grouping follows meaning | Gestalt principles; Fitts's law |
| 6 | Recognition over recall | Show options and context; disclose complexity progressively | Nielsen heuristic 6; Hick's law; Miller's chunking |
| 7 | Prevent errors, then ease recovery | Constrain inputs, forgive formats, prefer undo over confirmation, explain failures plainly | Nielsen heuristics 5 and 9; ISO 9241-110 use-error robustness |
| 8 | User control | Cancel, back, undo, and escape are always available; the system never traps the user | Nielsen heuristic 3; Shneiderman's golden rules |
| 9 | Inclusive by default | Accessible to keyboard, screen reader, low vision, motor, and cognitive differences from the first sketch | WCAG 2.2; Microsoft Inclusive Design |
| 10 | Restraint | Every element earns its place; remove before adding | Nielsen heuristic 8; Rams's "less, but better" |
| 11 | Motion with purpose | Motion explains a change of state or spatial relationship and is never decoration alone | Material motion guidance; `prefers-reduced-motion` |
| 12 | Content is design | Words, data, empty states, and errors are designed with the layout, not poured in afterward | Content-first design; project content style guide |
| 13 | Speed is experience | Perceived performance is designed: immediate feedback, skeletons, optimistic updates | Doherty threshold; Core Web Vitals |
| 14 | Earn trust | Honest defaults, no deceptive patterns, respectful of attention, data, and consent | Deceptive-design taxonomies; GDPR consent rules |

## Evaluation tools

For critiquing a design or build, not generating one.

| Tool | Use |
|---|---|
| Nielsen's 10 usability heuristics, severity 0–4 | Heuristic evaluation of a design or built UI |
| Norman's principles: affordances, signifiers, mapping, feedback, constraints, conceptual models | Diagnosing why an interaction is misread |
| Gestalt principles: proximity, similarity, common region, continuity, closure | Layout and grouping critique |
| Fitts's, Hick's, Jakob's, and Tesler's laws; Miller's chunking; Doherty threshold; peak-end rule | Target sizing, choice count, convention, complexity placement, response time, flow endings |
| Shneiderman's Eight Golden Rules | Interaction design checklist |
| ISO 9241-110 interaction principles | Formal evaluation where Assure-level evidence is needed |
| Cognitive walkthrough | Step-by-step check of a new flow from a first-time user's view |

## Creative guardrails

Guardrails confine novelty to where it adds value. Projects may tighten them; loosening one needs a design review and recorded rationale.

| Guardrail | Rule |
|---|---|
| System first | Use existing components, tokens, and patterns before creating new ones. A new component or token needs a second real consumer or a design review |
| Tokens only | Color, type, spacing, radius, elevation, and motion come from semantic design tokens; no raw values in components |
| Bounded palette and type | A new hue, typeface, or type-scale step requires design review; at most two type families |
| Accessibility floors | WCAG 2.2 AA contrast in every theme; target size at least 24×24 CSS px (SC 2.5.8), 44×44 pt where platform guidance asks; focus always visible |
| Complete coverage | Every state (empty, loading, partial, error, success, offline, no permission), every supported breakpoint, and every theme is designed, not just the desktop happy path |
| Novelty budget | At most one novel interaction pattern per surface; everything else follows convention |
| Motion budget | Durations and easings from tokens; motion only on a state change; a reduced-motion alternative for each animation |
| Voice and tone | Copy follows the project's content style guide: sentence case, specific verbs on actions, errors that say what happened and what to do |
| No deceptive patterns | No confirmshaming, pre-checked consent, hidden costs, disguised ads, forced continuity, or obstructed cancellation |
| Brand integrity | Own brand assets used per their guidelines; never imitate another product's identity, trade dress, or distinctive illustration style |
| Honest data display | Charts follow a visualization guide, axes are not truncated to exaggerate, and a single number is not turned into a chart |
| Localization-ready | Layouts tolerate 30–40% text expansion, RTL mirroring, and long names without truncating meaning |

## Inspiration guidelines

Gather and use references without copying them.

| Guideline | Practice |
|---|---|
| Look inward first | Start from the product's own best surfaces and its design system, then platform guidelines, then public design systems (e.g., Material, HIG, Fluent, Carbon, GOV.UK, Primer, Polaris) |
| Look wide second | Competitive and adjacent products, pattern libraries, and non-digital analogs of the same task |
| Record every reference | Keep a reference board with the source link, what is being borrowed (pattern, layout principle, interaction, tone), and why it fits this problem |
| Borrow principles, not pixels | Extract the underlying pattern and re-express it in the project's own tokens, components, and voice. Never reproduce another product's distinctive visuals, copy, illustrations, or layout wholesale |
| Respect licenses | Fonts, icons, images, illustrations, and code snippets each carry a license; record it per asset and use only licenses compatible with the project (e.g., SIL OFL, Apache-2.0, MIT, CC BY) |
| Generated media | AI-generated imagery or copy follows the project's policy, is checked for likeness to protected work, and is disclosed where required |
| Diverge, then converge | For D2 and D3, produce at least two distinct directions before choosing; judge them against the principles and criteria, not taste alone (Double Diamond) |
| Timebox it | Inspiration is an input to a decision, not an open-ended activity; the chosen direction's rationale cites the references that shaped it |

## Fidelity ladder

Use the lowest fidelity that answers the open question; go higher for feel, motion, timing, or real-data behavior. Show, then say. Text alone cannot settle layout or hierarchy, so design specs carry visuals:

- **Annotated screenshots, D1+.** The current surface, cropped to the region in play, with numbered callouts that the spec text refers to. Use them to show where a change lands, what it replaces, and the neighboring pattern it follows.
- **Wireframes.** Whenever layout moves at D1, and for every new or changed surface at D2+, where F1 is the floor. One per surface, with the states that change its layout.

Both live in `design/`, in the diagram media of `standards/3-plan.md` §3.2: `<surface>.drawio.svg` when an agent draws or edits it (a screenshot is placed as an image under the callouts), `<surface>.excalidraw.svg` when a person sketches it. Keep the raw capture beside it as `<surface>.png`.

| Level | Artifact | Answers | Typical use |
|---|---|---|---|
| F0 | Written description of flow, states, and copy | What happens and what it says | D1 |
| F1 | Sketch or low-fidelity wireframe | Structure, flow, hierarchy | D2 layout questions; D3 early divergence |
| F2 | High-fidelity mockup using real tokens and components, in every theme | Visual design, density, content fit | D2 new components; D3 convergence |
| F3 | Interactive prototype | Flow, transitions, motion, timing | D3 flows; risky interactions |
| F4 | Coded prototype in the real stack | Behavior with real data, performance, platform constraints | Interactions that depend on data scale or device capability |

## Design spec checklist

Specify each new or changed surface at D2+ before build:

- **Current state:** an annotated screenshot of the surface today, or of the closest existing one for a new surface.
- **Flow:** entry points, steps, exits, and cross-links.
- **States:** empty, loading, partial, error, success, offline, and no permission.
- **Layout:** the surface's wireframe (F1 or higher), plus behavior per supported breakpoint and in each theme.
- **Content:** every string, with its tone, truncation rule, and pluralization.
- **Interaction:** focus order, keyboard shortcuts, gestures, hover and pressed states, and motion.
- **Accessibility annotations:** roles, accessible names, headings, landmarks, live announcements, and focus restoration.
- **Edge cases:** zero, one, and many items; very long text; large numbers; slow networks; concurrent edits.
- **Measurement:** analytics events and the success metric the design is expected to move.
- **Components and tokens:** which existing ones are used, and any new ones proposed.

## Design quality evidence

| Evidence | Strength it supports | Typical use |
|---|---|---|
| Design review and heuristic evaluation | Observed | D1 and D2 |
| Cognitive walkthrough of the flow | Observed | D2 and D3 |
| Usability test with representative users (about five per round finds most issues) | Verified | D3; any flow where comprehension is uncertain |
| Visual regression baseline approved against the design | Verified | Built UI at D2 and above |
| Task success, time on task, error rate, System Usability Scale, HEART metrics | Verified | D3 and post-release confirmation |
