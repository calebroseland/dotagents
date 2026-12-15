---
name: fieldkit
description: Iterative software-engineering process for full-stack work, from a quick spike to formally specified, evidence-backed delivery. Runs six phases (Init, Intake, Plan, Implement, Inspect, Integrate), infers planning depth and code sophistication from the problem with a less-is-more default, keeps state on disk, and resumes from any phase. Use to build, fix, prototype, spike, or ship a change end to end, or to run one phase alone, such as planning or reviewing a branch.
---

# Fieldkit

The same six phases run for every work item. Knobs tune them, each inferred unless set: **mode** (kind of work), **size** (breadth), **design** (user-facing impact), **depth** (planning and paperwork), **build** (code sophistication), and **stance** (how the design is built to last). Depth and build start at the lightest level that fits and rise only for a stated reason.

## Files

Paths are relative to this skill's directory.

| File | Role |
|---|---|
| `CLI.md` | Every invocation form, parameter, and value |
| `process/light.md` | All six phases in one file at light depth; replaces the phase files there |
| `process/<n>-<phase>.md` | Procedure for one phase at standard and deep depth. Read it on entering the phase |
| `standards/<n>-<phase>.md` | Standards for one phase. Read only the sections the phase file points to |
| `standards/design.md` | Design impact levels, principles, guardrails, inspiration guidelines, fidelity ladder, spec checklist |
| `standards/pr-template.md` | Default PR description when the repo has none |
| `standards/sources.md`, `standards/glossary.md` | Standards bodies and acronyms, on demand |
| `profiles/*.md` | Stack-specific application of the standards; use the one matching the project |
| `../onepager/` | Companion skill: a printable one-page PDF of a spec or plan for readers outside the team |

Precedence: the user's instructions, then the project's agent context file (`AGENTS.md`, `CLAUDE.md`) and, for design, its design context file (e.g., `DESIGN.md`), then this file, then phase files, then profiles and standards.

## Principles

1. **Less is more.** The smallest plan and the simplest code that meet the criteria win. Every artifact section, abstraction, layer, dependency, and tool earns its place against this problem, not against a checklist.
2. **Every phase runs.** Mode, depth, and build set how deep a phase goes, never whether it runs.
3. **Disk is the source of truth.** Each phase starts by reading the work directory, so any session can resume without the conversation.
4. **Claims carry evidence.** Load-bearing claims are recorded with their evidence, and the weakest critical claim decides readiness.
5. **Loops are bounded.** Invalidated work returns to the phase that owns the decision; exhausted budgets halt the run.
6. **Prototype code is not shipping code.** It reaches the main line only by re-entering at a delivery mode.
7. **Humans own outward and irreversible actions.** Push, PR, merge, deploy, ticket edits, messages, and destructive data operations each need an explicit yes.
8. **Nothing is skipped silently.** See § Skips.
9. **Design before build.** Anything a user sees has a stated flow, states, and content before code.

## Modes

Mode is the kind of work. Depth and build, below, are how much of it; stance is how far ahead its design looks.

| | Explore | Iterate | Deliver | Assure |
|---|---|---|---|---|
| Use for | A question or spike: "can X work", "what would Y take" | A loose goal refined by feedback: prototype, demo, UX tuning | A defined outcome: ticket, bug, or feature | Regulated or formally specified work, security fixes, public contracts, money, PII, irreversible data changes |
| Input | One or two sentences | A goal and a judge for each increment | Criteria exist or can be derived | A spec, or risk that demands one |
| Experience design | Visual spike allowed | Variants per slice, chosen by the judge | Specified before tasks; options and review at D2+ | Spec signed off; usability evidence at D3 |
| Technical design | Approach and accepted shortcuts | Slice list; next slice in detail | Tasks and tests; rollout when it ships beyond a flag | Requirements, threat model, traceability |
| Tests | What settles the hypothesis | Behavior that survives an increment | Touched behavior at the layers it shows | Every requirement traced to a passing test |
| Output | Answer with a recommendation | Working increments and feedback | Reviewed branch ready for a PR | Reviewed branch with signed-off requirements, design, and evidence |
| Code goes to | `spike/` branch, never merged | Feature branch, flagged if merged | PR to the default branch | PR with required sign-offs |

