# Advanced Project Memory Structure

A more complete external memory structure for long-running projects:

```text
projects/
└── my-project/
    ├── AGENTS.md
    ├── 00-index.md
    ├── 01-project/
    ├── 02-worklog/
    ├── 03-plans/
    ├── 04-decisions/
    ├── 05-definitions/
    ├── 06-prompts/
    ├── 07-errors/
    ├── 08-codemap/
    └── 99-handoffs/
```

## Folders

- `AGENTS.md` — instructions for agents using this memory.
- `00-index.md` — entry point linking to the most important notes.
- `01-project/` — product context, goals, constraints, and architecture overview.
- `02-worklog/` — chronological development history.
- `03-plans/` — active plans, roadmap notes, and task lists.
- `04-decisions/` — architectural and technical decisions.
- `05-definitions/` — project terminology and domain concepts.
- `06-prompts/` — reusable prompts and workflows.
- `07-errors/` — debugging notes, incidents, blockers, and fixes.
- `08-codemap/` — codebase maps, important files, and system diagrams.
- `99-handoffs/` — session handoffs for agent-to-agent continuity.

Use this structure when the project has enough history that a single handoff file is no longer enough.
