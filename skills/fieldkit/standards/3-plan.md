# 3. Plan

Tags are defined in `standards/index.md`; acronyms in `standards/glossary.md`.

Design, specify, and challenge the solution until implementation is execution rather than discovery.

## 3.1 Research

Establish what exists: prior art, candidate dependencies, and risky unknowns.

| Standard / Practice | Tags |
|---|---|
| Locate similar existing features and the patterns they follow before designing anything new | `Process` |
| Inspiration pass at D2+ per the inspiration guidelines in `standards/design.md`, with each reference's source, borrowed element, and license recorded | `UX` |
| Heuristic review of the current experience before redesigning it, so the change targets observed problems | `UX` |
| Prototype the riskiest part of competing approaches before committing | `Process` |
| YAGNI / over-engineering check and simplest-viable-approach challenge | `Architecture` |
| Principle of least astonishment; consistency with existing patterns over local optimization | `Architecture` |
| Dependency selection criteria: license, maintenance activity, security history, bundle or binary cost, alternatives already in the tree | `Architecture` |
| AI-assisted codebase exploration and pattern discovery, with cited file references verified by a human | `AI` · `Process` |

## 3.2 Design

Shape the system, interfaces, data, and experience, recording each trade-off.

| Standard / Practice | Tags |
|---|---|
| C4 model (Context, Container, Component, Code) for architecture diagrams | `Architecture` |
| Sequence diagrams for multi-step or multi-service flows | `Architecture` |
| Published diagrams (articles, docs sites, decks) as draw.io SVG, `<name>.drawio.svg`, with the model embedded; agents edit through the draw.io CLI (`drawio -x`, re-export with `-e`), never the rendered SVG | `Architecture` · `Docs` |
| Docs and collaboration diagrams in a medium the team edits together: Mermaid or Structurizr DSL as code beside the text, Excalidraw (`<name>.excalidraw.svg`, scene embedded) for whiteboarding; agents edit code as text and hand Excalidraw edits to a person | `Architecture` · `Docs` |
| SOLID, DRY, KISS, separation of concerns; Hexagonal / Clean / Onion architecture for dependency direction | `Architecture` |
| Domain-Driven Design vocabulary: bounded contexts, aggregates, ubiquitous language | `Architecture` |
| Twelve-Factor App for service design (stateless processes, backing services, disposability) | `Architecture` |
| REST constraints and Richardson Maturity Model; resource naming and HTTP method semantics per RFC 9110 | `Architecture` |
| API style guide adopted for naming, field casing, filtering, sorting, and error shape (e.g., Google AIP, Microsoft REST API Guidelines, Zalando RESTful API Guidelines) | `Architecture` |
| Caching layers (CDN/edge, HTTP per RFC 9111 with `Cache-Control` / `ETag` / conditional requests, application, database) each with explicit TTL, invalidation path, and stampede protection | `Architecture` · `Performance` |
| Problem Details for HTTP APIs (RFC 9457, replaces RFC 7807) for error responses | `Architecture` |
| JSON (RFC 8259), JSON Patch (RFC 6902), JSON Merge Patch (RFC 7396), JSON Schema 2020-12 | `Architecture` |
| API description formats: OpenAPI 3.1+ for REST, GraphQL specification, gRPC with Protocol Buffers, AsyncAPI for event-driven APIs, CloudEvents for event envelopes | `Architecture` |
| Cursor-based pagination, idempotency keys for unsafe operations, `Retry-After` and IETF RateLimit header fields | `Architecture` |
| API versioning and deprecation strategy: `Sunset` (RFC 8594) and `Deprecation` (RFC 9745) headers | `Architecture` |
| Real-time: WebSocket (RFC 6455), Server-Sent Events, Standard Webhooks spec with HMAC signatures | `Architecture` |
| Resilience patterns: timeouts, retries with exponential backoff and jitter, circuit breaker, bulkhead, backpressure, graceful degradation | `Architecture` |
| Failure-mode analysis: for each dependency, what happens when it is slow, down, or returns garbage | `Architecture` |
| Data patterns: transactional outbox, saga, CQRS, event sourcing; CAP/PACELC trade-offs made explicit | `Architecture` |
| Asynchronous work: queues with at-least-once delivery, idempotent consumers, dead-letter queues, visibility timeouts; scheduled jobs guarded against overlapping runs | `Architecture` |
| File handling: direct-to-storage uploads via pre-signed URLs, size and content-type limits verified server-side, malware scanning, private-by-default storage | `Architecture` · `Security` |
| Transactional email and notifications: SPF (RFC 7208), DKIM (RFC 6376), DMARC (RFC 7489), one-click unsubscribe (RFC 8058), bounce and complaint handling | `Architecture` · `Operations` |
| Frontend architecture: component composition, state colocation, server vs client rendering boundaries (SSR, SSG, streaming), a dedicated data-fetching and caching layer | `Architecture` |
| Mobile architecture: offline-first data layer, background sync, platform navigation conventions, push notification handling | `Architecture` |
| Interaction design: user flows, states (empty, loading, error, success), edge cases, and responsive behavior specified before build | `UX` |
| Design direction for D2 and above: at least two distinct options, evaluated against the design principles and creative guardrails before converging (Double Diamond); the rationale cites the references that shaped it | `UX` |
| Fidelity chosen by the open question (F0 description through F4 coded prototype); the lowest fidelity that answers it, and never below F1 wireframes for D2+ surfaces | `UX` |
| Information architecture for new structures: navigation, labeling, and grouping, validated by card sort or tree test when the structure is uncertain | `UX` |
| Design spec checklist (`standards/design.md`) completed for each new or changed surface at D2+ | `UX` · `Accessibility` |
| Design-system alignment: existing components, tokens, and patterns reused before new ones are introduced | `UX` |
| Content design: microcopy, error messages, and empty-state text drafted with the design, not after | `UX` |
| Authentication: OAuth 2.0 (RFC 6749), PKCE (RFC 7636), OpenID Connect, JWT (RFC 7519) with short expiry, OAuth 2.1 draft consolidations; passkeys (WebAuthn / FIDO2) and MFA per NIST SP 800-63B; session vs token strategy chosen explicitly | `Security` |
| Authorization model chosen explicitly (RBAC, ABAC, or relationship-based per Zanzibar); deny by default; tenant isolation designed in for multi-tenant data (e.g., tenant-scoped keys, row-level security) | `Security` · `Architecture` |
| Audit trail for security-relevant and administrative actions (actor, action, target, time), append-only and separate from debug logs | `Security` · `Data` |
| Identifiers: UUIDv7 / ULID (RFC 9562) for sortable IDs | `Data` |
| Value types: money as integer minor units or fixed-point decimal with an ISO 4217 code, never binary floating point; instants stored in UTC with the IANA zone kept where local-time scheduling matters | `Data` |
| Database design: normalization to 3NF unless denormalization is justified, indexes planned with query patterns, expand/contract migration plan | `Data` |
| Data lifecycle: retention periods, backup and restore strategy, archival, and deletion paths designed with the schema | `Data` |
| Infrastructure and capacity: expected load, scaling model, network boundaries, and cost estimate (FinOps) for new components | `Operations` · `Performance` |
| RAG architecture decisions (chunking, embedding model, vector store, reranking) recorded as ADRs | `AI` · `Architecture` |
| Tool/function-calling schemas defined in JSON Schema; MCP server boundaries and permissions designed explicitly | `AI` · `Architecture` |
| Structured outputs with schema validation; streaming UX planned for long generations | `AI` · `Architecture` |
| Human-in-the-loop checkpoints for high-impact agent actions; guardrail layer separate from the model | `AI` · `Security` |

