# Phase 3 — Plan

Decide how, prove it against the code, and fix what Implement and Inspect will be measured against. Experience design comes before the technical design that serves it. After Plan, implementation should be execution, not discovery.

- **Standards:** `standards/3-plan.md` §3.1 Research, §3.2 Design (only rows for the concerns touched), §3.3 Specify, §3.4 Validate; `standards/design.md` for 3.2.
- **Outputs:** `plan.md`, `design/` at D2+, decisions and claim updates.
- **Depth:** standard and deep; light depth uses `process/light.md` instead. Items marked *deep* run only at deep depth.

## Depth by mode

| Step | Explore | Iterate | Deliver | Assure |
|---|---|---|---|---|
| 3.1 Research | Enough to pick an approach | Pattern for the next slice | ✓ | ✓, plus a prototype of the riskiest part at L+ |
| 3.2 Experience design | Visual spike allowed | Variants per slice, chosen by the judge | D1: states and copy. D2+: steps 1–6. D3: all steps | As Deliver, with sign-off |
| 3.3 Technical design | Approach and throwaway boundary | Slice list; next slice in detail | Touched concerns, alternatives | Design doc and ADRs |
| 3.4 Tasks | Build steps | Next slice | ✓ | ✓, traced to requirements |
| 3.5 Test plan | The measurement | Checks for the slice | ✓ | ✓, traced to requirements |
| 3.6 Rollout | — | Flag if merged | Size M+ | ✓, with rollback rehearsal |
| 3.7 Validate | — | Challenge only | Steps 1–3; 5 at M+; 4 on risk; 6 at D2+ | All steps, with sign-off |

## Steps

### 3.1 Research

1. Find the code to change and the nearest similar feature. Follow its pattern unless there is a stated reason not to. For user-facing work, screenshot the current experience and list the components and tokens that apply.
2. Read the surrounding tests and fixtures.
3. Vet each new dependency: license, maintenance, security history, size, and whether the tree already covers it.
4. Record every fact the design relies on, and every unknown, as a weighted claim. Spike critical unknowns that only running can settle, rather than designing around a guess.

Independent questions may go to parallel subagents that return cited summaries.

### 3.2 Experience design

Runs at D1+. Use `standards/design.md` and the project's design context file, which overrides it.

1. **Frame.** State the user's job, the principles at stake, and the guardrails that apply. For a redesign, run a heuristic review of the current experience and record the problems targeted.
2. **Gather inspiration.** Timeboxed. Start with the product's own surfaces and design system, then platform and public design systems, then adjacent products. Record each reference in `design/references.md` with source, what is borrowed, why, and asset license. Borrow the principle, not the pixels.
3. **Diverge.** Make at least two options that differ in approach, each as a wireframe in `design/` at the lowest fidelity that separates them (F1 or higher).
4. **Converge.** Judge the options against principles, guardrails, and criteria. Record the choice and rationale under Decisions in `state.md`; the options stay in `design/`. In Iterate, the judge chooses.
5. **Specify.** Raise fidelity only as far as open questions need. At D2+, complete the spec checklist in `design/spec.md`, pointing to the chosen wireframes for layout instead of describing it in prose. At D1, put states and copy in the spec's Experience section beside an annotated screenshot of where the change lands, naming the reused pattern; add a wireframe if layout moves.
6. **Check guardrails.** Record each exception with its reason for the design review.
7. **Prove.** Test the prototype with representative users, or at least run a cognitive walkthrough. Comprehension claims stay Observed without usability evidence.

In Explore, skip the spec and note references and shortcuts. In Iterate, backfill the spec for what was kept before graduating.

### 3.3 Technical design

Cover only the concerns the change touches, checking the matching rows of `standards/3-plan.md` §3.2. At minimal build, that is usually Structure and the touched interface; Resilience, Async, and Observability are robust-build concerns unless a criterion names them. Write one line per decided concern, not a section.

| Concern | Decide |
|---|---|
| Structure | Where code lives, dependency direction, modules changed |
| Interfaces | Contract shape and format, versioning, errors, pagination, idempotency |
| Data | Schema, migration (expand, then contract), identifiers, value types, retention |
| Client state | Owner of each piece (URL, server cache, form, local) and rendering boundary |
| UX build | Component structure, state wiring, and data behind each designed state |
| Security | AuthN/AuthZ, tenant scoping, new inputs and trust boundaries, secrets |
| Resilience | Timeouts, retries, and fallbacks per dependency; behavior when slow, down, or wrong |
| Async | Queues, jobs, idempotency, ordering |
| Observability | Logs, metrics, traces, analytics events |
| AI | Prompt versioning, output schema, eval set, cost and latency budget, human checkpoints |

