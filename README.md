# dotagents

User-level instructions and skills for coding agents, kept in `~/.agents`.

| Path | What it is |
|---|---|
| `AGENTS.md` | Defaults for any coding agent: communication, working, git, safety, and automation rules. Project files override it. |
| `skills/fieldkit/` | An iterative delivery process, from a quick spike to formally assured work, in six phases. Knobs for mode, size, design, depth, build, and stance are inferred unless set; see `skills/fieldkit/CLI.md`. |
| `skills/onepager/` | Turns a spec or plan into a printable one-page PDF for readers outside the team. |

## Install

Clone to `~/.agents`:

```bash
git clone https://github.com/calebroseland/dotagents ~/.agents
```

Load `AGENTS.md` in Claude Code by adding this line to `~/.claude/CLAUDE.md`:

```text
@~/.agents/AGENTS.md
```

Link the skills where Claude Code finds them:

```bash
mkdir -p ~/.claude/skills && ln -s ~/.agents/skills/fieldkit ~/.agents/skills/onepager ~/.claude/skills/
```

Other agents that read `AGENTS.md` or skill folders can point at the same files.

## License

MIT. See `LICENSE`.
