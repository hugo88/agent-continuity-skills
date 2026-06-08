# Project Instructions

This repository may use agent continuity handoffs.

## Start of session

Before making changes:

1. Read local project documentation, especially `README.md` and any planning docs.
2. Read the newest handoff if one exists in:
   - `./.ai/handoffs/`
   - `./handoff/`
   - `./handoffs/`
   - an external project memory directory, if configured.
3. Inspect workspace state with git when available.
4. Summarize the current goal and the first safe step before starting large changes.

## Working rules

- Prefer small, focused changes.
- Do not perform broad refactors unless the task requires them.
- Keep project-specific decisions in project docs or external memory.
- Optionally record decisions, blockers, or next steps for the next session, then run `session-handoff`.

## End of session

Use `session-handoff` before stopping work, switching tools, or handing the task to another agent.
