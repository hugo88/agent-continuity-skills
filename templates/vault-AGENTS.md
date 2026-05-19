# Project Memory Instructions

This directory is optional external project memory for AI coding agents. It can be an Obsidian vault, a markdown folder, a synced notes directory, or any other text-based memory system.

The source repository may live elsewhere. Do not assume this memory directory is the code workspace.

## Priority when reading context

At the start of a session, read in this order:

1. The newest handoff in `99-handoffs/`.
2. Current plans in `03-plans/`.
3. Recent worklog entries in `02-worklog/`.
4. Relevant decisions in `04-decisions/`.
5. Error notes in `07-errors/` if debugging.
6. Codemap notes in `08-codemap/` if locating code.

If a file or folder does not exist, skip it. Do not create placeholder files just because they are listed here.

## Suggested structure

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

## Handoff workflow

At the end of a session:

1. Capture the current goal.
2. Record what changed.
3. Record active files.
4. Record decisions and blockers.
5. Write the next concrete step.
6. Save the handoff in `99-handoffs/` with a timestamped filename.

At the start of a session:

1. Read the newest handoff.
2. Check the source repository git state.
3. Compare the handoff with the current workspace.
4. Continue only after summarizing the safe first step.

## Note style

- Be concise and technical.
- Prefer bullets over long prose.
- Include exact file paths and commands when useful.
- Mark uncertain information as uncertain.
- Do not store secrets, tokens, passwords, or private credentials.
- Keep project-specific facts here, not in reusable public skills.
