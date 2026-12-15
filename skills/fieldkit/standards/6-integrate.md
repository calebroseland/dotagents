# 6. Integrate

Tags are defined in `standards/index.md`; acronyms in `standards/glossary.md`.

Take the change from branch to production. It is done when observed working in production, not when merged.

## 6.1 Submit

Prepare the change for review.

| Standard / Practice | Tags |
|---|---|
| Conventional Commits for every commit message; header ≤ 50 chars, imperative mood | `Process` |
| Keep a Changelog 1.1.0 format; changelog entry drafted with the change | `Process` · `Docs` |
| Never rewrite public history; revert over reset once a PR is open; local rebase acceptable pre-PR | `Process` |
| No force push, no hook bypass, no blanket staging; stage files by name | `Process` |
| Honor the repo's PR template; without one, use `standards/pr-template.md` (summary, details, testing plan, full test plan, links, screenshots, release note) | `Process` |
| Before-and-after screenshots or recordings for each changed surface, across themes and key breakpoints, attached to the PR as uploaded images (e.g., `gh pr create --attach`), never left local | `UX` · `Process` |
| Developer Certificate of Origin (DCO, `Signed-off-by`) or CLA where required; `Co-authored-by` trailer convention | `Process` |
| Final fast-check pass (format, lint, typecheck, unit tests, codegen) before committing | `Quality` |
| AI-drafted PR descriptions reviewed and edited by the author; organization policy on AI attribution in commits followed consistently | `AI` · `Process` |

## 6.2 Deliver

Merge through the protected path and produce a versioned, signed, reproducible artifact.

| Standard / Practice | Tags |
|---|---|
| Trunk-based development with short-lived branches; GitHub Flow / GitLab Flow as documented alternatives | `Process` |
| Branch protection: required status checks, required reviews, linear history, merge queue; squash-merge or rebase-merge policy stated per repo | `Process` |
| Automated version bumping from commit history under the scheme chosen in Init | `Process` |
| API reference regenerated from the contract on merge; docs versioned alongside code | `Docs` |
| CI: fail fast, dependency caching, matrix builds, ephemeral preview environments per PR | `Operations` |
| Immutable, versioned build artifacts; Twelve-Factor build/release/run separation | `Operations` |
| Artifact retention policy: how long builds, images, and test reports are kept | `Operations` |
| Migration execution order relative to deploy defined and automated (expand before deploy, contract after) | `Operations` · `Data` |
| Container images tagged by digest and semantic version, scanned before push | `Security` |
| Signed release tags and artifacts; SBOM and provenance attached to each build | `Security` |

## 6.3 Launch

Release progressively, with rollback rehearsed.

| Standard / Practice | Tags |
|---|---|
| Go/no-go checklist: tests green, flags set, monitoring in place, rollback verified, stakeholders informed | `Process` |
| Ticket transitioned, fix version set, PR linked to the tracking issue | `Process` |
| Backport evaluation: bug fixes cherry-picked to all still-supported release branches | `Process` |
| Communication plan: release notes, changelog, status page, in-app announcements, maintenance windows where needed | `Product` · `Docs` |
| Mobile store submission: review guidelines, phased rollout, staged percentage, forced-update policy | `Process` |
| Infrastructure as Code and GitOps for environment changes | `Operations` |
| Progressive delivery: blue/green, canary, rolling deploys; deploy decoupled from release via feature flags | `Operations` |
| Feature-flag ramp executed per the plan (0% → small cohort → 50% → 100%) with metrics checked at each step | `Operations` |
| Post-deploy smoke tests against the live environment before widening rollout | `Testing` · `Operations` |
| Rollback plan rehearsed before rollout; explicit rollback thresholds | `Operations` |
| CDN and cache invalidation coordinated with the deploy; clients on a stale bundle detect the new release and reload or degrade gracefully | `Operations` |
| Security releases: coordinated disclosure with embargo timing; backports land simultaneously across supported branches | `Security` |
| Vulnerability details, exploit payloads, and vulnerability-class names kept out of public branches, commits, tests, and PRs before disclosure | `Security` |
| CVE assigned through a CNA and scored with CVSS v4.0; advisory published (e.g., GHSA); VEX statements for affected / not-affected status | `Security` |
| Prompt and model configuration shipped behind flags so they can be rolled back independently of code | `AI` · `Operations` |
| Model version, prompt version, and eval baseline recorded in the release manifest | `AI` · `Operations` |
| Kill switch for AI features independent of the main deploy; provider fallback tested | `AI` · `Operations` |

