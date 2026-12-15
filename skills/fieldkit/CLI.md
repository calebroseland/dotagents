# Fieldkit CLI

```text
/fieldkit <input> [--mode …] [--size …] [--design …] [--depth …] [--build …] [--stance …]
/fieldkit --resume [<work-id>]
/fieldkit --from <phase> [<work-id>]
/fieldkit --only <phase>[,<phase>...] [<work-id>]
/fieldkit --status [<work-id>]
```

Every knob is inferred when omitted; an explicit value wins, except below a risk floor, which needs the user's yes and is recorded as a skip. Sections named below are in `SKILL.md` unless another file is given.

## Parameters

- `<input>`: the work to do, as text, a ticket, a document path, or a URL.
- `<work-id>`: a work item's directory name, e.g. `20260921-sidebar-reorder`. Defaults to the latest unfinished item.
- `<phase>`: `init`, `intake`, `plan`, `implement`, `inspect`, or `integrate`.
- `--mode`: the kind of work (§ Modes).
  - `explore`: a question or spike; answers with a recommendation, code never merged.
  - `iterate`: a loose goal refined by a judge's feedback, increment by increment.
  - `deliver`: a defined outcome such as a ticket, bug, or feature; ends in a reviewed branch.
  - `assure`: regulated, formally specified, or high-risk work; ends with signed-off requirements and evidence.
- `--size`: breadth of the change (`standards/2-intake.md` §2.4).
  - `xs`: copy, config, or a one-line fix.
  - `s`: one component, endpoint, or query.
  - `m`: a feature spanning several modules or layers.
  - `l`: a new surface, schema change, or cross-service change.
  - `xl`: a multi-team initiative or new system; split into items of size L or smaller.
- `--design`: user-facing impact (`standards/design.md`).
  - `d0`: no user-facing change.
  - `d1`: an existing pattern and components, used as they are.
  - `d2`: a new pattern or component, or a meaningful change to a flow.
  - `d3`: a new surface, product area, or visual direction.
- `--depth`: planning effort and artifact weight (§ Depth and build).
  - `light`: everything in one `state.md`.
  - `standard`: `state.md`, `spec.md`, and `plan.md`.
  - `deep`: the same files plus a full claims ledger and independent reviews.
- `--build`: solution sophistication (§ Depth and build).
  - `minimal`: the simplest code that meets the criteria.
  - `standard`: the codebase's established patterns.
  - `robust`: standard plus error handling at every boundary, resilience, and observability.
- `--stance`: how far ahead the design looks, for new and existing code (§ Stance).
  - `sketch`: provisional design, cheap to change or discard.
  - `preserve`: the existing design stays as it is; smallest diff.
  - `sustain`: built and kept maintainable for years.
- `--resume`: continue the latest unfinished item, or `<work-id>`.
- `--from <phase>`: restart at a phase, trusting earlier artifacts unless stale.
- `--only <phase>[,…]`: run only the listed phases in order, after a minimal Init. With no work item, Init creates one and Intake derives the spec from the diff and any linked ticket.
- `--status`: print each unfinished item's mode, phase, status, readiness, and first next step, or only `<work-id>`'s, then stop.
