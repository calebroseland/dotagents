---
name: onepager
description: Turn a spec or plan into a printable one-page PDF for any reader, with an executive summary, the problem, what gets delivered, the value it brings, scope, timeline, risks, and the decisions needed. Companion to fieldkit; reads a fieldkit work item (state.md, spec.md, plan.md, brief.md), any spec or plan file, or the task and plan in the current conversation. Use when someone asks for a one-pager, executive summary, brief, or printable summary of a spec, plan, or proposal.
---

# One-pager

A one-pager tells a reader who will never open the spec what it delivers, why it is worth doing, and what is needed from them. It is a printable PDF of at most one page, written so anyone can follow it, and every statement traces to the source. One page is a ceiling, not a target: a small change gets a quarter page.

## Files

Paths are relative to this skill's directory.

| File | Role |
|---|---|
| `template.html` | The page: layout, print styles, and every section with its writing rule |
| `scripts/render.sh` | Prints the HTML to PDF and a PNG preview; fails if the PDF is not one page |

## 1 Find the source

1. Take the source in this order: a path the user names; the fieldkit work item the user names or the current one (`.fieldkit/<id>/`); the task and plan in this conversation.
2. Read all of it: for a fieldkit item, `state.md`, then `spec.md` or `brief.md`, `plan.md`, and any evidence or findings file. A plan without its spec, or the reverse, is half the story; find the other half if it exists.
3. Note who the page is for if the user said (a manager, a client, a stakeholder group). Otherwise write for a smart reader outside the team.

## 2 Size it

Length follows the source, never the page. Pick the smallest size that carries what the reader needs:

| Source | Size | Sections |
|---|---|---|
| Small change: one criterion group, light depth, a few decisions | Quarter page | Summary, before and after, and what is needed or still unproven |
| Feature with several outcomes, scope limits, or a rollout | Half page | Add what's delivering, and scope or timeline where the source has them |
| Large or cross-team work with risks, milestones, and open decisions | Full page | Any section in the template, each earning its place |

Every section beyond the summary is optional. Add one only when it tells the reader something no other section already says.

## 3 Draft the content

Write each section in plain words, following its rule in `template.html`. The rules that apply everywhere:

- **Value first.** Lead with what changes for people, not how it is built. Each deliverable is an outcome someone notices, not a task.
- **Plain language.** No acronyms, file names, tool names, or internal IDs unless the reader already uses them. Replace each term with what it does ("a backup copy of the site", not "the GitHub Pages build"). Short sentences, active voice.
- **Value is concrete.** State the measure: a number, a time, a before and after. Take it from the spec's criteria, success metric, or evidence. When the source has no measure, say what improves in words and do not invent a figure.
- **Traceable.** Every claim, number, and date comes from the source. Nothing new is promised. A gap stays a gap: write "To be decided" or "Not yet estimated" rather than filling it.
- **Honest status.** Say where the work stands (proposed, approved, in progress, done, paused, closed) and what is unproven. Name open decisions as asks of the reader when they are the reader's to make.
- **Say it once.** Each fact appears in one place. The summary states the value; later sections add detail, never restate it. A problem paragraph that repeats the before column, or tiles that repeat the summary's numbers, go.
- **No filler.** No generic benefits, no padded risks, no milestones the source does not have, no "nothing to decide" box. An empty section is deleted, not written around.
- **At most one page.** Keep each section to its stated limit. Cut words before shrinking type; body text never drops below 9pt.

## 4 Lay it out

1. Copy `template.html` to the output folder as `onepager.html`, delete every section the size leaves out, and fill the `{{…}}` placeholders that remain.
2. Add the optional picture only when one shape explains the change faster than words, such as before and after or a simple flow. Draw it as inline SVG using the page's colors, at most five labeled boxes, in plain words. Delete the figure otherwise.
3. Output folder: the fieldkit work directory for a fieldkit item, the source file's folder for a file, and otherwise `.fieldkit/<yyyymmdd>-<slug>/` per the user's artifact rules. Never only a temp directory.

## 5 Render and check

1. Run `scripts/render.sh <folder>/onepager.html`. It writes `onepager.pdf` and `onepager.png` beside it and prints the page count.
2. If it reports more than one page, cut words and render again. Do not hand over a two-page PDF.
3. Look at the PNG. Check that nothing is clipped or overlapping and the hierarchy reads top to bottom. Space left at the bottom of a short page stays empty.
4. Re-read the page against the source: each number and date matches, nothing promised is missing from the source, and status and open decisions are current.
5. Read it once more for repetition: strike any sentence that restates another, and any section a reader would skip.
6. Report the PDF path, the source it was built from, and any gap left as "To be decided".

Rendering needs a Chromium-based browser. The script finds Google Chrome, Chromium, Edge, or Playwright's browser; set `ONEPAGER_BROWSER` to a binary path to choose one.