- **Explore:** name the approach, what it measures, and the throwaway boundary: accepted shortcuts, all listed in the report.
- **Iterate:** list thin vertical slices, each visible to the judge; detail only the next one.
- **Deliver:** *deep*: one line per rejected alternative.
- **Assure:** `plan.md` adds alternatives, security and privacy, operability, and the design column of the traceability table. Hard-to-reverse choices go under Decisions with context and consequences.

### 3.4 Tasks

Each task fits one commit and one review sitting, and leaves the build green. Contract and schema work comes before its consumers.

```markdown
### T3 Persist reorder via PATCH /pages/{id}/position
After T1, T2 · `<api>/pages`, `<store>/pages` · follows `<api>/pages:88` (title-update handler)
Test first: stale version returns 409, order unchanged · REQ-004 (Assure)
```

A task is done when its tests pass and the fast check is green; say so only when done means more.

- `Pattern` cites the code the task follows, or says there is no precedent, which flags it for closer review.
- A UI task cites its spec section and names the states, breakpoints, and themes it must match.
- In Assure, every requirement maps to a task, and every task to a requirement or a stated enabling reason.

*deep*, or when tasks run in parallel: write the file change map, one row per file:

```markdown
| File | Tasks | Change | Note |
|---|---|---|---|
| <api>/pages | T3, T5 | modify | New PATCH handler; T5 adds rate limiting |
| <store>/pages | T2 | modify | Position update in the existing transaction |
| <ui>/sidebar | T4 | modify | Drag handle and optimistic reorder |
```

Use it to size the blast radius, give each file one owner per parallel wave, and catch tasks editing the same region.

### 3.5 Test plan

1. Map each criterion or requirement to the tests that decide it: layer, case, expected result.
2. Balance layers as the project already does (Test Pyramid, or Testing Trophy for frontend).
3. Include as relevant: the Intake regression test, allow and deny cases per permission boundary, both states of each flag, migration up/down/up, accessibility checks, and at D1+ visual baselines for new or changed states.
4. Use factories, fixtures, or seeded data, never production data.
5. At robust build, state performance budgets and how they are measured.

### 3.6 Rollout

1. Deploy order across services, migrations, and clients.
2. Compatibility while old and new servers and stale clients coexist.
3. Flag name, default, ramp, and kill switch.
4. Rollback path and trigger thresholds.
5. Documentation to ship: user docs, API reference, runbook, migration notes.

### 3.7 Validate

1. **Challenge.** In a few lines of `plan.md`: the simplest approach that meets the criteria and why this one is not over-built; fit with existing patterns; what could break; a reviewer's first objection. Cut any task, layer, or dependency the criteria do not need.
2. **Claim check.** Re-read every cited `path:line` and behavior; verify or correct. Then run `SKILL.md` § Reducing uncertainty until ready, or until the rest is deferred with agreement.
3. **Blast radius.** Using the file change map plus services, tests, and docs, re-size or split if it exceeds the size.
4. **Threat diff.** Compare the design with the Intake threat check for new trust boundaries, inputs, or data flows.
5. **Plan review.** An independent reviewer (a subagent with the spec and plan, or the user) classifies findings as blocking, should-fix, or nit.
6. **Design review.** A reviewer given the spec, design artifacts, and design context file runs a heuristic evaluation and guardrail check. Severity 3–4 is blocking; each guardrail exception is accepted or rejected.

## Exit gate

| Mode | Gate |
|---|---|
| Explore, Iterate | Auto (design options go to the judge as Notify) |
| Deliver | Confirm at M+ or D3; Notify at D2; else Auto |
| Assure | Confirm: design sign-off |

Requires `plan.md` saved and readiness met. The summary lists deferred claims and where each will be caught.

## Loop-backs into Plan

A false claim changes a contract, schema, task order, or another task's files; a blocking finding needs redesign; or Iterate feedback changes the slice list. Note the change at the top of `plan.md` and resume Implement at the first affected task.

## Pitfalls

- Planning from how code usually looks instead of reading this code.
- Planning for imagined future needs: extension points, configuration, or layers no criterion asks for.
- Tasks named by layer instead of by verifiable outcome.
- Test plans that list files but not the cases that would catch a wrong implementation.
- Letting the data model dictate the experience.
- Copying a reference's look instead of its underlying pattern.
- Designing only the happy path at one breakpoint in one theme.