## 6.4 Operate

Run the change in production against its objectives.

| Standard / Practice | Tags |
|---|---|
| Definition of Done verified: docs, tests, monitoring, and cleanup complete before closing the ticket | `Process` |
| Documented support policy: LTS branches, backport labels, hotfix flow, end-of-life dates | `Process` |
| Deprecation policy with migration guides and `Sunset` / `Deprecation` headers on retired APIs | `Process` |
| Feature flag cleanup scheduled once rollout reaches 100% | `Process` |
| Patching and dependency-update cadence defined; security patches on an SLA | `Process` · `Security` |
| Incident response: severity levels, response and resolution SLAs, on-call rotation, escalation paths | `Operations` |
| Post-release monitoring against SLOs; alerting on error rate, latency, and saturation | `Operations` |
| Error tracking with grouping and ownership; synthetic monitoring of critical user journeys | `Operations` |
| Cost monitoring and budgets (FinOps) for infrastructure and per-request AI spend | `Operations` · `Performance` |
| Backup and restore drills on a schedule; RTO and RPO verified | `Operations` · `Data` |
| Database health watched: slow-query log, index usage and bloat, connection saturation, storage growth | `Operations` · `Data` |
| Secrets, keys, and TLS certificates rotated on a schedule and on suspected exposure; expiry monitored and alerted | `Security` · `Operations` |
| Log and audit-trail retention and access controls aligned with data classification | `Operations` · `Privacy` |
| Data-subject requests (access, export, correction, deletion) fulfilled within regulatory deadlines, including backups and downstream processors | `Privacy` |
| Analytics and telemetry review to confirm the feature is used as intended | `Product` |
| UX outcome measured against the Intake targets (task success, SUS, HEART signals); usability issues from support and feedback routed to Intake | `UX` · `Product` |
| User feedback loop: support tickets, in-app feedback, and feature requests routed back to Intake | `Product` |
| QA test steps derived from acceptance criteria plus discovered edge cases, run against the live environment | `Testing` |
| Coordinated vulnerability disclosure per ISO/IEC 29147 and ISO/IEC 30111; security policy and `security.txt` maintained | `Security` |
| Production monitoring for model drift, refusal rate, latency, token cost, and user feedback signals | `AI` · `Operations` |
| Model deprecation calendar tracked; upgrade evals scheduled before provider sunsets | `AI` · `Process` |
| AI-assisted incident triage and log analysis, with conclusions verified before action | `AI` · `Operations` |

## 6.5 Reflect

Feed what the cycle taught into the next Intake.

| Standard / Practice | Tags |
|---|---|
| Blameless postmortems for incidents (SRE practice); action items tracked to completion | `Process` |
| Team retrospective on the delivery itself: what to keep, what to change, owner per action | `Process` |
| DORA four keys tracked and reviewed: deployment frequency, lead time, change failure rate, time to restore | `Process` |
| Tech debt captured as tickets with impact and cost, not left in comments or memory | `Process` |
| Design debt recorded (inconsistencies, one-off components, guardrail exceptions); new patterns proposed to the design system; design decisions and new references added to the design context file | `UX` · `Docs` |
| Feature retirement: unused or superseded features scheduled for removal with data and flag cleanup | `Product` · `Process` |
| Runbooks, onboarding docs, and agent context files updated with what was learned | `Docs` |
| Eval datasets extended with production failure cases; prompt and guardrail changes fed back into the suite | `AI` · `Testing` |