### Choosing the mode

1. An explicit `--mode` wins.
2. Otherwise infer it: a question is Explore, a goal judged by looking is Iterate, a defined outcome is Deliver, normative requirements are Assure.
3. Risk sets a floor of Deliver: authentication or authorization, money, PII or PHI, schema changes on existing data, public API or contract changes, security fixes, destructive data operations. Any of these at size L or larger, or any regulatory scope, requires Assure.
4. Mode can change. Explore promotes through Integrate; Iterate graduates to Deliver when the goal firms up; a late risk raises the mode and loops back to the earliest phase that no longer meets the bar.
5. Record the mode and reason in `state.md`. Ask once only if readings lead to materially different work.

### Size and design impact

Size (XS–XL, `standards/2-intake.md` §2.4) sets breadth: layers, review dimensions, rollout steps. Design impact (D0–D3, `standards/design.md`) sets design depth. Both are independent of mode: an XS copy change on a payment screen is Deliver and D1; a small new onboarding flow may be S and D3. Explore uses a timebox instead of size.

## Depth and build

**Depth** sets planning effort and artifact weight.

| | Light | Standard | Deep |
|---|---|---|---|
| Artifacts | `state.md` | `state.md`, `spec.md`, `plan.md` | Same as standard |
| Process | `process/light.md` | Phase files; steps marked *deep* omitted | Phase files in full |
| Claims | Unchecked and critical claims, in `state.md` | Same | Full ledger with readiness, in `spec.md` |
| Review | Self-review | Self-review; independent review at M+ | Independent plan, design, and code review |

At any depth, user-facing work at D1+ adds `design/` for its visuals.

**Build** sets solution sophistication.

| | Minimal | Standard | Robust |
|---|---|---|---|
| Code | The simplest thing that meets the criteria: inline before extracted, one file before many, no layers, configuration, or abstractions without a second use | The codebase's established patterns, at the sophistication its neighbors already have | Standard, plus error handling at every boundary, resilience, and observability where the plan names them |
| Dependencies | Platform and existing ones; a new one only when it removes real code | Vetted per `standards/3-plan.md` §3.1 | Vetted, with supply-chain checks |
| Tests | Core behavior, at the layer it shows | Touched behavior at each touched layer | Every criterion or requirement, plus failure paths |
| Tooling for a new repo | Run command, test runner, ignore rules | Plus formatter, linter, typecheck, fast check, agent context file | `standards/1-init.md` bootstrap in full |
| Gates | Fast check | Fast check plus conditional gates | Full check and all applicable gates |

### Choosing depth and build

1. Explicit `--depth` and `--build` win, except below a floor in rule 3, which needs the user's yes and is recorded as a skip.
2. Otherwise start at light and minimal, and raise one level for each reason that applies; record the reasons in `state.md`.
   - Depth to standard: size M+, D2, any risk trigger, a new dependency, or work expected to span sessions. To deep: size L+, D3, or Assure.
   - Build to standard: Deliver work in a codebase with established patterns, or code others will maintain. To robust: Assure, or a risk trigger whose failure costs money, data, or access.
3. Floors: a risk trigger sets standard depth and standard build; Assure sets deep and robust.
4. A new repository, a prototype, or Explore and Iterate work stays light and minimal unless a rule above applies.
5. Re-infer when mode, size, design impact, or risk changes. Log each change. When depth rises, move `state.md`'s Spec and Plan sections into `spec.md` and `plan.md`.

## Stance

**Stance** sets how far ahead the design looks, for new code and existing code alike, whoever owns it. It is independent of build: sustain at minimal build is a small change made the way a long-term maintainer would make it.

