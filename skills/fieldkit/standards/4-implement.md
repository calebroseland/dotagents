# 4. Implement

Tags are defined in `standards/index.md`; acronyms in `standards/glossary.md`.

Produce code and its tests together; done when both are green against the plan.

## 4.1 Build

Write the code under the project's language, framework, security, and accessibility conventions.

| Standard / Practice | Tags |
|---|---|
| Self-review of the diff before requesting peer review | `Process` |
| Feature flags by default for risky or user-facing changes; OpenFeature specification for vendor-neutral flags | `Process` |
| Test-Driven Development, red → green → refactor | `Development` |
| Comments explain *why*, never *what*; no commented-out code, banners, or journal comments (Clean Code guidance) | `Development` |
| Public API doc comments only where the language's doc generator expects them | `Development` · `Docs` |
| Follow the language's canonical style guide and formatter (e.g., Effective Go, PEP 8, Google style guides, `rustfmt`) | `Development` |
| Strictest practical type-checking mode; exhaustive handling of union and enum cases; no escape-hatch types without justification | `Development` |
| Fix type errors at their source; never silence them with catch-all types, forced casts, or suppression pragmas | `Development` · `Quality` |
| Errors as values with context wrapping; never swallow errors; distinguish expected failures from bugs | `Development` |
| Immutability by default; pure functions where practical; small functions, Law of Demeter, Boy Scout Rule | `Development` |
| Web platform: HTML Living Standard (WHATWG), ECMAScript (ECMA-262 / TC39), CSS specs; semantic HTML before ARIA | `Development` |
| Frontend framework rules followed (e.g., React Rules of Hooks): stable keys, controlled inputs, error and suspense boundaries | `Development` |
| CSS: logical properties, container queries, `prefers-reduced-motion`, `prefers-color-scheme`, design tokens | `Development` · `UX` |
| Build to the design spec with system components and semantic tokens only; any deviation from the spec is raised back to design, not decided silently in code | `UX` · `Development` |
| Every component state viewable in isolation in the component workshop, with realistic, long, and localized content | `UX` · `Development` |
| Progressive enhancement and responsive design; mobile-first breakpoints | `Development` |
| Public pages discoverable: semantic metadata, canonical URLs, sitemap, `robots.txt` (RFC 9309), Open Graph and Schema.org structured data | `Development` · `Product` |
| Static assets served with content-hashed filenames and immutable caching; HTML entry points and service workers served uncached so clients pick up new releases | `Performance` · `Operations` |
| Mobile: platform design guidelines (Apple HIG, Material Design), safe areas, platform navigation, offline handling | `Development` · `UX` |
| Backend: graceful shutdown, liveness and readiness health endpoints, connection pooling, N+1 query avoidance, least-privilege DB roles | `Development` |
| Configuration parsed and validated against a schema at startup; the process fails fast on missing or malformed values | `Development` |
| Schema changes shipped as versioned, ordered migration files in the same change as the code that needs them | `Data` |
| Transactions scoped tightly; caching with explicit invalidation; background jobs idempotent and retry-safe | `Development` |
| Generated API clients from the published contract rather than hand-written request code | `Development` |
| Containers: multi-stage builds, minimal base images, non-root user, OCI image spec | `Development` |
| Documentation written with the code: reference docs, config docs, and migration notes in the same change | `Docs` |
| Secrets from environment or a secret manager, never in code; local env files git-ignored | `Security` |
| Input validation at the boundary with allowlists; parameterized queries only; context-aware output encoding against XSS; outbound requests to user-supplied URLs allowlisted against SSRF; OWASP ASVS and OWASP Cheat Sheet Series as reference | `Security` |
| Authorization enforced server-side on every request at the object level (OWASP API Security API1, BOLA), scoped to the caller's tenant; client-side checks are presentation only | `Security` |
| Credentials and sessions: passwords hashed with Argon2id (or bcrypt/scrypt) per the OWASP Password Storage Cheat Sheet; session cookies `HttpOnly`, `Secure`, and `SameSite` (RFC 6265bis); session ID rotated on login; CSRF protection on cookie-authenticated state changes | `Security` |
| Web security headers: Content Security Policy Level 3, HSTS (RFC 6797), Subresource Integrity, CORS per the Fetch Standard | `Security` |
| ARIA Authoring Practices Guide (APG) patterns for custom widgets; WCAG 2.2 as the current target | `Accessibility` |
| Code splitting, tree shaking, lazy loading, modern image formats, resource priority hints, Core Web Vitals | `Performance` |
| Internationalization (i18n) and localization (l10n): Unicode UTF-8 (RFC 3629), BCP 47 language tags, ICU MessageFormat / MessageFormat 2, CLDR data, IANA tz database, ISO 4217 currency, ISO 3166 country, E.164 phone | `Data` |
| Product analytics events instrumented as specified in the plan | `Product` |
| Twelve-Factor logging: structured JSON to stdout, log levels, correlation IDs, no PII or secrets in logs | `Operations` |
| Prompts stored and versioned as code with templates and tests, not inline strings | `AI` · `Development` |
| Streaming responses, cancellation, and partial-result rendering; token accounting per request | `AI` · `Development` |
| Treat all model output as untrusted input; separate instructions from data; validate structured outputs against schema before use | `AI` · `Security` |
| OWASP LLM Top 10 mitigations (prompt injection, excessive agency, insecure plugin design); MITRE ATLAS for adversarial ML threats | `AI` · `Security` |
| Never send secrets, credentials, or unredacted personal data to a model; redact before logging prompts and completions | `AI` · `Privacy` |
| AI-assisted coding with mandatory human review; spec-driven development where the spec precedes generated code | `AI` · `Process` |
| Agent work isolated per task (separate branch or worktree) with bounded permissions and reviewable diffs | `AI` · `Process` |

