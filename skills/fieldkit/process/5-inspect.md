# Phase 5 — Inspect

Judge the change before anyone else has to. Gates settle what is mechanical; review settles the rest, for the dimensions the change touches.

- **Standards:** `standards/5-inspect.md` §5.1 Qualify, §5.2 Review (rows for the routed dimensions).
- **Outputs:** Findings in `state.md`, fixes, claim updates, and in Assure a complete traceability table.
- **Depth:** standard and deep; light depth uses `process/light.md` instead.

## Depth by mode

| Step | Explore | Iterate | Deliver | Assure |
|---|---|---|---|---|
| 5.1 Qualify | — | Per build level | Per build level | Full check and all applicable gates |
| 5.2 Evaluate prototype | ✓ | — | — | — |
| 5.3 Route | — | Correctness and UX | ✓ | ✓ |
| 5.4 Review | — | Self-review | Self-review; independent review at M+ | Independent review of every dimension |
| 5.5 Traceability | — | — | Criteria | Full table |
| 5.6 Fix rounds | — | ✓ | ✓ | ✓ |

Iterate work headed for merge runs Inspect at Deliver depth.

## Steps

### 5.1 Qualify

1. Always: the fast check, plus format, lint, typecheck, and production build where the project has them.
2. At standard and robust build, when touched:

| Touched | Gate |
|---|---|
| Dependencies | Vulnerability, license, typosquat, and maintenance checks |
| API contract | Validation, style lint, breaking-change diff |
| Generated code | Regenerate; drift fails |
| Migrations | Lint; up/down/up on a real engine; lock and rewrite review |
| Frontend bundle | Size budget; Core Web Vitals if tracked |
| User-facing strings | i18n extraction current; no hard-coded strings |
| UI components or styles | Accessibility lint and axe; token lint; contrast in every theme; visual regression |
| Prompts or models | Eval suite against the baseline |
| Anything | Secret scan of the diff |

3. Fix new failures; record baseline failures without fixing them.
4. Fix mechanical failures directly. After two attempts on one gate, record a blocking finding.

### 5.2 Evaluate the prototype (Explore)

1. Give the verdict (confirmed, refuted, inconclusive) with evidence.
2. State what it does not prove: shortcuts, untested conditions, unexercised scale.
3. List what promotion would require: rebuilds, risks, open questions.

### 5.3 Route dimensions

Correctness, simplicity, and tests always apply. Simplicity includes anything more elaborate than the build level and criteria need. Scope follows the stance: at preserve, flag any change beyond the task; at sustain, flag refactors beyond the touched files and modules, and new or touched code that will be hard to maintain. Add:

| Diff touches | Dimensions |
|---|---|
| Handlers, RPC, GraphQL, public types | API compatibility, errors, pagination, idempotency, auth and rate limits matching neighbors |
| Auth, permissions, sessions, tenancy | Object-level authorization, tenant scoping, deny paths |
| Queries, schema, migrations | Query plans, indexes, N+1, migration safety and order |
| UI, styles, copy | Accessibility, states, responsiveness, keyboard, i18n, design QA |
| Async work or shared state | Races, cancellation, leaks, stale closures |
| Outbound calls, new dependencies | Timeouts, retries, fallbacks, supply chain |
| Hot paths, bundles, large data | Performance against budgets |
| New endpoints, jobs, failure modes | Logs, metrics, traces, alerts |
| Input reaching HTML, SQL, shells, URLs, or models | Injection and output handling, including prompt injection |
| Docs, config, public behavior | Documentation accuracy |

Record routed and unreviewed dimensions above the Findings table in `state.md`.

### 5.4 Review

1. **Self-review** the whole branch diff against the criteria, the plan, and the standards rows for each routed dimension.
2. **Design QA** when UI changed:
   - Compare the build with the spec (or existing pattern at D1) in every specified state, breakpoint, and theme.
   - At D2+, evaluate against Nielsen's heuristics: severity 3–4 blocks, 2 is should-fix.
   - Check the creative guardrails; an unaccepted exception blocks.
   - Check new copy against the content style guide.
   - At D3, re-test parts that diverged from the tested prototype.
3. **Independent review:** a reviewer gets the diff, spec, plan, and dimensions, not the implementation conversation. Dimensions may be split across parallel subagents.
4. **Account for earlier skips** listed in `state.md`.
5. **Verify each finding** by re-reading the cited code; drop and note any that do not hold.
6. **Classify:**

| Severity | Meaning | Rule |
|---|---|---|
| Blocking | Wrong behavior, security or data-loss risk, broken contract, failing gate, unmet criterion | Fix before Integrate; security is never waived |
| Should-fix | Contained problem: maintainability, missed edge case, weak test | Fix, or defer with agreement and a follow-up |
| Nit | Unenforced preference | Optional |

```markdown
## Findings
Round 1 · reviewed: correctness, simplicity, tests, API, security, data · not reviewed: performance (no hot path)

| ID | Severity | Dimension | Location | Finding | Status |
|---|---|---|---|---|---|
| F1 | Blocking | Security | <api>/pages:88 | Position update skips the ownership check | fixed in 3f2e1a0 |
| F2 | Should-fix | Tests | <api-tests>/pages | No concurrent-reorder conflict test | deferred → follow-up |
```

### 5.5 Traceability

- **Deliver:** each criterion has a passing test or recorded check; UX criteria cite screenshots or baselines.
- **Assure:** each requirement has design, task, test, and Verified evidence. An unverified MUST blocks; an unverified SHOULD needs the user's acceptance.

### 5.6 Fix rounds

1. Fix blocking, then non-deferred should-fix findings; add a test for each behavior defect.
2. Re-run affected gates and re-review changed areas.
3. Halt after two rounds with blocking findings open. Findings needing redesign go to Plan.

## Exit gate

| Mode | Gate |
|---|---|
| Explore | Auto |
| Iterate | Notify |
| Deliver, Assure | Confirm, presenting findings, deferrals, and skips |

Requires no open blocking findings and green mandatory gates, or recorded exceptions the user authorized.

## Loop-backs

| Trigger | Go to |
|---|---|
| Local defect | Fix in place |
| Redesign needed | Plan |
| Criterion wrong | Intake |
| Unaccounted risk | Intake, to raise the mode |

## Pitfalls

- Reviewing only the last task's diff.
- Acting on reviewer findings without confirming them.
- Treating green gates as proof of correctness.
- Judging UI without seeing it rendered in each state and theme.
