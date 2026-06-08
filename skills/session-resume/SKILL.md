---
name: session-resume
description: Use when starting or continuing an AI coding session from a previous handoff, external project memory, or uncertain workspace state before making code changes.
---

# Session Resume

Restore enough context to continue safely before editing code.

## When to use

Use at the start of a session when:

- another agent previously worked on the project,
- a handoff may exist,
- context was compacted, lost, or transferred,
- the workspace may contain partial or uncommitted changes.

Do not start coding immediately. First read context, inspect state, and report the first safe step.

## Find context

Look for the newest handoff in:

1. `./.ai/handoffs/`
2. `./handoff/`
3. `./handoffs/`

If project instructions mention an external memory handoff directory, check it too.

Also read local project instructions when present:

```text
AGENTS.md
CLAUDE.md
README.md
```

If `CLAUDE.md` only points to `AGENTS.md`, treat `AGENTS.md` as the main instruction file. Skip missing files and directories.

## Inspect state

Run:

```bash
pwd
```

If this is a git repository, run:

```bash
git status --short
git diff --stat
git diff --cached --stat
```

If it is not a git repository, say so and continue.

## Report before editing

Use this structure:

```markdown
# Session Resume

## Context sources read
- `path/to/latest-handoff.md`
- `AGENTS.md`
- `README.md`

## Current goal
- [Goal inferred from handoff, project docs, and user request.]

## Workspace state
- [Git status summary or "Not a git repository".]
- [Uncommitted, staged, or unknown changes.]

## Key findings
- [Important completed work, decision, blocker, or risk. Omit if none.]

## First safe step
1. [Single concrete step to take before broader work.]
```

## Safety rules

- Do not overwrite unknown user changes.
- Do not assume the handoff is current; compare it with git state.
- If the next step is ambiguous, ask a targeted question before acting.
- Do not perform broad refactors as the first action unless the handoff clearly requires it.

## Final response

After the resume report, ask for confirmation before substantial edits unless the user has already given a clear task.