| | Sketch | Preserve | Sustain |
|---|---|---|---|
| Philosophy | The design is provisional | The design stays as it is | You are the long-term maintainer of this codebase, and its design is up to you |
| Scope | The criteria; nothing built ahead of need | The task; design problems become proposals under Out of scope | The task, plus the design health of what it creates and touches |
| Code | Simple and cheap to change or discard; shortcuts listed | Existing patterns exactly; the smallest diff that works | Clear boundaries and names, easy to read, change, and test for years; root causes over symptoms; touched code refactored when it pays off; dead code deleted |
| Docs and tests | Provisional decisions logged in `state.md` | Updated only where the change makes them wrong | Kept current for what it creates and touches: docs, decision records, tests |
| Optimizes for | Speed of learning | Reviewability | Long-term cost over diff size |

Sustain refactors stay inside the files and modules the change touches, each as its own task and commit, apart from the behavior change. Anything wider is proposed as a follow-up.

### Choosing stance

1. An explicit `--stance` wins.
2. Otherwise infer it: Explore, Iterate, or a prototype is sketch. A hotfix, a release or stable branch, a freeze, or a codebase whose design others decide (upstream, open source, client) is preserve. Anything else is sustain, including a new codebase meant to last.
3. Record the stance and reason in `state.md`. Re-infer when the mode changes: Iterate graduating to Deliver leaves sketch.

## Artifacts

Each item lives in `.fieldkit/<yyyymmdd>-<slug>/` at the repository root. Init adds `.fieldkit/` to `git rev-parse --git-path info/exclude`, leaving `.gitignore` untouched.

| File | Depth | Holds |
|---|---|---|
| `state.md` | All | Where things stand: next steps, decisions, log, claims, findings, open questions, skips. At light, also the spec and plan as short sections |
| `spec.md` | Standard+ | What and why: a short brief, problem, criteria, non-goals, experience, risks; at deep, the claims ledger; in Assure, numbered requirements |
| `plan.md` | Standard+ | How: approach, tasks, test plan, rollout when needed; in Assure, traceability |
| `design/` | D1+ | Annotated screenshots of the current surface; at D2+, also inspiration references, wireframes of each option and the chosen design, and the UX spec |

### Writing

1. Write for someone resuming cold, in as few words as carry the meaning. Fragments, lists, and tables over prose.
2. Each fact lives in one file. Others cite it by ID (`C2`, `T3`, `E4`) or heading. The spec holds no tasks; the plan does not restate criteria.
3. Omit empty sections, N/A rows, and boilerplate. A section exists because this item needs it.
4. Copy the input verbatim once, in the spec (or `state.md` at light). Summarize references in one line each.
5. Rough length targets: light `state.md` about one screen; standard `spec.md` under a page and `plan.md` under two. Deep runs as long as the work needs, still with nothing restated.
6. Decisions, spike verdicts, review findings, Iterate feedback, and the Explore answer go in `state.md`, not separate files.

### state.md

```markdown
---
id: 20260921-sidebar-reorder
mode: deliver
size: m
design: d1                 # d0 | d1 | d2 | d3
depth: standard            # light | standard | deep
build: standard            # minimal | standard | robust
stance: sustain            # sketch | preserve | sustain
risk: []                   # risk triggers that apply
phase: implement
status: running            # running | waiting | halted | done | abandoned
branch: feat/sidebar-reorder
base: main
commits: ask               # ask | local: whether checkpoint commits are authorized
updated: 2026-09-21T16:40:12Z
---

Why: Deliver (defined feature) · standard depth (size M) · standard build (existing patterns) · sustain (long-lived repo)

## Next steps
1. T4: optimistic reorder in `<ui>/sidebar` (plan.md T4)

## Decisions
| At | Decision | Reason | By |
|---|---|---|---|
| 2026-09-21T15:48Z | Save per move, not batched | Spike refuted batching (E4) | user |

## Commands
Fast check `mise run check` · Test one `mise run test -- <path>` · Baseline green on `main@a1b2c3d`

## Claims
- E4 · critical · falsified: positions endpoint accepts batched moves (spike on `spike/batch-move`)

## Findings
| ID | Severity | Location | Finding | Status |
|---|---|---|---|---|

## Open questions
- Reorder for owners only, or all editors? (deferred to review)

## Log
| At | Event |
|---|---|
| 2026-09-21T15:10Z | Plan → Implement, Auto |
| 2026-09-21T16:02Z | Checkpoint T3, `3f2e1a0` |

## Skips
| Phase | Item | Reason | Authorized by |
|---|---|---|---|

## Out of scope
- <issue noticed outside the task, or a foundation gap, for follow-ups>
```

