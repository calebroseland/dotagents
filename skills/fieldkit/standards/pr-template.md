# PR Template

The default pull request description. Commit it as `.github/pull_request_template.md` (or the host's equivalent) when bootstrapping a new repository. When a repository has no template of its own, use it for the PR body. A repository's own template always wins.

## Rules

- **Summary** is the short and sweet what and why: at most two sentences in one paragraph, under 300 characters. Both the what and the why are required. Lead with the outcome for the reader, not the list of files.
- **Details** is collapsible and holds the detailed what and how: notable implementation choices, claim IDs (or the traceability table in Assure), risks and rollout, and deferrals and skips. Omit it when the summary covers everything.
- **Testing plan** is the short what and why of the testing, under the same limit as the summary: what is checked and why that check fits this change.
- **Full test plan** is collapsible and holds the precise instructions: steps, environments, expected results, and actual results. Omit it when the testing plan covers everything.
- **Links** names the tracking ticket first, then related PRs, ADRs, specs, and the standards the change applies. Write "None" rather than deleting the section.
- **Screenshots** show before and after for each changed surface, across themes and key breakpoints (§6.1), as uploaded images that render in the PR (`gh pr create --attach`, per `process/6-integrate.md` §6.2 step 5). A local path, "captured locally", or a promise to attach later does not count: "captured locally" is an excuse and is not acceptable. Write "N/A, no UI change" only when nothing visible changed.
- **Release note** is one or two sentences for users, in their terms, or "None" for changes with no user-facing effect. It feeds the changelog and release communication (§6.3).
- Delete the HTML comments before submitting.

## Template

```markdown
### Summary

<!-- Required: what changed and why. At most 2 sentences in one paragraph, under 300 characters. Lead with the outcome. -->

<details>
<summary>Details</summary>

<!-- Optional. The detailed what and how: notable choices, evidence, risks and rollout, deferrals. Delete this block if unused. -->

</details>

### Testing plan

<!-- Required: what is checked and why that check fits. At most 2 sentences in one paragraph, under 300 characters. -->

<details>
<summary>Full test plan</summary>

<!-- Optional. Precise instructions: steps, environments, expected and actual results. Delete this block if unused. -->

</details>

### Links

<!-- Tickets and issues, related PRs, ADRs and specs, standards applied. "None" if none. -->

- Closes #

### Screenshots

<!-- Before and after for each changed surface. "N/A, no UI change" if nothing visible changed. -->

| Before | After |
|---|---|
|  |  |

### Release note

<!-- One or two sentences for users, or "None". -->
```
