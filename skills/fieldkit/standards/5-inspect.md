# 5. Inspect

Tags are defined in `standards/index.md`; acronyms in `standards/glossary.md`.

Automated gates settle what is mechanical; review settles what needs judgment.

## 5.1 Qualify

Run every automated check the project defines.

| Standard / Practice | Tags |
|---|---|
| Formatter, linter, and type-checker run through the project's canonical task entry point | `Quality` |
| Complexity and maintainability gates: cyclomatic complexity thresholds, quality-gate tooling, dead-code detection | `Quality` |
| Commit message linting against Conventional Commits | `Quality` |
| API contract validated, linted against the style guide, and diffed for breaking changes (removed endpoints, changed required fields, narrowed responses) in the project's format (OpenAPI, AsyncAPI, GraphQL, Protobuf) | `Quality` |
| Generated code (API clients, ORM or schema types) regenerated in CI; drift from the committed output fails the build | `Quality` |
| Architecture boundary rules enforced: dependency direction and import cycles checked (e.g., dependency-cruiser, ArchUnit) | `Quality` · `Architecture` |
| i18n string extraction kept current; lint for missing or unused translation keys and hard-coded strings | `Quality` |
| Documentation linting (Markdown style, prose style, broken links) | `Quality` · `Docs` |
| Type coverage tracked where the language supports gradual typing | `Quality` |
| Reproducible builds and deterministic lockfile installs | `Quality` |
| SAST (static application security testing) in CI | `Security` |
| DAST (dynamic application security testing) against a running instance for web surfaces | `Security` |
| SCA (software composition analysis) with the ecosystem's vulnerability scanner; dependency alerts triaged, not ignored | `Security` |
| Supply-chain hygiene: typosquat check against the registry, maintenance status, justified version pinning | `Security` |
| SBOM generation in SPDX (ISO/IEC 5962) or CycloneDX (ECMA-424) | `Security` |
| SLSA supply-chain levels; provenance attestations (e.g., in-toto); artifact signing (e.g., Sigstore) | `Security` |
| OpenSSF Scorecard checks; CI actions and plugins pinned by immutable reference; registry provenance | `Security` |
| Secret scanning with push protection | `Security` |
| License compliance via SPDX identifiers and an allowlist of approved licenses | `Security` |
| Container and infrastructure-as-code scanning; manifest validation | `Security` |
| Accessibility linting in templates and components | `Accessibility` |
| Design-token lint: no raw color, spacing, type, or duration values in components; contrast checked for every semantic foreground/background pair in every theme | `Quality` · `UX` |
| Frontend budgets enforced: bundle size limits, Core Web Vitals assertions | `Performance` |
| Container image size budgets | `Performance` |
| Zero-downtime, expand/contract schema migrations: additive-only up migrations, every up has a reversible down, batched idempotent backfills, coalescing reads during dual-write | `Data` |
| Engine-specific online DDL rules applied (concurrent index creation, no table rewrites or long exclusive locks, deferred column drops) | `Data` |
| SQL and migration linting; schema drift detection between migrations and application models | `Data` |
| Eval suite as a CI gate with a regression threshold against the last baseline | `AI` · `Quality` |
| Model and prompt version pinning; changes flagged like dependency bumps | `AI` · `Quality` |
| Personal-data and secret scanners run over prompt templates, eval datasets, and logged completions | `AI` · `Privacy` |
| AI code-review tools as a first pass, with findings triaged by a human; they never replace the required human reviewer | `AI` · `Process` |

## 5.2 Review

Apply judgment where automation cannot.

| Standard / Practice | Tags |
|---|---|
| Google Engineering Practices code review guide (reviewer and author sides) | `Process` |
| Conventional Comments labels (`nitpick:`, `suggestion:`, `issue:`, `blocking`) for unambiguous feedback | `Process` |
| Finding severity tiers (must-fix / should-fix / nit) with security findings always blocking | `Process` |
| Small, well-scoped PRs (roughly under 400 changed lines); stacked PRs for larger work | `Process` |
| Code-owner-driven required reviewers; review SLA agreed by the team | `Process` |
| API review: backwards compatibility, deprecation headers, changelog for consumers, versioning policy | `Architecture` |
| Resilience review: timeouts on every outbound call, bounded retries, idempotent handlers, graceful degradation | `Architecture` |
| Data migration review: reversibility, lock behavior, backfill batching, rollout ordering | `Data` |
| Query review: execution plans (e.g., `EXPLAIN`) for new or changed queries at realistic data sizes; supporting indexes present; no N+1 or unbounded result sets | `Data` · `Performance` |
| Type-safety review: catch-all types, forced casts, and suppression pragmas are blocking | `Development` · `Quality` |
| Concurrency review: leaked goroutines or tasks, race conditions, cancellation propagation, stale closures in async UI code | `Development` |
| Frontend review: rendering boundaries, hydration, RTL and i18n, reduced-motion, keyboard traps | `Development` |
| UX edge cases: empty, loading, and error states; responsive breakpoints; keyboard and touch | `UX` |
| Visual QA against the approved design; copy and microcopy reviewed for tone and clarity | `UX` |
| Heuristic evaluation of the built UI against Nielsen's 10 with severity ratings; findings at severity 3–4 are blocking | `UX` |
| Creative guardrail review: novelty and motion budgets, deceptive patterns, brand integrity, asset licenses, localization readiness | `UX` · `Security` |
| Documentation reviewed with the code: accuracy, completeness, and audience fit | `Docs` |
| OWASP Top 10 review; parameterized queries, output encoding, no unsanitized HTML injection (XSS) | `Security` |
| New endpoints carry authentication, object-level authorization, tenant scoping, and rate limiting consistent with existing ones | `Security` |
| OWASP ASVS verification levels, OWASP API Security Top 10, CWE Top 25 as review checklists | `Security` |
| Input validation at system boundaries; error responses hide stack traces and paths; no PII or secrets in logs | `Security` |
| Principles: least privilege, defense in depth, fail closed, secure defaults (CISA Secure by Design) | `Security` |
| Threat model re-checked against the implemented code: trust boundaries, inputs, or data flows that drifted from the validated design | `Security` |
| WCAG 2.2 Level AA as the baseline (2.1 AA minimum); EN 301 549 and Section 508 where regulated | `Accessibility` |
| ARIA roles, keyboard navigation, focus management and restoration, live regions for async updates | `Accessibility` |
| Bundle impact and Core Web Vitals regression checked on frontend changes | `Performance` |
| Personal-data minimization, retention, encryption at rest and in transit, data-subject rights impact | `Privacy` |
| Observability: structured logging with context, latency and error-rate metrics on new endpoints; OpenTelemetry semantic conventions; RED and USE methods; SRE Four Golden Signals | `Operations` |
| SLO/SLI impact and error-budget consideration for latency- or availability-sensitive changes | `Operations` |
| Feature-flag rollout plan: percentage ramp, kill switch, monitoring metrics, explicit rollback thresholds | `Operations` |
| Prompt injection surface reviewed for any path where untrusted content reaches a model | `AI` · `Security` |
| Model output validated and sandboxed before it triggers side effects; excessive-agency check on tool permissions | `AI` · `Security` |
| Hallucination and fallback behavior reviewed; user-facing disclosure of AI-generated content | `AI` · `Product` |
| Cost and latency impact reviewed; eval regression results attached to the PR | `AI` · `Performance` |
| Model card or feature-level AI documentation updated (intended use, limitations, data sources) | `AI` · `Docs` |
