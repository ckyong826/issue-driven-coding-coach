# issue-driven-coding-coach

An Agent Skill that turns any GitHub issue into an **active engineering loop** instead of passive AI code generation.

Instead of letting an AI dump a full implementation and walking you through it afterward, this skill keeps architectural ownership in your hands:

1. **Ground Context & Trade-offs** — Reads the real issue and repo via GitHub MCP, defines explicit non-goals, and presents two contrasting design options for *you* to decide.
2. **You Write the Skeleton** — You define the package layout, data structures, interfaces, and boundaries (`TODO` bodies). The AI reviews it like a strict Staff/Senior Engineer.
3. **You Write the Core 10–20% Logic** — The AI isolates the highest-leverage business logic (state transitions, invariants, concurrency, error recovery) and gives you only constraints and edge cases—no spoilers. Boilerplate can still be delegated.
4. **Strict Code Review Loop** — The AI raises specific bugs, edge cases, and design questions without rewriting your code for you, iterating until there are no blocking issues.

## Install

### Option 1: `skills` CLI (Recommended)

Works with Claude Code, Codex, Gemini CLI, OpenCode, Cursor, and any agent supporting the Agent Skills standard:

```bash
npx skills add ckyong826/issue-driven-coding-coach
```

### Option 2: One-line Shell Installer (No Node.js required)

Automatically detects `~/.agents`, `~/.claude`, `~/.codex`, and `~/.gemini` and installs the skill:

```bash
curl -fsSL https://raw.githubusercontent.com/ckyong826/issue-driven-coding-coach/main/install.sh | sh
```

Or install into a specific location:

```bash
# Project-local (.agents/skills/issue-driven-coding-coach)
curl -fsSL https://raw.githubusercontent.com/ckyong826/issue-driven-coding-coach/main/install.sh | sh -s -- --project

# Custom directory
curl -fsSL https://raw.githubusercontent.com/ckyong826/issue-driven-coding-coach/main/install.sh | sh -s -- --target ~/.claude/skills
```

### Option 3: Manual

Copy `skills/issue-driven-coding-coach/` into your agent's skills directory (for example `~/.claude/skills/`, `~/.codex/skills/`, `~/.gemini/skills/`, or `.agents/skills/`).

## Prerequisites

- **GitHub MCP Server** connected to your AI client so the agent can read issues, comments, and repository files directly.

## Usage

Share a GitHub issue URL or number and invoke the skill:

```text
Use issue-driven-coding-coach to guide me through https://github.com/owner/repo/issues/42. Start with step 1.
```

```text
用 issue-driven-coding-coach 带我做 https://github.com/owner/repo/issues/42，先从第一步开始。
```

## Repository Structure

```text
.
├── skills/
│   └── issue-driven-coding-coach/
│       └── SKILL.md
├── install.sh
├── LICENSE
└── README.md
```

## License

MIT
