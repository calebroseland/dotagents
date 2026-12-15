# 1. Init

Tags are defined in `standards/index.md`; acronyms in `standards/glossary.md`.

Set up the toolchain, conventions, and automation once, so people, CI, and agents build, test, and lint through the same commands with the same results.

| Standard / Practice | Tags |
|---|---|
| Branch naming by work type (`feat/`, `fix/`, `refactor/`, `chore/`), aligned with Conventional Commits types | `Process` |
| Isolated working copies per task (e.g., git worktrees) as a supported mode | `Process` |
| Code ownership file, contribution guide, code of conduct (e.g., Contributor Covenant), issue and PR templates (PR default: `standards/pr-template.md`), and license with SPDX identifier | `Process` |
| Local pre-commit hooks running format, lint, and secret scan before every commit; commit-message hook enforcing Conventional Commits | `Process` |
| Versioning scheme (Semantic Versioning 2.0.0 or CalVer) and release process chosen and documented | `Process` |
| Environment tiers defined (local, preview, staging, production) with parity expectations and who may deploy to each | `Operations` |
| Automated dependency-update bot configured from day one | `Process` |
| Baseline CI pipeline committed with the project skeleton, running the same checks as local hooks | `Operations` |
| RFC 3339 / ISO 8601 UTC timestamps for all structured metadata | `Development` |
| Twelve-Factor App: config in environment, strict dev/prod parity, one codebase per app | `Development` |
| Pinned toolchain and runtime versions declared in a version file the project's tooling reads | `Development` |
| Committed lockfiles and frozen installs in CI | `Development` |
| EditorConfig and line-ending normalization for consistent formatting across editors | `Development` |
| Reproducible dev environment definition (e.g., Dev Container spec, Nix, Docker Compose), including local instances or emulators of backing services (database, cache, queue, object storage, mail capture) | `Development` |
| Single canonical task entry point (build, test, lint, run) documented so contributors and agents invoke the same commands | `Development` |
| Baseline ignore rules for build output, dependencies, local env files, and IDE artifacts | `Development` |
| Large-file storage for binaries; never commit build artifacts or secrets | `Development` |
| Local secrets provisioned from a secret manager or an untracked env file; a documented sample file with placeholders | `Security` |
| Seeded local database or fixture set so the app runs meaningfully on first start | `Data` |
| README covering purpose, quick start, architecture pointer, and how to run tests | `Docs` |
| Security policy file with RFC 9116 `security.txt` | `Security` |
| Signed commits via SSH/GPG keys or keyless signing (e.g., Sigstore) | `Security` |
| Repo-level agent context file (e.g., `AGENTS.md`, `CLAUDE.md`) documenting build, test, and conventions for coding agents | `AI` · `Docs` |
| Design context file (e.g., `DESIGN.md`): design principles, brand and voice, token source, component inventory, inspiration sources, and project guardrails; linked from the agent context file | `UX` · `Docs` |
| Design tokens kept in one source (e.g., W3C Design Tokens Community Group format) and consumed by code; component workshop (e.g., Storybook) for reviewing components and states in isolation | `UX` · `Development` |
| Model Context Protocol (MCP) servers declared in project config for agent tool access; `llms.txt` for machine-readable project docs | `AI` · `Development` |
