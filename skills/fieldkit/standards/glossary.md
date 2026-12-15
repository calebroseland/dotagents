# Glossary

Acronyms, initialisms, mnemonics, and named references used above.

| Term | Expansion | Description |
|---|---|---|
| A2A | Agent2Agent | Open protocol for interoperability between AI agents from different vendors. |
| AA | WCAG Level AA | The middle WCAG conformance level, the usual legal and contractual accessibility target. |
| ADR | Architecture Decision Record | Short document capturing one architectural decision, its context, and its consequences. |
| AIP | API Improvement Proposals | Google's numbered design guidance for resource-oriented APIs. |
| APG | ARIA Authoring Practices Guide | W3C guide with reference patterns for building accessible custom widgets. |
| ARIA | Accessible Rich Internet Applications | W3C spec of attributes that expose roles, states, and properties to assistive technology. |
| ASVS | Application Security Verification Standard | OWASP framework of security requirements and verification levels for applications. |
| AsyncAPI | AsyncAPI Specification | Machine-readable description format for event-driven and message-based APIs. |
| Baseline | Web Platform Baseline | WebDX Community Group label marking which web features are interoperable across major browsers, by year. |
| BCP 47 | IETF Best Current Practice 47 | Standard for language tags such as `en-US` or `pt-BR`. |
| BDD | Behavior-Driven Development | Specifying behavior in business-readable Given-When-Then scenarios that double as tests. |
| BOLA | Broken Object Level Authorization | Top OWASP API risk: a caller reaches another user's object by changing its identifier. |
| C4 | Context, Containers, Components, Code | Four-level model for architecture diagrams at increasing zoom. |
| CalVer | Calendar Versioning | Version scheme based on release date rather than semantic compatibility. |
| CAP / PACELC | Consistency, Availability, Partition tolerance / Partition-Else-Latency-Consistency | Theorems describing unavoidable trade-offs in distributed data systems. |
| CCPA / CPRA | California Consumer Privacy Act / California Privacy Rights Act | California law granting consumers rights over their personal data, as amended and expanded by the CPRA. |
| CI | Continuous Integration | Automatically building and testing every change as it lands. |
| CISA | Cybersecurity and Infrastructure Security Agency | US agency behind the Secure by Design principles for software makers. |
| CLA | Contributor License Agreement | Legal agreement granting a project rights to a contributor's work. |
| CLDR | Common Locale Data Repository | Unicode project supplying locale data for formatting dates, numbers, and names. |
| CloudEvents | CloudEvents Specification | CNCF spec for describing event data in a common envelope. |
| CLS / LCP / INP | Cumulative Layout Shift / Largest Contentful Paint / Interaction to Next Paint | The three Core Web Vitals measuring visual stability, load speed, and responsiveness. |
| CNA | CVE Numbering Authority | Organization authorized to assign CVE identifiers. |
| CNCF | Cloud Native Computing Foundation | Foundation hosting projects such as Kubernetes, OpenTelemetry, and OpenFeature. |
| CORS | Cross-Origin Resource Sharing | Browser mechanism controlling which origins may read a response. |
| CQRS | Command Query Responsibility Segregation | Pattern separating write models from read models. |
| CSP | Content Security Policy | HTTP header restricting the sources from which a page may load resources. |
| CSRF | Cross-Site Request Forgery | Attack that makes a victim's browser send an authenticated state-changing request. |
| CVE / CVSS / CWE | Common Vulnerabilities and Exposures / Common Vulnerability Scoring System / Common Weakness Enumeration | Identifier registry, severity scoring system, and weakness taxonomy for security issues. |
| CycloneDX | CycloneDX | OWASP-originated SBOM format, standardized as ECMA-424. |
| DAST / SAST / SCA | Dynamic / Static Application Security Testing / Software Composition Analysis | Testing a running app, analyzing source code, and scanning dependencies for vulnerabilities. |
| DCO | Developer Certificate of Origin | Lightweight attestation, via a `Signed-off-by` trailer, that a contributor has the right to submit the code. |
| D0–D3 | Design impact levels | Classification of a change's user-facing impact, from none to a new surface or visual direction; defined in `standards/design.md`. |
| Deceptive pattern | Deceptive design pattern (dark pattern) | Interface design that steers users into choices against their interest, such as confirmshaming or obstructed cancellation. |
| DDD | Domain-Driven Design | Approach that models software around the business domain and its language. |
| DDL | Data Definition Language | SQL statements that change schema, such as `CREATE` and `ALTER`. |
| DMARC / DKIM / SPF | Domain-based Message Authentication, Reporting and Conformance / DomainKeys Identified Mail / Sender Policy Framework | Email authentication standards that prove a message's sending domain and govern deliverability. |
| Double Diamond | Double Diamond design process | Design Council model alternating divergent and convergent thinking: discover, define, develop, deliver. |
| DoR / DoD | Definition of Ready / Definition of Done | Team-agreed entry and exit criteria for a unit of work. |
| DORA | DevOps Research and Assessment | Research program defining four delivery-performance metrics. |
| DRY / KISS / YAGNI | Don't Repeat Yourself / Keep It Simple / You Aren't Gonna Need It | Three simplicity maxims: avoid duplication, avoid complexity, avoid speculative features. |
| DTCG | Design Tokens Community Group | W3C community group defining an interchange format for design tokens. |
| E2E | End-to-End | Tests that drive the full system through its real interface. |
| E.164 | ITU-T Recommendation E.164 | International phone number format, e.g. `+14155550100`. |
| ECMA / TC39 | Ecma International / Technical Committee 39 | Standards body and its committee that maintain ECMAScript (JavaScript). |
| EN 301 549 | European Standard 301 549 | EU accessibility requirements for ICT products and services. |
| ePrivacy | EU ePrivacy Directive | EU rule requiring consent for non-essential cookies and similar device storage. |
| EPSS | Exploit Prediction Scoring System | Probability estimate that a vulnerability will be exploited in the wild. |
| ETag | Entity Tag | HTTP response header identifying a resource version for caching and conditional requests. |
| FinOps | Cloud Financial Operations | Discipline of managing cloud and usage-based spend as an engineering concern. |
| F0–F4 | Fidelity levels | Ladder of design artifact fidelity from written description to coded prototype; defined in `standards/design.md`. |
| FIRST | Fast, Independent, Repeatable, Self-validating, Timely | Properties of a good unit test. |
| GDPR | General Data Protection Regulation | EU regulation governing personal data processing and data-subject rights. |
| GHSA | GitHub Security Advisory | GitHub's advisory database and identifier scheme for vulnerabilities. |
| GitOps | GitOps | Operating infrastructure by declaring desired state in git and reconciling automatically. |
| GPG / SSH signing | GNU Privacy Guard / Secure Shell | Two key types git accepts for cryptographically signing commits and tags. |
| GraphQL | GraphQL | Query language and runtime for APIs where clients specify the shape of the response. |
| gRPC | gRPC Remote Procedure Call | High-performance RPC framework using Protocol Buffers over HTTP/2. |
| HCD | Human-Centred Design | Design approach grounded in users' needs and context, standardized in ISO 9241-210. |
| HEART | Happiness, Engagement, Adoption, Retention, Task success | Google framework for choosing user-experience metrics. |
| HIG | Human Interface Guidelines | Apple's platform design guidance for iOS, macOS, and related platforms. |
| HIPAA | Health Insurance Portability and Accountability Act | US law governing protected health information. |
| HMAC | Hash-based Message Authentication Code | Keyed hash used to verify message integrity and authenticity, e.g. webhook signatures. |
| HSTS | HTTP Strict Transport Security | Header instructing browsers to use HTTPS only for a host. |
| i18n / l10n | Internationalization / Localization | Building software to support locales, and adapting it to a specific one. |
| IA | Information Architecture | Structure, navigation, and labeling of content so users can find and understand it. |
| IaC | Infrastructure as Code | Managing infrastructure through versioned, declarative configuration. |
| IANA | Internet Assigned Numbers Authority | Registry for protocol parameters, media types, and the tz database. |
| ICU | International Components for Unicode | Library and standards for Unicode text handling and message formatting. |
| IETF / RFC | Internet Engineering Task Force / Request for Comments | Body that standardizes internet protocols, and its numbered specification series. |
| INVEST | Independent, Negotiable, Valuable, Estimable, Small, Testable | Checklist for well-formed user stories. |
| ISMS | Information Security Management System | The organizational security program defined by ISO/IEC 27001. |
| ISO / IEC / IEEE | International Organization for Standardization / International Electrotechnical Commission / Institute of Electrical and Electronics Engineers | Standards bodies that jointly publish many software engineering standards. |
| ISO 3166 / ISO 4217 | Country codes / Currency codes | Standard codes such as `US` and `USD`. |
| JTBD | Jobs-to-be-Done | Framing product work around the progress a user is trying to make in a situation. |
| JWT | JSON Web Token | Compact, signed token format for carrying claims between parties. |
| KPI | Key Performance Indicator | Measurable value used to judge whether a feature or team meets its goal. |
| LLM | Large Language Model | Neural network trained on text that generates or classifies language. |
| LTS | Long-Term Support | Release line maintained with fixes for an extended period. |
| MCP | Model Context Protocol | Open protocol for connecting AI models and agents to tools and data sources. |
| MessageFormat | ICU MessageFormat / MessageFormat 2 | Syntax for translatable strings with plurals, gender, and placeholders. |
| MITRE ATLAS | Adversarial Threat Landscape for AI Systems | Knowledge base of attack techniques against machine-learning systems. |
| ML | Machine Learning | Systems that learn behavior from data rather than explicit rules. |
| MoSCoW | Must, Should, Could, Won't | Four-bucket prioritization scheme. |
| MVP | Minimum Viable Product | Smallest release that delivers the core value and enables learning. |
| N+1 | N+1 query problem | Issuing one query per item of a list instead of one query for the whole list. |
| NIST | National Institute of Standards and Technology | US agency publishing security and AI risk frameworks. |
| OAuth / OIDC | Open Authorization / OpenID Connect | Delegated authorization framework, and the identity layer built on it. |
| OCI | Open Container Initiative | Standards for container image format and runtime. |
| Open Graph | Open Graph protocol | Page metadata that controls how links render when shared. |
| OpenAPI | OpenAPI Specification | Machine-readable description format for REST APIs. |
| OpenFeature | OpenFeature | CNCF specification for vendor-neutral feature flag evaluation. |
| OpenSSF | Open Source Security Foundation | Foundation behind SLSA, Scorecard, and Sigstore. |
| OTel | OpenTelemetry | CNCF standard for traces, metrics, and logs instrumentation. |
| OWASP | Open Worldwide Application Security Project | Nonprofit publishing application security standards and guidance. |
| PCI DSS | Payment Card Industry Data Security Standard | Security requirements for systems handling cardholder data. |
| p50 / p95 / p99 | Percentiles | Latency below which 50, 95, or 99 percent of requests complete. |
| PEP 8 | Python Enhancement Proposal 8 | The Python style guide. |
| PII / PHI | Personally Identifiable Information / Protected Health Information | Data that identifies a person, and health data regulated under HIPAA. |
| PKCE | Proof Key for Code Exchange | OAuth extension protecting the authorization code flow for public clients. |
| PR | Pull Request | Proposed change submitted for review and merge. |
| PRD / PRFAQ | Product Requirements Document / Press Release and FAQ | Two product-definition formats; PRFAQ works backwards from the launch announcement. |
| QA | Quality Assurance | Activities that verify a product meets its requirements. |
| RAG | Retrieval-Augmented Generation | Supplying retrieved documents to a model at inference time to ground its output. |
| RBAC / ABAC / ReBAC | Role- / Attribute- / Relationship-Based Access Control | Authorization models granting access by role, by attribute rules, or by relationships between subjects and objects. |
| RED / USE | Rate, Errors, Duration / Utilization, Saturation, Errors | Two monitoring method checklists, for services and for resources respectively. |
| REST | Representational State Transfer | Architectural style for HTTP APIs based on resources and uniform methods. |
| RLS | Row-Level Security | Database-enforced policy restricting which rows a session may read or write. |
| RPO / RTO | Recovery Point Objective / Recovery Time Objective | Maximum tolerable data loss and downtime after an incident. |
| RTL | Right-to-Left | Text direction for languages such as Arabic and Hebrew; a layout concern. |
| SAMM | Software Assurance Maturity Model | OWASP model for measuring and improving a security program. |
| SBOM | Software Bill of Materials | Machine-readable inventory of the components in a build. |
| Schema.org | Schema.org vocabulary | Shared vocabulary for structured data that search engines read from pages. |
| Section 508 | Section 508 of the US Rehabilitation Act | US federal accessibility requirement for ICT. |
| SemVer | Semantic Versioning | MAJOR.MINOR.PATCH scheme where each part signals a compatibility promise. |
| SLA / SLO / SLI | Service Level Agreement / Objective / Indicator | External promise, internal target, and the measured metric behind them. |
| SLSA | Supply-chain Levels for Software Artifacts | Framework of graded requirements for build integrity and provenance. |
| SOC 2 | System and Organization Controls 2 | Audit report on security, availability, and privacy controls. |
| SOLID | Single responsibility, Open-closed, Liskov substitution, Interface segregation, Dependency inversion | Five object-oriented design principles. |
| SPDX | Software Package Data Exchange | License-identifier and SBOM standard, published as ISO/IEC 5962. |
| SRE | Site Reliability Engineering | Google-originated discipline applying software engineering to operations. |
| SRI | Subresource Integrity | Browser check that a fetched script or stylesheet matches an expected hash. |
| SSDF | Secure Software Development Framework | NIST SP 800-218 set of secure development practices. |
| SSE | Server-Sent Events | One-way HTTP streaming from server to browser. |
| SSR / SSG | Server-Side Rendering / Static Site Generation | Rendering pages on the server per request, or ahead of time at build. |
| SSRF | Server-Side Request Forgery | Attack that makes a server fetch an attacker-chosen URL, often an internal one. |
| SUS | System Usability Scale | Ten-item questionnaire giving a 0–100 usability score. |
| STRIDE | Spoofing, Tampering, Repudiation, Information disclosure, Denial of service, Elevation of privilege | Threat-modeling checklist of attack categories. |
| TDD | Test-Driven Development | Writing a failing test before the code that makes it pass. |
| Twelve-Factor | The Twelve-Factor App | Methodology of twelve principles for building portable, cloud-ready services. |
| ULID / UUIDv7 | Universally Unique Lexicographically Sortable Identifier / UUID version 7 | Time-ordered unique identifiers that sort by creation time. |
| UTF-8 | Unicode Transformation Format, 8-bit | The dominant Unicode encoding, defined in RFC 3629. |
| VEX | Vulnerability Exploitability eXchange | Statement of whether a product is actually affected by a known vulnerability. |
| W3C / WHATWG | World Wide Web Consortium / Web Hypertext Application Technology Working Group | Bodies that maintain web platform specifications. |
| WCAG | Web Content Accessibility Guidelines | W3C accessibility standard with levels A, AA, and AAA. |
| WebAuthn / FIDO2 / Passkey | Web Authentication API / FIDO2 / Passkey | Public-key authentication standards; a passkey is a synced or device-bound WebAuthn credential. |
| WebSocket | WebSocket Protocol | Bidirectional persistent connection over HTTP, defined in RFC 6455. |
| WSTG | Web Security Testing Guide | OWASP's methodology for testing web application security. |
| XSS | Cross-Site Scripting | Injection of attacker script into pages other users load. |
| Zanzibar | Google Zanzibar | Google's relationship-based authorization system; the reference design for ReBAC services. |
