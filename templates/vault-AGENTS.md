# Project Memory Instructions

This directory is optional external project memory for AI coding agents. It can be an Obsidian vault, synced markdown folder, or any other text-based notes directory.

The source repository may live elsewhere. Do not assume this memory directory is the code workspace.

## Minimal structure

```text
projects/
└── my-project/
    ├── AGENTS.md
    ├── 99-handoffs/   # session handoff snapshots
    ├── plans/         # optional planning notes
    └── notes/         # optional reference notes
```

Only create folders that are useful. The handoff directory is the only recommended default.

## How agents should use this memory

- Start with the newest file in `99-handoffs/`.
- Read other files only when relevant to the current task.
- Prefer exact source-repo paths and commands.
- Mark uncertain information as uncertain.
- Do not store secrets, tokens, passwords, cookies, or API keys.

## Handoff workflow

- At session end, run `session-handoff` and save the result in `99-handoffs/`.
- At session start, run `session-resume`, then compare the handoff with the source repo's current git state.

Keep project-specific facts here. Keep reusable instructions in the skills.
