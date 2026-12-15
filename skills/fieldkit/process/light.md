# Light depth

All six phases in one file, for work that does not earn separate spec and plan files. Light changes depth and paperwork, never whether a phase runs: what it leaves out is not a skip.

- **Standards:** none by default. Follow neighboring code; open a standards file or profile only when a question needs it.
- **Outputs:** one `state.md`, with Spec and Plan sections; `design/` visuals at D1+; code and tests on the branch, or an Outcome section in Explore.

## When

Light runs when `SKILL.md` § Choosing depth and build lands on light depth. If a later fact raises depth (size grows, a risk trigger, D2+, a new dependency, more than one session), shift up:

1. Set `depth: standard` (or `deep`) and log the change with its reason.
2. Move the Spec section into `spec.md` and the Plan section into `plan.md`.
3. Read the phase file for the earliest phase whose output no longer meets the bar and re-run forward, keeping work that still holds.

## state.md

Use the `SKILL.md` template with these sections after Next steps. Omit any that are empty.

```markdown
## Spec
Input: <verbatim>
Problem: <question, hypothesis, signal, timebox; or expected vs actual; or the change>
Criteria:
- [ ] C1 <pass/fail condition>

## Plan
- <step> · follows `<path:line>` · test: <case>

## Outcome
<Explore only: answer, evidence, recommendation, not proven>
```

## 1 Init

1. Read the agent context file and README; find the task entry point.
2. List unfinished items in `.fieldkit/`; handle `--resume`, `--status`, and matching items as in `process/1-init.md` §1.2.
3. Create `.fieldkit/<yyyymmdd>-<slug>/`, add `.fieldkit/` to `git rev-parse --git-path info/exclude`, and write `state.md`.
4. Branch off the base, never on it: `spike/` for Explore, otherwise the work-type prefix or the project's convention. Use a worktree if the tree holds unrelated changes. Never stash, reset, or commit the user's changes.
5. Outside Explore, ask once whether local checkpoint commits are authorized.
6. Record only the commands this work needs: run, single test, fast check.
7. Run the fast check on the base (optional in Explore) and record pre-existing failures.
8. For a new repository, set up only the tooling the build level lists (`SKILL.md` § Depth and build).

Exit: Auto.

## 2 Intake

1. Copy the input verbatim. Read every reference it names.
2. Survey the code to change and its tests.
3. Fill the Spec by shape:
   - **Question:** restate it so a yes, no, or number answers it; the hypothesis, deciding signal, timebox, and cheapest approach.
   - **Defect:** expected versus actual; reproduce as a failing test at the layer where it shows. Halt after three failed reproductions.
   - **Change or goal:** the finish line and the nearest pattern to follow. For Iterate, name the judge.
4. Write pass/fail criteria. At D1, state the states and copy and the pattern reused, beside an annotated screenshot of where the change lands in `design/` (`standards/design.md` § Fidelity ladder).
5. Record mode, size or timebox, design, depth, build, stance, risk, and the one-line reason.
6. Ask only about critical claims that would waste the work, one at a time, recommended answer first.

Exit: Auto; Notify in Deliver if an ambiguity was assumed.

## 3 Plan

1. Read the code to change and the neighbor it will copy.
2. Write the Plan: a few steps, each with the pattern it follows and its first test. Explore instead names the approach, what it measures, and the shortcuts accepted.
3. Challenge in one line: is there a simpler thing that meets the criteria? If so, plan that.
4. Re-read every cited `path:line`.
5. Readiness per `SKILL.md` § Readiness.

Exit: Auto.

## 4 Implement

- **Deliver:** write the test, watch it fail for the expected reason, write the smallest passing code, run it and the fast check. A defect's regression test failing before and passing after is Verified.
- **Iterate:** build the increment, show the judge, log feedback verbatim.
- **Explore:** build the cheapest thing that produces the signal, list every shortcut, record the observation, stop at the signal or the timebox.

Write code at the build level. Stay within the stance's scope (`SKILL.md` § Stance); log anything else under Out of scope. Before a checkpoint, check the diff: it does the task and no more than the stance allows, matches its neighbors, has no debug output or TODOs, and its test would fail if the code were wrong. For D1, run the app and view each changed state. Build ⇄ test keeps its 3-attempt budget.

Exit: Auto; Notify after an Iterate increment.

## 5 Inspect

- **Explore:** write the Outcome: the verdict (confirmed, refuted, inconclusive) with evidence, what it does not prove, and what promotion would need.
- **Otherwise:**
  1. Run the gates the build level lists. Scan the diff for secrets. Fix new failures; leave baseline failures recorded.
  2. Self-review the whole branch diff for correctness, simplicity, and tests; at D1 also states, keyboard, and copy against the pattern. Flag anything more elaborate than the criteria need.
  3. Verify each finding by re-reading the code, then record it under Findings as blocking, should-fix, or nit. Fix within two rounds; halt if blocking findings remain.
  4. Each criterion cites its passing test or check.

Exit: Explore Auto; Iterate Notify; Deliver Confirm, presenting findings.

## 6 Integrate

**Explore:** finish the Outcome with a recommendation: discard, iterate, or promote. The branch stays `spike/<slug>`, not for merge. Promotion opens a new item with this `state.md` as its first reference.

**Otherwise:** commit per Conventional Commits, staged by name. Run the fast check on the exact tree. Write the PR text from the repo template, or `standards/pr-template.md` if none. For a visible change, attach before-and-after screenshots with `gh pr create --attach` per `process/6-integrate.md` §6.2 step 5; never leave them local. "Captured locally" is an excuse, not acceptable. Show the commits and PR text, then ask before pushing or opening a PR; default to a draft. Never merge.

**Always:** propose out-of-scope notes as follow-ups, note whether the depth, build, and stance fit, set `status: done`, and print the completion report.
