# Phase 6 — Integrate

Hand off through confirmed steps, leave rollout and follow-through written down, and feed lessons into the next cycle. For Explore, produce the decision the spike was for. The agent prepares and verifies; the user authorizes each outward action separately.

- **Standards:** `standards/6-integrate.md` §6.1 Submit, §6.2 Deliver, §6.3 Launch, §6.4 Operate, §6.5 Reflect.
- **Outputs:** commits, a PR if confirmed, a rollout checklist in `plan.md` when applicable, proposed follow-ups; in Explore, the Outcome in `state.md`.
- **Depth:** standard and deep; light depth uses `process/light.md` instead.

## Depth by mode

Steps 6.6 and 6.7 run in every mode.

| Step | Explore | Iterate | Deliver | Assure |
|---|---|---|---|---|
| 6.1 Decide | ✓ | ✓ | — | — |
| 6.2 Submit | Local spike branch | If merging | ✓ | ✓, with sign-off evidence |
| 6.3 Deliver | — | If merging | ✓ | ✓ |
| 6.4 Launch | — | Flag guidance | Size M+ | ✓, with rollback rehearsal |
| 6.5 Operate | — | — | Checks listed | Checks listed with owners |

## Steps

### 6.1 Decide

**Explore:** write an Outcome section in `state.md`.

```markdown
## Outcome
Question: <question>
Answer: <yes / no / number / inconclusive>, with evidence IDs
Recommendation: discard | iterate | promote
Approach: <one or two lines>
Not proven: <shortcuts, untested conditions, scale>
If promoted: <what to rebuild, risks, open questions, suggested mode and size>
Branch: spike/<slug> (not for merge)
```

Discard closes the item. Iterate or promote opens a new item at Intake with this Outcome as its first reference; prototype code may be consulted but not carried over unreviewed.

**Iterate**, when the judge is satisfied: graduate (Deliver-depth Inspect, then 6.2), continue (back to Plan), or stop (short Outcome, close).

### 6.2 Submit

1. Commits follow Conventional Commits and project scopes, one logical change each, staged by name. Tidy history only before the first push.
2. Run the fast check on the exact tree being submitted.
3. Confirm the plan's documentation deliverables are in the diff.
4. Use the repository's PR template if one exists; otherwise use `standards/pr-template.md`. Either way, the summary is the what and why in at most two sentences and under 300 characters; collapsible details carry the detailed what and how, claim IDs (or the traceability table in Assure), risks and rollout, and deferrals and skips; and the testing plan gives its short what and why, with precise steps and results in a collapsible full test plan.
5. **Screenshots**, for any visible change. They go in the PR body as images that render, never as local paths or "captured locally". Writing "captured locally" is an excuse, not a result: it is not acceptable, and a PR body that says it is not done:
   1. Take before from the Intake captures, or from the base branch run in a worktree; take after from this branch. One pair per changed surface and state, in each theme and key breakpoint. Save them in the work directory, never in the commit.
   2. Reference each file from the body by its local path (`![Login error, after](./after-login-error.png)`) and upload with `gh pr create` or `gh pr edit`, one `--attach '<path>#<alt text>'` per file; the CLI rewrites each path to the uploaded URL. Use the repository's own convention instead if it has one.
   3. A non-zero exit means some uploads failed: re-run `gh pr edit` with the failed files. Then view the PR and confirm every image renders before reporting done.
   4. Only missing access (no remote, no push rights, a host without attach support) excuses this step, and it is still a skip that needs the user's yes.
6. For security fixes, keep the weakness out of branch names, commits, tests, and the PR, per the project's disclosure policy.
7. Show the commits and the PR text with its screenshots, then ask before pushing and opening the PR. Default to a draft PR.

### 6.3 Deliver

1. Fix CI failures caused by this change within Implement's budgets; report unrelated ones.
2. Answer review comments with fixes or reasoned replies. Each push needs confirmation unless the user has authorized pushes to this PR.
3. Leave merging to the user; never enable auto-merge unasked.

### 6.4 Launch

Write a rollout checklist into `plan.md`'s Rollout section: pre-deploy (expand migrations, flag defaults, dashboards), deploy order and cache invalidation, ramp steps with the metric checked at each, rollback thresholds and steps, and who needs to know.

### 6.5 Operate

List post-release checks, each with an owner: error rate, latency, and saturation against the pre-release baseline; a production smoke test; flag cleanup and migration contract steps as follow-ups; and the UX outcome against the Intake target, if one was set.

### 6.6 Reflect

1. **Follow-ups:** propose deferred findings, out-of-scope notes, and foundation gaps as follow-ups. Create tickets only if asked.
2. **Durable knowledge:** propose non-obvious, reusable facts for the agent context file or memory, never what the repository already documents.
3. **Process:** note loops, halts, skips, and whether the mode, depth, build, and stance fit. Propose changes to this skill where its guidance fell short.
4. **Tests:** turn late-found failures into regression tests or eval cases.
5. **Design:** propose proven components, tokens, or patterns for the design system; record design debt; propose design context updates, written only with approval.

### 6.7 Close

1. Set `status: done` (or `abandoned`), with final commit, PR URL, and time.
2. Print the completion report.
3. Leave the work directory for the user to remove.

## Exit gate

Each outward action is its own Confirm; closing is Auto.

## Loop-backs

| Trigger | Go to |
|---|---|
| CI or review finds a defect | Implement, then Inspect for the changed area |
| Review requests redesign | Plan |
| Iterate wants more | Plan |
| Explore recommends promotion | New item at Intake |

## Pitfalls

- Treating merge as done while rollout, verification, and cleanup remain.
- PR descriptions that list files instead of explaining the change and its proof.
