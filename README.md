# Agent Continuity Skills

Small, portable skills for carrying coding context across AI agent sessions.

Use them when a session is ending, context is about to be lost, or work is moving between tools such as Claude Code, Opencode, Codex, Pi, or another CLI coding agent.

The design is intentionally KISS: two skills, git-aware snapshots, optional project memory. No required vault system, no mandatory worklog ritual.

## Included skills

| Skill | Use when | What it does |
| --- | --- | --- |
| [`session-handoff`](skills/session-handoff/SKILL.md) | Ending or pausing a session | Writes a short snapshot: goal, workspace state, active files, decisions/blockers if relevant, and the next safe step. |
| [`session-resume`](skills/session-resume/SKILL.md) | Starting or continuing work | Reads the latest handoff, checks project instructions and git state, then reports the first safe step before editing. |

## Install

By default, the installer copies skills to Opencode's user skills directory:

```bash
./install.sh
```

Override the target directory for other agents:

```bash
SKILLS_DIR="$HOME/.claude/skills" ./install.sh
SKILLS_DIR="$HOME/.config/opencode/skills" ./install.sh
```

Or copy manually, adjusting the target directory for your agent:

```bash
cp -r skills/session-handoff ~/.config/opencode/skills/
cp -r skills/session-resume ~/.config/opencode/skills/
```

Restart your agent or reload skills after installation.

## Usage

At the end of a session:

```text
session-handoff
```

At the start of a new session:

```text
session-resume
```

Typical handoff locations:

```text
./.ai/handoffs/
./handoff/
./handoffs/
```

If you use an external project memory directory, document its handoff path in your project `AGENTS.md`. The skills treat external memory as optional.

## Optional templates

- [`templates/repo-AGENTS.md`](templates/repo-AGENTS.md) — lightweight project instructions for continuity-aware agents.
- [`templates/repo-CLAUDE.md`](templates/repo-CLAUDE.md) — tiny Claude Code bridge that delegates to `AGENTS.md`.
- [`templates/vault-AGENTS.md`](templates/vault-AGENTS.md) — optional external-memory instructions.

Example minimal memory layout:

```text
projects/my-project/
├── AGENTS.md
├── 99-handoffs/
├── plans/    # optional
└── notes/    # optional
```

See [`examples/basic/vault-structure.md`](examples/basic/vault-structure.md) for a simple example.

## Claude Code compatibility

Claude Code commonly reads `CLAUDE.md`. To keep one shared instruction file, copy:

```text
templates/repo-CLAUDE.md -> CLAUDE.md
templates/repo-AGENTS.md -> AGENTS.md
```

The Claude template contains only:

```md
@AGENTS.md
```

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
    └── basic/
        └── vault-structure.md
```

## Rules of thumb

- Keep handoffs short enough to scan.
- Include exact file paths and useful commands.
- Do not store secrets, tokens, cookies, passwords, or API keys.
- Use project docs or your own `AGENTS.md` for project-specific memory paths.
