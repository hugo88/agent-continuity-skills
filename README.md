# Agent Continuity Skills

Reusable continuity workflow for AI coding agents.

Keywords: agent continuity, session handoff, session resume, AI coding workflow, git-aware handoff, external project memory, long-running coding sessions.

This repository provides two portable skills and a small set of templates for keeping context across long-running AI coding sessions, tool switches, and handoffs between agents such as Claude Code, Opencode, Codex, and similar CLI-based coding assistants.

## What problem does this solve?

AI coding sessions often lose useful context when:

- a context window fills up,
- an agent reaches a limit,
- work moves from one tool to another,
- decisions and blockers stay hidden in chat history,
- a new agent starts without knowing the current workspace state.

Agent Continuity Skills make the handoff explicit: one skill writes a concise session snapshot, and another skill reads it before work resumes.

## Who is this for?

Use this if you:

- work on long-running coding tasks with AI agents,
- switch between Claude Code, Opencode, Codex, or similar tools,
- want git-aware session handoff notes,
- keep external project memory in Obsidian, a markdown vault, or another notes system,
- want a generic workflow that is not tied to a private project.

## Included skills

### `session-handoff`

Creates a handoff snapshot at the end of a session. It guides the agent to collect:

- current working directory,
- git and workspace state,
- active files,
- decisions made,
- blockers,
- next concrete step,
- commands for the next agent,
- a short TL;DR.

### `session-resume`

Restores context at the start of a new session. It guides the agent to:

- find the latest handoff,
- read local project instructions,
- inspect git state,
- summarize the current goal,
- identify risks,
- propose a safe first step before coding.

## Install

By default, the installer copies skills to Opencode's user skills directory:

```bash
./install.sh
```

Default target:

```text
~/.config/opencode/skills
```

Override the target directory with `SKILLS_DIR`:

```bash
SKILLS_DIR="$HOME/.claude/skills" ./install.sh
```

After installation, restart your agent or reload skills if your tool supports it.

## Manual install

Copy the skill directories into your agent's skills directory:

```bash
cp -r skills/session-handoff ~/.config/opencode/skills/
cp -r skills/session-resume ~/.config/opencode/skills/
```

Adjust the destination path for your tool.

## Usage

### End a session with `session-handoff`

When a session is ending, ask your agent to use:

```text
session-handoff
```

The skill should create a markdown handoff in a project-local or external memory location such as:

```text
./.ai/handoffs/
./handoff/
./handoffs/
~/vault/projects/<project-name>/99-handoffs/
```

Prefer a project-local directory if you do not use external project memory.

### Start a session with `session-resume`

At the beginning of a new session, ask your agent to use:

```text
session-resume
```

The skill should read the latest handoff, inspect local instructions, check git state, and produce a short resume report before coding starts.

## Claude Code

Claude Code commonly reads `CLAUDE.md`. For compatibility, copy:

```text
templates/repo-CLAUDE.md
```

to your repository as:

```text
CLAUDE.md
```

The template delegates to `AGENTS.md`:

```md
@AGENTS.md
```

This keeps one shared instruction file for multiple agents.

## Opencode

Opencode can use skills installed under:

```text
~/.config/opencode/skills
```

Run `./install.sh`, then restart Opencode or reload skills. You can also copy `templates/repo-AGENTS.md` into a project as `AGENTS.md` to bootstrap the continuity workflow.

## External project memory

External project memory is optional. You can use Obsidian, a markdown vault, a synced folder, or any directory of notes.

If you use one, copy:

```text
templates/vault-AGENTS.md
```

into the root of that memory area as `AGENTS.md`. The template describes a generic structure for worklogs, plans, decisions, errors, codemaps, and handoffs.

See:

- `examples/basic/vault-structure.md`
- `examples/advanced/vault-structure.md`

## Customize for your project

Recommended setup:

1. Copy `templates/repo-AGENTS.md` to your repository as `AGENTS.md`.
2. If using Claude Code, copy `templates/repo-CLAUDE.md` to `CLAUDE.md`.
3. Choose where handoffs should live:
   - `./.ai/handoffs/` for project-local handoffs,
   - an external memory folder for cross-tool continuity.
4. At session end, run `session-handoff`.
5. At session start, run `session-resume`.

Keep project-specific details in your own `AGENTS.md`, `CLAUDE.md`, or external memory. Keep these skills generic.

## Repository structure

```text
agent-continuity-skills/
├── README.md
├── LICENSE
├── install.sh
├── skills/
│   ├── session-handoff/
│   │   └── SKILL.md
│   └── session-resume/
│       └── SKILL.md
├── templates/
│   ├── repo-AGENTS.md
│   ├── repo-CLAUDE.md
│   └── vault-AGENTS.md
└── examples/
    ├── basic/
    │   └── vault-structure.md
    └── advanced/
        └── vault-structure.md
```
