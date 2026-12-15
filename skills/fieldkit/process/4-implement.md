# Phase 4 — Implement

Write code and the tests that prove it, together, one task at a time. Done when every task is done and green.

- **Standards:** `standards/4-implement.md` §4.1 Build (only rows for the layers touched), §4.2 Test.
- **Outputs:** code and tests on the branch, checkpoints, claim updates, and in Assure the task and test columns of the traceability table.
- **Depth:** standard and deep; light depth uses `process/light.md` instead.

## Depth by mode

| Step | Explore | Iterate | Deliver | Assure |
|---|---|---|---|---|
| 4.2 Loop | Prototype | Increment | Test-first | Test-first |
| 4.3 Self-review | — | Quick | ✓ | ✓ |
| 4.4 Full test run | Measurement only | Slice checks | ✓ | ✓ |
| 4.5 Exploratory check | Observe the signal | Show the judge | User-facing changes | User-facing changes |
| 4.6 Close out | Verdict recorded | Feedback captured | ✓ | ✓, plus traceability |

## Steps

### 4.1 Load

Read `state.md`, `spec.md`, and `plan.md` from disk. Confirm the branch matches the last checkpoint, then take the first unblocked task.

### 4.2 Loop

**Test-first (Deliver, Assure).** Per task:

1. Write the task's "Test first" test and watch it fail for the expected reason. A test that passes before the change proves nothing.
2. Write the smallest code that passes, at the build level, following neighboring code and the profile.
3. Run targeted tests, then the fast check.
4. Refactor while green. At sustain, a refactor beyond the task's own code is a separate commit (`SKILL.md` § Stance).
5. Self-review (4.3).
6. Checkpoint: commit if `commits: local`, else record the diff stat. Mark the task done in `plan.md`.

**Increment (Iterate).** Per slice:

1. Build the slice end to end, thin but real.
2. Test behavior expected to survive the next increment; record what was left untested and why.
3. Show the judge, alongside the previous version or alternatives when the look changed. Log feedback verbatim in `state.md`, then choose: next slice, revise, re-plan, or graduate.

**Prototype (Explore).**

1. Build the cheapest thing that produces the signal; list every shortcut taken.
2. Instrument what the signal needs.
3. Record the observation against the hypothesis.
4. Stop when the signal is clear or the timebox ends.

**Always:**

- Stay within the stance's scope (`SKILL.md` § Stance). Log anything else under Out of scope in `state.md`.
- Record unknowns the plan missed as claims immediately; settle critical ones before building on them.
- Build UI from system components and semantic tokens. If the spec cannot be built as designed, raise it; do not improvise.
- No secrets or personal data in code, fixtures, or logs.

### 4.3 Self-review

Before each checkpoint, check the diff:

- It does what the task says and no more than the stance allows: no abstraction, option, or layer beyond what the build level and criteria need.
- Errors are handled and inputs validated at the boundary.
- It matches its neighbors' naming, structure, and idiom.
- No debug output, unused imports, TODOs, or commented-out code.
- The new tests would fail if the code were plausibly wrong.
- UI matches the spec (or existing pattern at D1) in each covered state, breakpoint, and theme, using tokens only.

### 4.4 Full test run

1. Run unit and integration suites for touched layers, then E2E for touched flows.
2. Classify each failure (code bug, test bug, environment, transient) and exclude baseline failures.
3. Fix within the budget; on exhaustion, halt.
4. For a defect, confirm the regression test failed before the fix and passes after; record it as Verified.

### 4.5 Exploratory check

For user-facing changes, run the real application through the project's command:

1. Drive the changed flows through each planned state, by keyboard alone, at a narrow viewport, and with a plausible misuse or two.
2. Watch console and server logs for new errors.
3. At D1+, compare against the spec at each specified breakpoint, theme, and state. Fix mismatches, or record them for Inspect when the design needs a decision.
4. Save screenshots, recordings, or output as evidence.

If the application cannot be run, record a skip.

### 4.6 Close out

1. Every task is done or recorded as a skip.
2. Each criterion or requirement has its test and result recorded; in Assure, complete the traceability table.
3. Explore goes to Inspect with its verdict. Iterate goes to Inspect when the judge says done or graduate, otherwise back to Plan.

## Exit gate

| Mode | Gate |
|---|---|
| Explore | Auto |
| Iterate | Notify after each increment |
| Deliver | Auto; Notify at L+ |
| Assure | Notify with traceability status |

## Loop-backs

| Trigger | Go to |
|---|---|
| False plan claim, fix inside this task | Stay; correct the plan and claims |
| False plan claim changing a contract, schema, task order, or another task's files | Plan |
| Criterion wrong or untestable | Intake |
| New risk trigger | Intake, to raise the mode |

## Pitfalls

- Writing tests after the code, so they confirm the code rather than the requirement.
- Weakening an assertion to make a test pass.
- Carrying prototype shortcuts into Deliver work.
- Building past the build level: helpers, hooks, layers, or configuration with one caller and no criterion.
