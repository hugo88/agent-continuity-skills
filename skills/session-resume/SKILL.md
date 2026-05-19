---
name: session-resume
description: Use when starting or continuing an AI coding session from a previous handoff, external project memory, or uncertain workspace state before making code changes.
---

# Session Resume

Restore enough context to continue safely before editing code.

## When to use

Use this skill at the start of a session when:

- another agent previously worked on the project,
- a handoff file may exist,
- context was compacted, lost, or transferred,
- work is moving between Claude Code, Opencode, Codex, or another CLI agent,
- the workspace may contain uncommitted or partial changes.

Do not start coding immediately. First read context, inspect workspace state, and produce a short resume report.

## Find context sources

Look for the newest handoff in these locations:

1. `./.ai/handoffs/`
2. `./handoff/`
3. `./handoffs/`
4. `~/vault/projects/<project-name>/99-handoffs/`

Also read local project instructions when present:

```text
AGENTS.md
CLAUDE.md
README.md
```

If `CLAUDE.md` only delegates to `AGENTS.md`, treat `AGENTS.md` as the main project instruction file.

Skip missing files and directories. Do not fail just because a project does not use external memory.

## Inspect workspace state

Run:

```bash
pwd
```

If the directory is a git repository, run:

```bash
git status --short
git diff --stat
git diff --cached --stat
git diff --name-only
git diff --cached --name-only
git log --oneline -5
```

If the directory is not a git repository, state that clearly and continue with available context.

## Build the resume report

Before changing files, report:

```markdown
# Session Resume

## Context sources read
- `path/to/latest-handoff.md`
- `AGENTS.md`
- `README.md`

## Current goal
- [Goal inferred from handoff and project docs.]

## Workspace state
- [Git status summary or "Not a git repository".]
- [Uncommitted, staged, or unknown changes.]

## Key findings from previous session
- [Important completed work.]
- [Important decision.]
- [Known blocker or risk.]

## First safe step
1. [Single concrete step to take before broader work.]

## Continuation plan
1. [Step]
2. [Step]
3. [Step]

## Risks
- [Risk] — [how to reduce it]
```

## Safety rules

- Do not overwrite unknown user changes.
- Do not assume the handoff is fully current; compare it with git state.
- Do not perform broad refactors as the first action.
- If the next step is ambiguous, ask a targeted question.
- If tests or build commands are listed in the handoff, run them only when appropriate for the current task.

## Final response

After the report, ask for confirmation before starting substantial edits unless the user has already given a clear task.
