---
name: project-harness-skill
description: Maintain persistent, filesystem-based project state under .agent/project-harness/ (overview, plan, tasks, decisions, knowledge, auxiliary tests). Use when working on an existing project, recording progress, making or revisiting decisions, researching project topics, or handing off or resuming work across sessions.
---

# Project Harness

A lightweight, filesystem-based system for persisting project context and work
progress, so state survives sessions, agents, and interruptions and stays
readable by humans without any specific AI tool.

All records live under `./.agent/project-harness/` relative to the project root.
Keep management records separate from project deliverables.

## When to use

- Working on an existing project and need to record progress.
- Making or revisiting a decision that should stay traceable.
- Producing reusable knowledge worth keeping.
- Resuming or handing off work.

## Directory structure
Example structure:

```text
.agent/
└── project-harness/
    ├── overview/
    │   ├── Overview.md
    │   └── <part>.md
    ├── tasks/
    │   └── Txxx.md
    ├── decisions/
    │   └── Dyyyymmdd.md
    ├── knowledge/
    └── test/
```

## Record types

| Record    | Location                 | Template             |
| --------- | ------------------------ | -------------------- |
| Overview  | `overview/Overview.md`   | `assets/Overview.md` |
| Task      | `tasks/Txxx.md`          | `assets/Task.md`     |
| Decision  | `decisions/Dyyyymmdd.md` | `assets/Decision.md` |
| Knowledge | `knowledge/`             | none                 |
| Test      | `test/`                  | none                 |

Each type is detailed below. Start a record from the matching template in
`assets/`.

## Global conventions

- **Language**: keep terminology consistent.
- **Format**: Markdown for textual records; ordinary files for executable tests
  and resources. Prefer concise, explicit descriptions over verbose narratives.
- **References**: use Obsidian-style Wiki Links for internal references
  (`[[T001]]`, `[[D20261222#D1 ...]]`, `[[Overview#Part 1 - ...|alias]]`).
  Prefer links over copying content. Use relative paths only for external
  resources or when a tool or command requires them.
- **Historical preservation**: do not silently erase meaningful history. Task
  progress is append-oriented; decisions are append-only; plan items are never
  silently deleted. Mark obsolete items as obsolete, superseded, deferred, or
  cancelled rather than removing them.

## Project

The project root should carry an `AGENTS.md` (or `CLAUDE.md`) that orients any
agent to the project and points it at the Harness. This file holds durable
project-level guidance and is distinct from the progress records under
`.agent/project-harness/`.

It should contain:

1. What the project ultimately aims to achieve and what problem it solves.
2. The background information necessary to understand and advance the project.
3. A pointer to the Harness that also states when to consult it, e.g.
   "At the start of every session and after context compaction, review
   `@project-harness-skill` and use it to manage persistent project context
   and progress."
4. Project-specific conventions, constraints, and requirements.

Add entries as they become relevant rather than pre-filling every category.
Keep the file to durable guidance; record ongoing progress in the Harness.

The skill ships reusable prompts under `prompts/`:

- `prompts/init-project.md` — initialize the Harness for a project: survey
  the project, interview the user to clarify requirements, then create
  `AGENTS.md` and the Overview, archiving pre-existing material.
- `prompts/tidy-project.md` — audit documents for contradictions caused by
  stale updates (between documents, and between documents and the project).

Use them when starting work on a project or when the user asks to tidy or
reconcile project documentation.

## Overview

The Overview is the primary entry point for understanding the project.

Location: `overview/Overview.md`. Template: `assets/Overview.md`.

It contains:

1. Project structure.
2. Stage: a brief summary of each part's scope.
3. Status: per part, its planned work (each item linked to the Task that
   carries it out), progress, results, and blockers.
4. Global results, blockers, and next actions.

### Project parts

Divide the project into meaningful parts or phases. Examples:

- Research: literature review, experimental design, data collection, analysis, writing.
- Software: data layer, core algorithms, API, CLI, testing.

A Part is a relatively stable component or stage of the project. A Task is a
specific unit of work within a Part. Do not confuse the two.

### Stage vs Status

Keep the Stage and the Status distinct:

- **Stage** is a short summary. One line per part describing what that part
  covers, so a reader can grasp the shape of the project at a glance.
- **Status** is where detail lives. Each part lists its Planned Work
  (checkboxes), its current state (Status, Updated), Results, and Blockers.
  Each Planned Work item links to the Task that carries it out, so the latest
  Task for an item is read from its own line rather than tracked once per part.
  Present Results and Blockers as sub-headings under the part, described in
  enough detail to stand on their own; when a separate file already records
  them, link to it instead of duplicating. This is what "how far along each
  part is" is read from.

### Plan preservation

The Overview must always remain a useful summary. Do not require readers to
inspect multiple files just to understand the overall project state. The
concrete plan lives under each part's Status (Planned Work); the Stage section
is only a summary.

Part items must not be silently deleted. When a part item is no longer
applicable:

- Mark it CANCELLED, DEFERRED, or SUPERSEDED.
- Briefly explain the reason in the Status section.
- Preserve links to relevant Tasks or Decisions when applicable.

When a part item changes substantially, preserve enough of the previous
description to understand the change.

Move a part's detailed description into `overview/<part>.md`, keeping its
summary, current status, latest Tasks, and important references in the Overview,
in two cases:

1. The part becomes too detailed to keep inline.
2. The part's work is completed history that no longer needs to stay in the
   Overview.

## Task

A Task represents one identifiable unit of work. It may span multiple days and
multiple work sessions.

