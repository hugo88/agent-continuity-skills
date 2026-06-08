# Basic Project Memory Structure

A minimal optional external memory layout:

```text
projects/
└── my-project/
    ├── AGENTS.md
    ├── 99-handoffs/
    ├── plans/
    └── notes/
```

## Folders

- `AGENTS.md` — instructions for agents using this memory directory.
- `99-handoffs/` — timestamped session handoffs created by `session-handoff` and read by `session-resume`.
- `plans/` — optional planning notes.
- `notes/` — optional reference notes.

Start with `99-handoffs/`. Everything else is optional.
