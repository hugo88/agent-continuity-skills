# Basic Project Memory Structure

A minimal external memory structure for one project:

```text
projects/
└── my-project/
    ├── AGENTS.md
    ├── 02-worklog/
    ├── 03-plans/
    ├── 07-errors/
    └── 99-handoffs/
```

## Folders

- `AGENTS.md` — instructions for agents using this memory.
- `02-worklog/` — short chronological notes about completed work.
- `03-plans/` — current plans, next steps, and task breakdowns.
- `07-errors/` — debugging notes, known failures, and blockers.
- `99-handoffs/` — session handoffs written before switching agents or stopping work.

This layout is enough for most projects that only need continuity between sessions.
