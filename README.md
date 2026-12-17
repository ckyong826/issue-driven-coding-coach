# issue-driven-coding-coach

An Agent Skill that turns real software engineering tasks into an **active learning and delivery loop**, instead of passive AI code generation.

AI can write code quickly. But when the developer no longer understands the design, state transitions, or failure modes, that speed can create **understanding debt**. This skill helps developers retain engineering ownership without sacrificing AI assistance on routine work.

## How it works

1. **Ground the task** — Read the real issue, repository, or PR; establish acceptance criteria, change risk, and learning value.
2. **Design and contracts** — Understand trade-offs, define boundaries, and agree on which responsibilities belong to the developer versus AI.
3. **Implement the important slice** — The developer practices high-value logic; AI handles explicitly delegated work. No fixed percentage of human-written code and no premature solution spoilers.
4. **Review and verify** — Inspect the actual diff; identify evidence-backed defects, exercise normal and failure paths, and report test results and limitations.
5. **Failure-driven learning** — Predict what happens when something breaks, reason from evidence, and explain how to detect or recover from it.
6. **Handoff** — Capture decisions, verification, remaining risks, and topics the developer demonstrated, needed help with, or deferred.

Each applicable checkpoint pauses for the developer's contribution. An existing implementation or PR can start at review and understanding rather than replaying completed work.

## Choose your coaching mode

| Mode | Best for | Developer's role |
| --- | --- | --- |
| **Fast** | Familiar changes and deadline-driven delivery | Approve scope, review AI changes, explain key behavior |
| **Collaborative** (default) | Day-to-day engineering | Own design/contracts and the most valuable implementation slice |
| **Deep** | Unfamiliar systems or deliberate practice | Propose a design first, implement key logic and tests, investigate failures |

Mode determines **who does the work**. Change risk determines **what must be verified**. Fast mode does not waive high-risk correctness, independent review, or recovery checks.

The skill is a coaching workflow, not an enforced merge gate or a guarantee of correctness. Its effectiveness depends on the agent following the instructions and the quality of available repository evidence.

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

- An agent supporting Agent Skills with access to the project files.
- For GitHub issues or PRs, GitHub MCP or an authenticated GitHub CLI is recommended. If unavailable, provide the issue text and relevant code or diff.
- For implementation and test execution, a local checkout and the repository's normal development tools are recommended.

## Usage

Invoke the skill with an issue URL, issue number plus repository context, local task, or existing PR.

```text
Use issue-driven-coding-coach to guide me through https://github.com/owner/repo/issues/42.
Collaborative mode. I want to design and implement the core logic myself.
```

```text
Use issue-driven-coding-coach in Deep mode for this local bug.
Let me propose a solution first, and help me debug it with hints.
```

```text
Use issue-driven-coding-coach in Fast mode for this familiar change.
I delegate implementation to you, but I want to understand the important trade-offs and failure modes.
```

```text
用 issue-driven-coding-coach 带我理解这个 PR。先看真实 diff，再问我故障场景。
```

## Evaluation

See [evaluation scenarios](evals/scenarios.md) for repeatable, manual instruction-following checks across agents. They are not automated proof of learning outcomes.

## Repository Structure

```text
.
├── skills/
│   └── issue-driven-coding-coach/
│       └── SKILL.md
├── evals/
│   └── scenarios.md
├── install.sh
├── LICENSE
└── README.md
```

## License

MIT
