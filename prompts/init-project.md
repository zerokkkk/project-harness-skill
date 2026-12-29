# Initialize Project Harness

Initialize the Project Harness for this project. Follow the
`@project-harness-skill` conventions; do not restate details the skill
already covers — this prompt only sequences the work.

1. **Create the Harness skeleton.** Set up `.agent/project-harness/` per the
   skill's directory structure.

2. **Survey the project and clarify requirements.**
   - If the project is not empty, survey the project root (code, docs, build
     files), give the user a summary of what the project is, and ask whether
     anything needs correcting; iterate until the user confirms.
   - If the project is empty, skip the summary and go straight to the
     interview below.
   - Then grill the user to establish requirements:
     - Tell the user up front that they may end the interview at any point
       they consider appropriate.
     - Some decisions can only be made after testing or prototyping; do not
       force an answer now — record it as an open question instead.
     - Interview relentlessly about every aspect of the project until you
       reach a shared understanding: walk down each branch of the design
       tree, resolving dependencies between decisions one by one.
     - Ask questions one at a time.
     - Provide your recommended answer for every question — never ask
       without also giving your own recommendation.
     - If a question can be answered by exploring the codebase, explore the
       codebase instead of asking.

3. **Create the project root `AGENTS.md`** (or `CLAUDE.md`) per the skill.
   Summarize the project's goals and background from the survey and the
   interview above, fill the file in as the skill requires, and present it
   to the user for confirmation.

4. **Write the Overview** per the skill, then present it to the user for
   confirmation.

5. **Archive pre-existing material.** If the project already contains
   harness-like material (plans, task lists, decisions, notes, test specs)
   that is not part of the project's deliverables, summarize what should be
   archived as Tasks / Decisions / Knowledge / Tests, confirm the mapping
   with the user, then archive it under `.agent/project-harness/`.

Constraints:
- Never mark a Task COMPLETED without user confirmation or passing
  acceptance criteria.
- Keep management records under `.agent/` separate from deliverables.