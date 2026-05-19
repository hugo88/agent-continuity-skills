---
name: session-handoff
description: Use when ending, pausing, or transferring an AI coding session and the next agent needs a concise workspace snapshot, current goal, blockers, decisions, and safe continuation steps.
---

# Session Handoff

Create a concise, complete handoff snapshot so another AI coding agent can continue the work without reading the whole conversation.

## When to use

Use this skill before:

- stopping a long-running coding session,
- switching between agents or tools,
- handing work from Claude Code to Opencode, Codex, or another CLI agent,
- compacting or losing chat context,
- pausing work with uncommitted changes, open blockers, or important decisions.

Do not use this as a full project report. The handoff should be short, concrete, and actionable.

## Output location

Prefer the first existing location from this list:

1. `./.ai/handoffs/`
2. `./handoff/`
3. `./handoffs/`
4. `~/vault/projects/<project-name>/99-handoffs/`

If none exists, ask where to save the handoff or create `./.ai/handoffs/` when project-local handoffs are acceptable.

Use a timestamped filename:

```text
YYYY-MM-DD-HHMM-session-handoff.md
```

## Gather workspace state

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

If the directory is not a git repository, skip git commands without treating that as an error.

## Identify active files

List files that were created, edited, read heavily, or are likely needed next. Prefer exact relative paths.

Include:

- source files changed,
- tests changed or relevant,
- docs/specs/plans used,
- config files touched,
- handoff or memory files created.

## Write the handoff

Use this structure:

````markdown
# Session Handoff — YYYY-MM-DD HH:MM

## TL;DR for next agent
- [One to three bullets with the essential state.]

## Session goal
- [What the session was trying to accomplish.]

## Current state
- [What is done.]
- [What is partially done.]
- [What is not started.]

## Active files
- `path/to/file` — why it matters

## Git / workspace state
```text
[Summarized git status, diff stats, or "Not a git repository".]
```

## Decisions made
- [Decision] — [reason]

## Blockers / risks
- [Blocker or risk] — [impact or suggested handling]

## Next concrete step
1. [Single safest action the next agent should take first.]

## Commands to continue
```bash
[Exact commands that are useful for resuming, testing, or inspecting.]
```
````

## Quality checks

Before finishing, verify the handoff:

- names the current goal,
- states whether git has uncommitted changes,
- lists active files with paths,
- records decisions and blockers,
- gives one concrete next step,
- includes commands useful to the next agent,
- avoids secrets, credentials, and private tokens,
- is short enough to scan quickly.

## Final response

After saving the file, report:

- where the handoff was saved,
- the next concrete step,
- any unresolved blocker.
