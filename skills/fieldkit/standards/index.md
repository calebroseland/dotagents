# Fieldkit Standards

Standards and recognized practices for full-stack software work (web, services, data, infrastructure, and mobile where it differs), organized by the six phases in `process/`. Tools and libraries appear only as examples; stack-specific choices live in `profiles/`.

A practice may appear in more than one phase when each occurrence is a separate checkpoint. For example, a threat model is drafted in Assess, diffed in Validate, and re-checked in Review.

## Tags

Each row has a primary tag and, where it clearly spans two areas, a second one.

| Tag | Covers |
|-----|--------|
| `Product` | Requirements, scoping, prioritization, success metrics, user-facing definition |
| `Process` | Team workflow, review discipline, delivery cadence, governance |
| `Architecture` | System design, API contracts, data modeling, integration patterns |
| `UX` | Interaction design, visual design, design systems, content and copy |
| `Development` | Coding conventions, language and framework practices, implementation hygiene |
| `Testing` | Test strategy, tooling, and verification techniques |
| `Quality` | Static analysis, linting, gates, maintainability metrics |
| `Security` | Threat modeling, vulnerability handling, supply chain, disclosure |
| `Privacy` | Personal data handling, regulatory compliance, data classification |
| `Accessibility` | WCAG, ARIA, inclusive UX |
| `Performance` | Latency, budgets, web vitals, load, cost efficiency |
| `Data` | Schema, migrations, identifiers, i18n data standards, lifecycle |
| `Operations` | Build, deploy, observability, release engineering, incident handling |
| `Docs` | Documentation as code, reference docs, onboarding, changelogs |
| `AI` | LLM-backed features, agents, evals, AI-assisted engineering |

## Files

Read only the file for the phase at hand.

| # | Phase | Sub-phases | File |
|---|---|---|---|
| 1 | Init | — | [`standards/1-init.md`](1-init.md) |
| 2 | Intake | 2.1 Capture, 2.2 Analyze, 2.3 Assess, 2.4 Size | [`standards/2-intake.md`](2-intake.md) |
| 3 | Plan | 3.1 Research, 3.2 Design, 3.3 Specify, 3.4 Validate | [`standards/3-plan.md`](3-plan.md) |
| 4 | Implement | 4.1 Build, 4.2 Test | [`standards/4-implement.md`](4-implement.md) |
| 5 | Inspect | 5.1 Qualify, 5.2 Review | [`standards/5-inspect.md`](5-inspect.md) |
| 6 | Integrate | 6.1 Submit, 6.2 Deliver, 6.3 Launch, 6.4 Operate, 6.5 Reflect | [`standards/6-integrate.md`](6-integrate.md) |

| File | Contents |
|---|---|
| [`standards/pr-template.md`](pr-template.md) | Default PR description for new repos and for repos without a template |
| [`standards/design.md`](design.md) | Design impact levels, principles, evaluation tools, guardrails, inspiration guidelines, fidelity ladder, spec checklist |
| [`standards/sources.md`](sources.md) | Standards bodies and references used across phases |
| [`standards/glossary.md`](glossary.md) | Acronyms and named references |
| [`profiles/`](../profiles/) | Stack-specific choices per phase |