Update `state.md` at every transition, gate, loop, checkpoint, skip, and halt, with RFC 3339 UTC timestamps. Rewrite Next steps at every gate, halt, and session end; its first item must be actionable without the conversation.

## Claims

A claim is anything the work relies on: a fact about the code, an external behavior, a user's reaction.

| Strength | Meaning | Acceptable evidence |
|---|---|---|
| Assumed | Not checked | None. Explore and Iterate only; never for anything reported as done |
| Observed | Seen once in this run | Command output, a page viewed, a file read, with a pointer |
| Verified | Reproducible by someone else | A committed test that fails without the change, a re-runnable command, a `path:line` re-read when claimed, a normative spec reference |

Weight is the cost of being wrong: **critical** (the approach, a contract, or a criterion fails), **material** (scope, a task, or the estimate changes), **minor** (a local detail). Status is `open`, `resolved`, `falsified`, or `deferred`.

- At light and standard, list only claims that are unchecked or critical, one line each in `state.md`. Settled minor facts need no entry; the `path:line` in the plan is enough.
- At deep, keep every load-bearing claim in a ledger table in `spec.md` (ID, claim, weight, strength, status, evidence), led by the readiness line, and cite IDs in the plan and PR.
- Strength rises only with new evidence. Falsified claims stay listed; what depended on them loops back.
- In Deliver and Assure, deferring a critical or material claim needs the user's agreement and names where it will be caught.

### Readiness

Readiness is set by the weakest critical claim, never an average. Plan cannot pass its gate while not ready.

| | Explore | Iterate | Deliver | Assure |
|---|---|---|---|---|
| Ready when | The hypothesis is recorded as the critical claim to test | Critical claims for the next slice are Observed | Critical claims Verified; material claims Observed or deferred | Critical and material claims Verified; minor Observed |

### Reducing uncertainty

Run in Intake and Plan while not ready, and whenever a new critical claim appears.

1. Take open claims by weight, weakest strength first, and pick the cheapest resolution: **check** code or docs on hand, **research** external facts, **spike** what only running settles, **decide** a choice, **reshape** scope so it stops mattering, or **defer** to where building will settle it.
2. Check, research, and spike without asking, within budgets.
3. Ask for decisions one at a time, most critical first: the claim, what each answer changes, the recommended option first, alternatives, and room for a free answer. Record the answer under Decisions.
4. In Explore and Iterate, ask only about critical claims that would waste the timebox or slice; mark the rest Assumed. In Assure, every open question ends decided, Verified, or deferred with agreement.

### Spikes

A spike settles one claim inside any work item. Explore, by contrast, is a whole work item.

1. Name the claim, the deciding signal, and a timebox.
2. Build minimally on a throwaway `spike/<slug>` branch or in a temp directory. Never merge or import spike code.
3. Record the verdict (confirmed, refuted, inconclusive) and what ran against the claim in `state.md`; negative results too. Confirmed becomes Observed, or Verified if a re-runnable script remains; refuted becomes falsified and loops back.
4. Stop any processes, containers, or data the spike started.

## Phases

