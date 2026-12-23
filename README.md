# project-harness-skill

> A Codex skill that keeps **project state on the filesystem** — plans, tasks, decisions, knowledge, and auxiliary tests — so work survives sessions, agents, and interruptions, and stays readable by humans without any specific AI tool.

## Why this exists

AI coding agents forget. Each session starts cold: no memory of what was decided, why, or what is still open. `project-harness-skill` gives an agent a lightweight, filesystem-based notebook under `./.agent/project-harness/` so progress is written down as it happens.

| | No harness | **With project-harness** |
|---|---|---|
| Resuming work | re-read everything or guess | open `Overview.md`, follow its links |
| Decisions | lost in chat history | recorded with context and rationale |
| Handoff | start over | read the state, pick up the next step |
| Tooling | — | plain Markdown, agent-agnostic |

## What it does

The skill defines a small set of record types, all Markdown, all cross-linked with Obsidian-style Wiki Links:

- **Overview** — the entry point: project structure, plan, current status, blockers, next actions.
- **Task** — one unit of work, append-only progress, with acceptance criteria.
- **Decision** — context, options, selection, rationale; never silently rewritten.
- **Knowledge** — reusable findings, organized for readability.
- **Test** — auxiliary validation, reached through a single `testxxx` entry file (code or Markdown).

Conventions and templates are described in [`SKILL.md`](SKILL.md); record templates live in [`assets/`](assets/).

## Install

Copy this repository into your Codex skills directory:

```bash
git clone https://github.com/zerokkkk/project-harness-skill ~/.codex/skills/project-harness-skill
```

Then point your project's `AGENTS.md` (or `CLAUDE.md`) at it, e.g.:

```text
Use `@project-harness-skill` to manage persistent project context and progress.
```

On first use the agent creates `.agent/project-harness/` and starts filling it in.

## Design notes

- Records live **outside** the deliverables, under `.agent/`, so project files stay clean.
- **History is preserved.** Progress is append-oriented; decisions and plan items are never silently deleted — obsolete items are marked, not removed.
- Completion is **earned, not assumed**: a Task is COMPLETED only on explicit user confirmation or when its acceptance criteria pass.