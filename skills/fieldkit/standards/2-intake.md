# 2. Intake

Tags are defined in `standards/index.md`; acronyms in `standards/glossary.md`.

Turn any input into a bounded problem: what is built, what is not, what could go wrong, and how big it is.

## 2.1 Capture

Collect every input the work depends on, including a reproduction for defects.

| Standard / Practice | Tags |
|---|---|
| PRD and PRFAQ as recognized product-definition artifacts; Problem / Justification / Solution as the minimum ticket context | `Product` |
| Jobs-to-be-Done framing for user-facing features | `Product` |
| ISO/IEC/IEEE 29148 requirements engineering vocabulary | `Product` |
| Every linked reference (ticket, spec, design file, prior discussion) fetched and summarized before analysis begins | `Process` |
| Severity taxonomy (Critical / High / Medium / Low) for bug triage | `Process` |
| Reproduce before fixing: a failing test written up front becomes the regression test | `Testing` |
| Design inputs collected: the project's design context file, wireframes, mockups, design-system constraints, brand and content requirements | `UX` |
| User research proportionate to uncertainty: analytics and support-ticket review, interviews, or contextual inquiry when the problem or users are not well understood (ISO 9241-210) | `UX` · `Product` |
| Regulatory scope identified where applicable (e.g., SOC 2, HIPAA, PCI DSS, GDPR, CCPA/CPRA, ePrivacy) and its constraints recorded | `Privacy` |
| Supported browser, device, and OS matrix stated (e.g., a Browserslist query or a Web Platform Baseline year) | `UX` · `Development` |
| AI-assisted triage and research to locate affected code, recent changes, and related issues, with findings verified by a human | `AI` · `Process` |

## 2.2 Analyze

Reduce inputs to criteria, metrics, and non-goals that a test or eval can decide.

| Standard / Practice | Tags |
|---|---|
| Acceptance criteria written as concrete pass/fail conditions | `Product` |
| Explicit non-goals and negative requirements | `Product` |
| INVEST criteria for user stories (Independent, Negotiable, Valuable, Estimable, Small, Testable) | `Product` |
| MoSCoW prioritization (Must / Should / Could / Won't) and MVP scoping | `Product` |
| Success metrics and KPIs defined alongside acceptance criteria, with the analytics events needed to measure them | `Product` |
| UX acceptance criteria: states covered, content approved, accessibility behavior, responsive and theme behavior; UX success measures where relevant (task success, HEART) | `UX` · `Product` |
| ISO/IEC 25010 software quality model as a non-functional requirements checklist | `Product` |
| RFC 2119 keywords (MUST / SHOULD / MAY) in technical specifications; RFC 8174 clarifies they apply only when uppercase | `Process` |
| Gherkin / BDD Given-When-Then for executable acceptance criteria | `Testing` · `Product` |
| AI-drafted specification skeletons reviewed and owned by the author | `AI` · `Process` |
| For LLM-backed features, define success as an eval set (golden inputs and expected outputs) rather than prose criteria alone | `AI` · `Product` |
| Specify non-determinism tolerance, latency and cost budgets per request, and fallback behavior when the model is unavailable | `AI` · `Product` |

## 2.3 Assess

Assess risk before choosing a solution.

| Standard / Practice | Tags |
|---|---|
| OWASP Top 10 as the lightweight threat-check lens (injection, broken auth, data exposure) | `Security` |
| Threat modeling with STRIDE and data-flow diagrams (medium per `standards/3-plan.md` §3.2) for any feature touching auth, personal data, or money | `Security` |
| CVE identifiers, CVSS v4.0 scores, EPSS, and CWE identifiers as the security classification vocabulary | `Security` |
| Accessibility considered during requirements, not only at review | `Accessibility` |
| Performance and reliability expectations (latency, throughput, availability target, dataset size and growth) captured as requirements | `Performance` |
| Privacy by design: data minimization, retention, lawful basis, and consent requirements for cookies and analytics asked at intake | `Privacy` |
| Data classification (public / internal / confidential / restricted) assigned to new data the feature handles, with PII and PHI flagged explicitly | `Privacy` |
| Adjacent-feature and migration impact: what existing workflows, data, or integrations could break | `Architecture` |
| OWASP Top 10 for LLM Applications (prompt injection, insecure output handling, data leakage) added to the threat check | `AI` · `Security` |
| NIST AI Risk Management Framework, ISO/IEC 42001, and EU AI Act risk tiers for classifying AI features | `AI` · `Process` |

## 2.4 Size

Estimate scope and confirm readiness. Size sets how deep later phases go, never whether they run.

| Standard / Practice | Tags |
|---|---|
| T-shirt sizing (XS through XL) for scope estimation | `Process` |
| Design impact classified D0–D3 (none, existing pattern, new pattern, new surface or direction) alongside size; it sets design depth independently of engineering size (see `standards/design.md`) | `UX` · `Process` |
| Story points with relative estimation (Fibonacci scale) as an alternative to T-shirt sizes | `Process` |
| Definition of Ready as the team-level entry criterion before work starts | `Process` |
| Stakeholder sign-off recorded for medium and larger scope before design begins | `Process` |
| Scope determines depth of each downstream phase, never whether a phase runs (see depth table below) | `Process` |

Depth by size. Each row adds to the one above it.

| Size | Typical change | Intake | Plan | Inspect | Integrate |
|---|---|---|---|---|---|
| XS | Copy, config, or one-line fix | Problem statement; reproduction for defects | Follow the nearest existing pattern; no written plan | Automated gates; one reviewer | Single commit; normal deploy |
| S | One component, endpoint, or query | Acceptance criteria | Short plan in the ticket or PR description; test cases listed | Review dimensions the change touches | Flag if user-facing |
| M | Feature spanning several modules or layers | Non-goals; threat check; success metric; stakeholder sign-off | Written plan with contracts, test plan, and rollout order; plan review | Full review across touched dimensions | Flag ramp with monitoring |
| L | New surface, schema change, or cross-service change | STRIDE threat model with data-flow diagram | Design doc with ADRs and alternatives; prototype of the riskiest part | Specialist review (security, accessibility, data, performance) | Staged rollout; rollback rehearsed |
| XL | Multi-team initiative or new system | PRD or PRFAQ; KPIs and analytics plan | Decomposed into independently shippable L-or-smaller deliverables | Per deliverable, plus an end-to-end review | Communication plan; go/no-go meeting |
