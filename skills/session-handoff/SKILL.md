---
name: session-handoff
description: Use when ending, pausing, or transferring an AI coding session and the next agent needs a concise goal, workspace state, active files, and safe continuation step.
---

# Session Handoff

Create a short handoff so another AI coding agent can continue without reading the whole chat.

## When to use

Use before:

- stopping a long-running session,
- switching tools or agents,
- compacting or losing context,
- leaving uncommitted work, blockers, or decisions behind.

Do not write a full project report. The handoff should be concrete and skimmable.

## Where to save

Prefer the first existing local directory:

1. `./.ai/handoffs/`
2. `./handoff/`
3. `./handoffs/`

If project instructions mention an external memory handoff directory, you may use that too. If none of the above exists, ask where to save the handoff or create `./.ai/handoffs/` when project-local handoffs are acceptable.

Use a timestamped filename:

```text
YYYY-MM-DD-HHMM-session-handoff.md
```

## Gather state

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

Identify active files: changed files, files read heavily, tests, plans, docs, or config likely needed next.

## Write the handoff

Use this structure:

````markdown
# Session Handoff — YYYY-MM-DD HH:MM

## TL;DR
- [1-3 bullets with the essential state.]

## Session goal
- [What this session was trying to accomplish.]

## Current state
- Done: [what is complete]
- Partial: [what is started but not complete, if anything]
- Not started / out of scope: [if relevant]
- Decisions/blockers: [only if relevant]

## Active files
- `path/to/file` — why it matters

## Git / workspace
```text
[Short summary of git status and diff stats, or "Not a git repository".]
```

## Next concrete step
1. [Single safest first action for the next agent.]

## Useful commands
```bash
[Only commands that are known and useful for resuming, testing, or inspecting.]
```
````

## Rules

- Keep it short.
- Include exact paths.
- Do not include secrets, tokens, cookies, passwords, or API keys.
- If a secret matters, mention only where it must be configured, never its value.

## Final response

After saving the file, report:

- where it was saved,
- the next concrete step,
- any unresolved blocker.