## 4.2 Test

Prove the change works and keeps working, with tests that fail when the code is plausibly wrong.

| Standard / Practice | Tags |
|---|---|
| Every bug fix ships with a regression test at the layer where the bug manifests | `Testing` |
| FIRST principles (Fast, Independent, Repeatable, Self-validating, Timely) and Arrange-Act-Assert structure; isolation through factories or fixtures with explicit teardown and no shared mutable state | `Testing` |
| Parameterized or table-driven tests in the language's idiom; nested describe/it grouping where the framework supports it | `Testing` |
| Behavior-describing test names | `Testing` |
| Falsifiability check: a test must fail when the implementation is plausibly broken; mutation testing tools measure this | `Testing` |
| Test double taxonomy (Fowler): dummy, fake, stub, spy, mock; prefer fakes over mocks at boundaries | `Testing` |
| Recognized anti-patterns: mocking the unit under test, call-only assertions, always-green tests, snapshot overuse, order-dependent tests, skipped tests left in the diff | `Testing` |
| Testing Library guiding principle: test the way users interact, query by accessible role | `Testing` |
| Property-based testing for invariants over generated inputs | `Testing` |
| Fuzzing for parsers and input handlers | `Testing` |
| Race and data-race detection enabled in CI where the toolchain provides it | `Testing` |
| Consumer-driven contract testing (e.g., Pact) between services and frontends | `Testing` |
| Hermetic integration tests against real backing services in disposable containers | `Testing` |
| Migration tests: up, down, and up again against the real database engine with representative data | `Testing` · `Data` |
| API mocking at the network layer instead of module mocks | `Testing` |
| Deterministic tests: fake clocks, seeded randomness, frozen time zones and locales | `Testing` |
| Golden-file / approval testing for stable serialized output | `Testing` |
| Test-specific selectors (e.g., `data-testid`) over CSS selectors for E2E; Page Object or equivalent abstraction | `Testing` |
| No hard-coded waits; rely on auto-retrying assertions (per Cypress and Playwright best-practice guidance) | `Testing` |
| E2E flows exercise the real UI; API shortcuts only for setup | `Testing` |
| Console-error gate: unexpected console errors fail the run | `Testing` |
| Feature-flag on and off states both covered | `Testing` |
| Visual regression testing with reviewed baselines | `Testing` |
| Implementation compared with the design at each supported breakpoint, theme, and state before review; screenshots captured as evidence | `Testing` · `UX` |
| Cross-browser and device matrix for E2E; real-device or emulator matrix for mobile | `Testing` |
| Exploratory testing complements scripted tests | `Testing` |
| Usability testing with representative users for significant UX changes | `Testing` · `UX` |
| Chaos engineering and fault injection for resilience paths | `Testing` |
| No production data in test fixtures; synthetic or anonymized data only | `Testing` · `Privacy` |
| Failure classification: code bug / test bug / setup bug / transient, with flaky tests reclassified as real bugs on recurrence | `Process` |
| Flaky-test quarantine with owner and expiry; test tagging (`@smoke`, `@slow`) for tiered runs | `Process` |
| Coverage thresholds as a floor, not a target; branch coverage over line coverage | `Quality` |
| Both allow and deny paths tested for every permission or auth boundary, including cross-tenant and other-user object access | `Security` |
| Automated accessibility testing (e.g., axe-core) in unit and E2E suites; manual screen-reader pass for new interactive flows | `Accessibility` |
| Load testing with thresholds; performance regression tests in CI against the budgets from Plan | `Performance` |
| LLM evals as first-class tests run on every prompt or model change | `AI` · `Testing` |
| Golden datasets with semantic or rubric-based assertions; LLM-as-judge calibrated against human labels | `AI` · `Testing` |
| Handle non-determinism with temperature 0, multiple samples, and threshold-based pass rates | `AI` · `Testing` |
| Agent trajectory evals (tool calls, order, side effects), not only final output | `AI` · `Testing` |
| Red-teaming and adversarial prompt suites for injection and jailbreak resistance | `AI` · `Security` |
| AI-generated test cases reviewed for falsifiability before merge | `AI` · `Testing` |
| Cost and latency assertions per eval case; model and prompt version recorded in test metadata | `AI` · `Performance` |
