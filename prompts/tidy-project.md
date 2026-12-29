# Tidy Project Harness (Consistency Audit)

Audit the project's documentation for contradictions caused by stale updates:
between documents, and between documents and the project itself. Follow the
`@project-harness-skill` conventions.

Checks (in order):

1. **Harness internal consistency.**
   - Every `[[Wiki Link]]` in Overview/Tasks/Decisions resolves to an
     existing record; report broken links.
   - Overview Planned Work items link to Tasks; a Task marked COMPLETED
     should not still be an open Planned Work item, and vice versa.
   - Task Status vs. Progress: a Task whose latest Progress indicates
     completion but Status is not COMPLETED (or vice versa) — note that
     COMPLETED requires user confirmation or passing acceptance criteria.
   - Decisions: no empty Selection that should have been filled; superseded
     Decisions are linked in both directions; no Decision was edited after it
     affected Task progress.
2. **Harness vs. project reality.**
   - Files/directories referenced in Overview or Tasks that no longer exist.
   - Project structure described in Overview that differs from the actual
     tree (renamed/moved/added parts).
   - Conventions or commands recorded in docs that the project no longer
     honors.
3. **AGENTS.md / CLAUDE.md staleness.**
   - Goals, pointers, or conventions that contradict current project state.
4. **Recency.** Flag records with "Updated" dates much older than recent
   progress elsewhere that may now be wrong.

Severity — classify every finding by its impact on the project's progress,
i.e. how much it could mislead future work if left unfixed:

- **High impact** — contradictions that could change what work gets done or
  how: Task Status contradicting actual completion, Planned Work items
  pointing at the wrong or a closed Task, goals/conventions in AGENTS.md
  that no longer hold, broken links into active records, a Decision edited
  after it drove work. Collect these into a confirmation section: for each,
  state the contradiction, the evidence, and your proposed fix, and wait
  for the user to confirm before applying anything.
- **Low impact** — unlikely to mislead work: typos, stale "Updated" dates
  with no substantive contradiction, formatting, dead references to
  long-closed records. Propose a default fix for each; the user can confirm
  these in bulk.

Rules:
- Report findings grouped by severity: location, contradiction, evidence,
  proposed fix.
- Do not apply any fix without user confirmation.
- Follow historical preservation: mark items CANCELLED / DEFERRED /
  SUPERSEDED rather than deleting; append to Progress rather than rewriting.
- When a fix is applied (either severity), record it as a Progress entry in
  the relevant Task, or a Knowledge note if the lesson is reusable.

Output: audit report first — high-impact items and low-impact items, each
with its proposed fix — then, after confirmation, a summary of what changed.