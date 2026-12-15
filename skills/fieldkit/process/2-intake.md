# Phase 2 — Intake

Turn the input into a bounded problem: what is in and out of scope, how success is decided, the risk, and the mode, size, and design impact that govern the later phases.

- **Standards:** `standards/2-intake.md` §2.1 Capture, §2.2 Analyze, §2.3 Assess, §2.4 Size.
- **Outputs:** `spec.md`, initial claims, and mode, size, design impact, depth, build, stance, and risk in `state.md`.
- **Depth:** standard and deep; light depth uses `process/light.md` instead. Items marked *deep* run only at deep depth.

## Depth by mode

Steps 2.2 and 2.7 run in full in every mode.

| Step | Explore | Iterate | Deliver | Assure |
|---|---|---|---|---|
| 2.1 Capture | Input and links | ✓ | ✓ | ✓, plus regulatory scope and every referenced spec |
| 2.3 Procedure | Question | Goal | Defect or feature | Specification |
| 2.4 Criteria | Hypothesis and signal | First increment and judge | Acceptance criteria, non-goals | Numbered requirements, NFRs, non-goals |
| 2.5 Risk | Triggers only | Triggers only | Threat check and impact | Threat model, privacy, accessibility, performance, regulatory |
| 2.6 Clarify | Critical claims only | Critical claims for the first slice | Facts settled; decisions asked | All claims closed or deferred with agreement |
| 2.8 Spec | Brief, problem, signal | Brief, goal, judge | ✓ | ✓, with requirements table |

## Steps

### 2.1 Capture

1. Copy the input verbatim into the spec.
2. Fetch every referenced ticket, document, design, discussion, or log, and summarize each in one line. Record unreachable references as gaps.
3. Survey the affected code: entry points, recent history, tests, TODOs. Record load-bearing findings as claims with `path:line` (`SKILL.md` § Claims).
4. For user-facing work, gather the design context file, mockups, and screenshots of the current experience across key breakpoints and themes. At D2+, also gather analytics, support feedback, and prior research.

### 2.2 Classify the input

| Shape | Signals | Procedure and default mode |
|---|---|---|
| Question | "Can we", "what would it take", "compare" | Question, Explore |
| Goal | Judged by eye or feedback: "make it feel", "prototype", "demo" | Goal, Iterate |
| Defect | Something does not work as it should | Defect, Deliver |
| Feature | A capability with a clear finish line | Feature, Deliver |
| Specification | Normative requirements, PRD, RFC, compliance control | Specification, Assure |

### 2.3 Procedures

**Question.**

1. Restate it so a yes, a no, or a number answers it.
2. State the hypothesis and why.
3. Name the observation that would confirm or refute it.
4. Set a timebox.
5. Choose the cheapest approach that could produce that observation, and note what it will not prove.

**Goal.**

1. Restate the goal as the change the user wants to see.
2. Name the judge and how each increment will be shown.
3. Define the thinnest first increment that shows progress.
4. Name the end conditions: met, graduate to Deliver, or abandoned.
5. For visual goals, screenshot the current state and name the design principles at stake.

**Defect.**

1. Record expected versus actual behavior, environment, and steps.
2. Reproduce first, as a failing automated test at the layer where the defect shows. If impossible, write an exact script or procedure and say why.
3. Locate the fault (code path, recent changes, bisect). Keep the suspected cause separate from the confirmed one.
4. Classify severity. If security-relevant, apply the project's disclosure rules to every artifact from here on.
5. Halt after three distinct failed reproduction attempts.

**Feature.**

1. State the problem, who has it, and why now.
2. Find the nearest similar feature; extending its pattern is the default.
3. Identify the data, interfaces, and user-facing states involved.

**Specification.**

1. Turn each normative statement into a numbered requirement (`REQ-001`), keeping its RFC 2119 keyword.
2. Add a non-functional requirement for each ISO/IEC 25010 characteristic the spec implies but omits.
3. Mark each requirement's source and testability. Send rewrites of untestable ones to the owner.
4. Number requirements so `plan.md` can trace each to design, task, test, and evidence.

### 2.4 Criteria

- Write observable pass/fail conditions, in Given-When-Then where preconditions matter.
- List non-goals a reader might wrongly assume are in scope.
- *deep*: for user-facing work, name a success metric and the event that measures it.
- For LLM-backed behavior, define an eval set with a pass threshold.
- At D1+, include UX criteria: states, copy, keyboard and screen-reader behavior, breakpoints, themes. At D3, add a UX measure (task success, SUS, or a HEART signal).

### 2.5 Risk

1. Record which risk triggers (`SKILL.md` § Choosing the mode, rule 3) apply, in `risk:` in `state.md` and in the spec header.
2. Deliver: run an OWASP Top 10 check on new inputs, data, and trust boundaries, and note neighboring features that could break.
3. Assure: build a STRIDE threat model with a data-flow diagram, classify new data (flagging PII and PHI), record regulatory scope, and state accessibility, performance, and reliability targets as requirements.

### 2.6 Clarify

1. Record open questions in `state.md` and unchecked load-bearing beliefs as claims.
2. Run `SKILL.md` § Reducing uncertainty.
3. State readiness. Intake may end not ready; Plan may not.

### 2.7 Mode, size, and design impact

1. Set the mode and reason (`SKILL.md`).
2. Estimate size from `standards/2-intake.md` §2.4, or a timebox for Explore.
3. Set design impact from `standards/design.md`, judged by what users will experience rather than code volume.
4. Set depth and build per `SKILL.md` § Choosing depth and build, and stance per § Choosing stance, with the reasons. If depth is light, continue in `process/light.md`.
5. Split when useful: an L+ goal into an Iterate item that learns and a Deliver item that builds; a D3 change into an Iterate item that finds the direction first.
6. Decompose XL into child items of size L or smaller, each with its own spec; the parent tracks order.
7. Finish Init 1.6–1.7.

### 2.8 Spec

`spec.md` says what and why; how belongs in `plan.md`, and open questions in `state.md`. Omit sections the item does not need.

```markdown
# <title>

<mode> · size <size or timebox> · <D0–D3> · risk: <triggers or none>

## Brief
<two or three sentences: the problem, who has it, and the finish line>

## Input
<verbatim>

## References
- <source>: <one line>

## Problem
<only what the brief leaves out: expected vs actual and reproduction, or hypothesis and signal, or goal and judge>

## Experience
<D1+: the user's job, states, copy, constraints, with links to the annotated screenshots and wireframes in design/>

## Criteria
- [ ] C1 <pass/fail condition>          (Assure: REQ table)

## Non-goals
- <what a reader might wrongly assume is in scope>

## Risks
<threat summary, data classification, regulatory scope, targets>

## Claims
<deep only: readiness line, then the ledger table>
```

## Exit gate

| Mode | Gate |
|---|---|
| Explore, Iterate | Auto |
| Deliver | Notify; Confirm if a material ambiguity was assumed |
| Assure | Confirm: requirements sign-off |

## Loop-backs into Intake

A criterion proves wrong or untestable, a late risk raises the mode, or Iterate feedback changes the goal. Revise the spec, log why, and re-run forward.

## Pitfalls

- Criteria that describe the implementation ("add a column") instead of behavior.
- Letting the input's wording pick the mode when risk triggers say otherwise.
