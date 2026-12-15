# Phase 1 — Init

Set up the work item so every later step runs through known commands from a known baseline. Work init runs every time. Project init runs only when the repository is new or lacks foundations the work depends on.

- **Standards:** `standards/1-init.md`, for the foundations audit and bootstrap.
- **Outputs:** the work directory, `state.md` with commands and baseline, and a branch or worktree.
- **Depth:** standard and deep; light depth uses `process/light.md` instead.

## Depth by mode

Steps 1.1–1.3 run in full in every mode.

| Step | Explore | Iterate | Deliver | Assure |
|---|---|---|---|---|
| 1.4 Branch | `spike/` | ✓ | ✓ | ✓ |
| 1.5 Commands | Build and run only | ✓ | ✓ | ✓ |
| 1.6 Baseline | Optional | Fast check | Fast check | Full check |
| 1.7 Foundations audit | — | — | Record gaps | Record gaps; blocking gaps halt |
| 1.8 Bootstrap | Empty repo only | Empty repo only | New repo | New repo |

The mode is set in Intake. Run 1.1–1.5 now and 1.6–1.7 after Intake, unless `--mode` was given.

## Steps

### 1.1 Load context

1. Read the agent context file and README.
2. Find the task entry point (`mise.toml`, `Makefile`, `justfile`, `package.json` scripts, or what the agent file names) and use it for all build, test, and lint commands.
3. Pick the matching profile from `profiles/`, if any, and record it.
4. Note conventions that override defaults: branch prefixes, commit scopes, PR template, required reviewers.
5. For user-facing projects, read the design context file and locate the token source, component library, and component workshop. Without one, `standards/design.md` defaults apply.

### 1.2 Resume check

1. List unfinished items in `.fieldkit/`.
2. On `--resume`, `--from`, or `--only`, load the item from disk and verify its branch. Continue at the requested phase, or at the first Next step, after restating readiness.
3. On `--status`, print each item's mode, phase, status, readiness line, and first Next step, then stop.
4. Otherwise, if an unfinished item matches the input, ask whether to resume it.

### 1.3 Create the work item

1. Create `.fieldkit/<yyyymmdd>-<slug>/` (slug of at most five words) and add `.fieldkit/` to `git rev-parse --git-path info/exclude`.
2. Write `state.md` from the template in `SKILL.md` § state.md.
3. Except in Explore, ask once whether local checkpoint commits are authorized and record `commits: local` or `commits: ask`.

### 1.4 Branch or worktree

1. Never work on the default branch. Prefix by work type (`spike/`, `feat/`, `fix/`, `refactor/`, `chore/`, `docs/`, `perf/`, `test/`) unless the project has its own convention.
2. Use a worktree if the tree holds unrelated changes or other items run in parallel. Never stash, reset, or commit the user's changes.
3. Branch from the current base and record `branch` and `base`.

### 1.5 Commands

1. Record the command for each purpose: install, dev server, build, unit test, single test, E2E, lint, format, typecheck, fast check (pre-commit set), full check (CI set).
2. Install dependencies with the locked install if missing.
3. Record missing purposes as "none". Later phases skip them rather than invent commands.

### 1.6 Baseline

1. Run the fast check (full check in Assure) on the unmodified base.
2. Record the result, base commit, and pre-existing failure signatures, so they are neither blamed on this work nor fixed in passing.
3. If the baseline blocks the work (no build, no test runner), halt. Repair unrelated breakage only with the user's agreement.

### 1.7 Foundations audit

1. Check `standards/1-init.md`, limited to what this work needs: task entry point, lockfile, CI, ignore rules, secrets, agent context file, test runner, and for user-facing work the design context file, tokens, and workshop.
2. Record gaps under Out of scope in `state.md`. Fix them only if the user asks or the work cannot proceed without them.
3. In Assure, a gap that undermines evidence (no CI, lockfile, or test runner) halts until the user decides.

### 1.8 Bootstrap

A new repository is its own work item. Set up only the tooling its build level lists (`SKILL.md` § Depth and build); a prototype stays minimal.

1. At robust build, apply `standards/1-init.md` and the profile's Init section, in this order: toolchain pinning, task entry point, formatter and linter, test runner with one passing test, pre-commit hooks, CI running the same checks, ignore rules, env sample, README, agent context file, PR template from `standards/pr-template.md`, and for user-facing projects a design context file, token source, and component workshop. Lower levels set up only what their row in the build table names.
2. Done when a fresh clone installs and passes the fast check with one command each, and the agent context file (standard and up) names those commands.

## Exit gate

Auto, once `state.md` records the branch, base, and commands.

## Loop-backs into Init

- A recorded command stops working: redo 1.5–1.6, then resume.
- Parallel work touches the same files: move to a worktree.