## 3.3 Specify

Fix what later phases are measured against: contracts, budgets, tests, rollout, instrumentation.

| Standard / Practice | Tags |
|---|---|
| RFC-style design documents with explicit review and sign-off | `Process` |
| Version impact classified (major / minor / patch under SemVer 2.0.0) for any published library or API | `Process` |
| Backwards-compatibility review of API and schema changes, including mixed-version windows where old and new servers and stale cached clients run side by side | `Architecture` |
| API contract published first (schema or mock server) so frontend and backend can proceed in parallel | `Architecture` |
| Rollout sequencing: migration order, flag defaults, dependency deploy order, and rollback path written into the plan | `Operations` |
| Test plan weighted by the Test Pyramid, or the integration-heavy Testing Trophy for frontend: unit, integration, contract, E2E, and regression coverage planned before implementation | `Testing` |
| Performance budgets defined up front: bundle size, Core Web Vitals targets (LCP, INP, CLS), API p95 latency | `Performance` |
| SLOs and SLIs set for new or changed services, derived from the availability and latency requirements captured in Intake | `Operations` |
| Observability designed in: OpenTelemetry traces/metrics/logs, W3C Trace Context propagation, correlation IDs | `Operations` |
| Product analytics events named and specified with the feature, matching the KPIs from Intake | `Product` |
| Documentation deliverables listed in the plan: user docs, API reference, runbook, migration guide | `Docs` |
| Prompt caching, model routing (small model for cheap paths), and token/cost budgets in the design | `AI` · `Performance` |

## 3.4 Validate

Stress the plan before code exists.

| Standard / Practice | Tags |
|---|---|
| "Alternatives Considered" section with rationale; Architecture Decision Records (Nygard format) stored under `docs/adr/` | `Process` |
| Plan review with severity-tiered findings before implementation starts; bounded revision rounds | `Process` |
| Factual claims in the plan (file paths, existing behavior, API shapes) verified against the codebase | `Process` |
| Design review with UX and accessibility sign-off on flows and states before build | `UX` · `Accessibility` |
| Heuristic evaluation (Nielsen's 10, severity 0–4) and a guardrail check of the design before build; cognitive walkthrough for new flows; usability test of a prototype for D3 | `UX` |
| Design critique format: state the goal, what works, and questions tied to principles or criteria, rather than prescribing solutions | `UX` · `Process` |
| Threat model diff against the design: does it add trust boundaries, new inputs, or new data flows beyond what Assess covered | `Security` |
| Blast-radius check: files, services, tests, and docs touched; phasing that reduces risk | `Architecture` |