| # | Phase | Purpose |
|---|---|---|
| 1 | Init | Known commands, a known baseline, a branch, and a work directory |
| 2 | Intake | A bounded problem with mode, size, design impact, depth, build, stance, and pass/fail criteria |
| 3 | Plan | Experience and technical design proven against the code, with tasks and tests |
| 4 | Implement | Code and tests together, task by task |
| 5 | Inspect | Automated gates, then review of the dimensions the change touches |
| 6 | Integrate | Confirmed hand-off, rollout guidance, and lessons fed forward |

```mermaid
flowchart LR
    Init --> Intake --> Plan --> Implement --> Inspect --> Integrate
    Implement -- "build ⇄ test" --> Implement
    Implement -. "plan claim falsified" .-> Plan
    Inspect -. "finding needs redesign<br>or next Iterate increment" .-> Plan
    Implement & Inspect -. "criteria wrong or<br>risk raises the mode" .-> Intake
    Integrate -. "follow-ups and feedback<br>become new items" .-> Intake
```

Explore runs the cycle once as a single experiment. Iterate repeats Plan → Implement → Inspect per increment.

## Invocation

`CLI.md` lists every invocation form, parameter, and value. Read every reference in `<input>` before analysis.

## Gates

| Type | Behavior |
|---|---|
| Auto | Proceed and log |
| Notify | Proceed; summarize to the user at the next pause |
| Confirm | Wait for an explicit yes |

Each phase file states its exit gate. Every outward or irreversible action is a Confirm gate in every mode.

Checkpoint commits follow `commits` in `state.md`. Without authorization, work stays uncommitted and checkpoints are logged as diff stats. Never commit to the base branch.

## Loops and budgets

| Loop | Budget | When exhausted |
|---|---|---|
| Build ⇄ test, per failure signature | 3 attempts | Halt with the test, signature, and attempts |
| Plan review | 2 rounds | Halt if blocking findings remain |
| Inspect fixes | 2 rounds | Halt if blocking findings remain; security findings are never waived |
| Loop-back into the same phase | 2 per item | Halt and ask |
| Spikes | 3 per item | Ask whether to make it an Explore item |
| Explore timebox | Set in Intake | Answer with what is known |

A failure signature is the failure type plus the normalized message. Retry a transient failure once; if it recurs, treat it as a bug.

To loop back, go to the earliest phase that owns the invalidated decision, log the loop, mark affected claims, revise that artifact, and re-run forward, keeping downstream work that still holds.

## Halting

Halt when a budget is exhausted, a Confirm is declined, a required tool is missing, context is nearly full, or an error is unrecoverable. Write state first, set `status: halted`, and report:

```text
Halted in <phase> (<work-id>)
Reason: <one sentence>
Evidence: <last failing output, or file:line>
Resume: /fieldkit --resume <work-id>
```

For a context-limit halt, recommend a new session.

## Skips

Steps that a mode, depth, or build level leaves out are not skips. Any other required step left undone is a skip, recorded in `state.md` and the completion report:

- **Not applicable** by a stated rule, **unavailable** tool, or **requested** by the user: record and continue.
- Anything else: ask first, stating what is lost.
- Effort is never a reason. Unavailable means the tool or access is absent, not that the step is tedious: an artifact captured but not attached, an app that could be run, or a check that could be run is unfinished work, not a skip.

## Delegation

Subagents are optional; use them for independent research and review dimensions. Give each the cheapest model that fits: a small fast model for search and lookup, a mid-tier model for review; only the orchestrator runs on the session model.

- One writer per file at a time.
- Subagents return cited summaries; raw output stays in temp.
- Only the orchestrator touches git and `state.md`.
- Reviewers get the diff, spec, and plan, not the implementation conversation.

## Completion report

```markdown
## <work-id> — <status>

<mode> · <depth> depth · <build> build · size <size> · <D0–D3> · <branch>

Outcome: <what now exists or what was learned>
Evidence: <the checks or claim IDs that prove it>
Open: <deferred findings and claims, follow-ups, or "None">
Skips: <each with its authority, or "None">
Next: <next action, or what awaits the user>
```