Location: `tasks/`. Naming: `Txxx.md` (e.g. `T001.md`). Template: `assets/Task.md`.

### Required sections

- Goal
- Status
- Acceptance Criteria, when applicable
- Progress

### Status

Recommended statuses: PENDING, IN_PROGRESS, BLOCKED, COMPLETED, CANCELLED.

A Task is not automatically COMPLETED just because its implementation or
execution has stopped. Completion must be established by either:

1. Explicit user confirmation.
2. All previously established acceptance criteria passing.

If no acceptance criteria exist, user confirmation is required. Distinguish
execution progress from verified completion.

### Acceptance Criteria

Acceptance Criteria describe how completion is determined. They may refer to
existing project tests, external tests, manual inspection, user-defined
requirements, or other reproducible verification procedures (including depended
data).

When an external test is needed, create a corresponding record under `test/` and
reference it.

### Progress

Progress is append-oriented and organized by date and time. Each entry should describe
what was done, what was discovered, whether a conclusion was reached, and any remaining
problems or next steps. Not every entry needs every field.

Important conclusions should be extracted into Knowledge or the appropriate
project file. Keep the Task as a record of the work process.

### Task creation

Create a new Task when a distinct unit of work begins. Do not create a new Task
simply because the date changes. When an existing Task continues across
sessions, append to its Progress section.

## Decision

Each daily file may contain multiple decisions. Each decision must have a unique
heading identifier within that file (D1, D2, D3, ...).

Location: `decisions/`. Naming: `Dyyyymmdd.md` (e.g. `D19950101.md`).
Template: `assets/Decision.md`.

### Structure

A Decision contains:

1. Context
2. Options
3. Selection
4. Rationale
5. Additional information, when necessary

### Selection rules

Selection must remain empty until a choice is actually established. A
recommendation alone is not a confirmed selection. When a choice is established,
indicate its source:

- USER_EXPLICIT — the user explicitly selects or instructs the choice.
- AGENT_RECOMMENDATION — the agent is authorized to make the choice and adopts
  its own recommendation.

Do not attribute an agent recommendation to the user. When a decision is awaiting
confirmation, leave Selection empty.

### Superseding decisions

When a new Decision replaces an earlier one:

- Link the new Decision to the old one.
- Link the old Decision to the new one when possible.
- Explain why the earlier choice is no longer applicable.

Do not delete or rewrite the old Decision.

Modify a Decision only before it has affected the progress of any Task. Once it
has driven work, it is fixed history: do not revise it in place. If a genuine
change of course is needed later, record a new Decision that supersedes it as
described above.

## Knowledge

Location: `knowledge/`. No fixed template.

Knowledge holds reusable information that is not itself a project deliverable but
helps advance the project: technical concepts, mathematical explanations,
external API behavior, library usage notes, research findings, technical
comparisons, and reusable development experience.

Optimize for readability. Organize by meaningful topic, keep each note
self-contained enough to understand independently, and link to relevant Tasks and
Decisions when appropriate. Do not turn Knowledge into a duplicate of Task
progress: a temporary observation belongs in a Task's Progress, a reusable
conclusion belongs in Knowledge.

## Test

The `test/` directory stores auxiliary validation resources that are not part of
the project's own testing infrastructure. Use the project's existing testing
infrastructure whenever possible; create a Harness test only when independent
verification is necessary or useful.

### Every test has an entry file

A test is reached through a single entry file named `testxxx` (e.g. `test001`).
The entry is the artifact you actually run or follow, and the spec is written
inside it. The entry may be either:

- Code — e.g. `test001.py`, with the spec in a header comment or docstring.
  Prefer code when the behavior can be checked automatically.
- Markdown — e.g. `test001.md` recording a series of commands or a manual
  procedure, with the spec at the top. This suits manual checks or fixed command
  sequences.

Regardless of the entry type, and whether the test is single or multi-file, name
the entry file `testxxx`:

- Single test: one entry file, e.g. `test001.py` or `test001.md`.
- Multi-file test: a folder `testxxx/` whose entry file is named `testxxx` (e.g.
  `test002/test002.py` or `test002/test002.md`), alongside any supporting data or
  resources, so `[[test002]]` resolves to the entry.

### Spec contents

The spec lives in the entry file. Whether the entry is code or Markdown,
describe:

- Purpose
- Requirements or dependencies
- Usage — sufficient to execute the test independently; document any non-standard
  command or procedure explicitly
- Expected results
- Relevant limitations or assumptions

### Results

Record test outcomes in the relevant Task's Progress and Acceptance Criteria.
Keep executable resources and their spec together. Do not duplicate project tests
unnecessarily.

## Workflow

Proactively reach a shared understanding with the user, and update the records
when that consensus is reached and before doing anything else.

The workflow below is a suggestion:

Before substantial work:

1. Review `@project-harness-skill` and `overview/Overview.md`.
2. Identify the relevant part.
3. Inspect its latest Task and related records.
4. Check associate Decisions and Knowledge before assuming or repeating research.

During work:

- Continuously maintain the current Task's Progress. Record meaningful results as soon as they are obtained, and document repeated failures immediately rather than waiting for the next milestone.
- Record important Decisions, including pending ones; preserve reusable Knowledge.
- Create auxiliary Tests when independent verification is needed.

Before pausing or handing off:

1. Update the active Task.
2. Place important conclusions appropriately (Knowledge or project files).
3. Update Overview to reflect the latest state.
4. State the next actionable step and any blockers.

