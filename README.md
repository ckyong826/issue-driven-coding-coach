# Own Your Code

> AI writes the code. You own the engineering.

<img width="1774" height="887" alt="Own Your Code" src="https://github.com/user-attachments/assets/207ee5a0-1e7b-4a24-bd0c-d27f64ebb374" />

An Agent Skill that turns real software engineering tasks into an **active learning and delivery loop**, instead of passive AI code generation.

AI can write code quickly. But when the developer no longer understands the design, state transitions, or failure modes, that speed can create **understanding debt**. This skill helps developers retain engineering ownership without sacrificing AI implementation speed.

## Two automatically selected workflows

| Input / intent | Workflow | Human role |
| --- | --- | --- |
| Spec, issue, ticket, implementation request | Development | Design, skeleton and forward pseudocode |
| PR URL or PR number, understand/review existing changes | PR Understanding | Reconstruct actual logic with reverse pseudocode and reason about failures |

Explicit intent overrides the artifact type. A bare ambiguous number is resolved using repository context or a short clarification. Fast, Collaborative (default), and Deep remain depth settings, not additional workflow modes.

PR Understanding is read-only by default: ground the actual PR revision and linked requirements, explain before/after architecture and execution flow, ask the learner to reconstruct core pseudocode, validate it against source, discuss failure scenarios, and independently review correctness. Report engineering readiness separately from demonstrated human understanding.

## How Development works

1. **Ground the task** — Read the real issue, repository, or PR; establish acceptance criteria, change risk, and learning value.
2. **Design and contracts** — Understand trade-offs, define boundaries, and agree on which responsibilities belong to the developer versus AI.
3. **Pseudocode first, then implementation** — By default, the developer writes the skeleton/contracts and pseudocode for core logic. AI reviews them, challenges missing cases, and implements the approved behavior (including core code and tests). Deep mode reserves core production code for the learner.
4. **Review and verify** — Inspect the actual diff; identify evidence-backed defects, exercise normal and failure paths, and report test results and limitations.
5. **Failure-driven learning** — Predict what happens when something breaks, reason from evidence, and explain how to detect or recover from it.
6. **Handoff** — Capture decisions, verification, remaining risks, and topics the developer demonstrated, needed help with, or deferred.

Each applicable checkpoint pauses for the developer's contribution. An existing implementation or PR can start at review and understanding rather than replaying completed work.

## Choose your coaching depth

| Mode | Best for | Developer's role |
| --- | --- | --- |
| **Fast** | Familiar changes and deadline-driven delivery | Approve scope, review AI changes, explain key behavior |
| **Collaborative** (default) | Day-to-day engineering | Write the skeleton/contracts and core pseudocode; AI implements the approved logic |
| **Deep** | Unfamiliar systems or deliberate practice | Propose a design first, implement key logic and tests, investigate failures |

In the default mode, the developer owns the algorithm and engineering decisions, not the syntax. AI must not implement a nontrivial change before the learner's skeleton and pseudocode have been reviewed and approved, and must request approval for semantic deviations. A short flow or decision table can serve as pseudocode; a small bug fix does not require artificial architecture.

In Development, depth determines **who does the work**. In PR Understanding, depth determines walkthrough and reverse-pseudocode coverage; no production coding is required. Change risk determines **what must be verified**. Fast mode does not waive high-risk correctness, independent review, or recovery checks.

The skill is a coaching workflow, not an enforced merge gate or a guarantee of correctness. Its effectiveness depends on the agent following the instructions and the quality of available repository evidence.

## Install

### Option 1: `skills` CLI (Recommended)

Works with Claude Code, Codex, Gemini CLI, OpenCode, Cursor, and any agent supporting the Agent Skills standard:

```bash
npx skills add ckyong826/own-your-code
```

### Option 2: One-line Shell Installer (No Node.js required)

Automatically detects `~/.agents`, `~/.claude`, `~/.codex`, and `~/.gemini` and installs the skill:

```bash
curl -fsSL https://raw.githubusercontent.com/ckyong826/own-your-code/main/install.sh | sh
```

Or install into a specific location:

```bash
# Project-local (.agents/skills/issue-driven-coding-coach)
curl -fsSL https://raw.githubusercontent.com/ckyong826/own-your-code/main/install.sh | sh -s -- --project

# Custom directory
curl -fsSL https://raw.githubusercontent.com/ckyong826/own-your-code/main/install.sh | sh -s -- --target ~/.claude/skills
```

### Option 3: Manual

Copy `skills/own-your-code/` into your agent's skills directory (for example `~/.claude/skills/`, `~/.codex/skills/`, `~/.gemini/skills/`, or `.agents/skills/`).

### Upgrading from `issue-driven-coding-coach`

The skill has been renamed to `own-your-code`; the GitHub repository has also moved to `ckyong826/own-your-code`. Install the new skill using one of the methods above, verify it is available, and disable/remove the old skill through the manager that installed it. For manual installations, move the old skill folder out of the agent's skills directory into a backup location. Do not leave both copies active: they may trigger the same coaching workflow. The shell installer warns if the old folder exists and does not delete it or modify its contents.

If you have local customizations, preserve them before removing the old skill. Future invocations should use `own-your-code`.

## Prerequisites

- An agent supporting Agent Skills with access to the project files.
- For GitHub issues or PRs, GitHub MCP or an authenticated GitHub CLI is recommended. If unavailable, provide the issue text and relevant code or diff.
- For implementation and test execution, a local checkout and the repository's normal development tools are recommended.

## Usage

Invoke the skill with an issue URL, issue number plus repository context, local task, or existing PR.

```text
Use own-your-code to guide me through https://github.com/owner/repo/issues/42.
I want to draft the skeleton and core pseudocode. Review them, then implement the approved logic.
```

```text
Use own-your-code in Deep mode for this local bug.
Let me propose a solution first, and help me debug it with hints.
```

```text
Use own-your-code in Fast mode for this familiar change.
I delegate implementation to you, but I want to understand the important trade-offs and failure modes.
```

```text
用 own-your-code 带我理解这个 PR。先看真实 diff，再问我故障场景。
```

## Evaluation

See [evaluation scenarios](evals/scenarios.md) for repeatable, manual instruction-following checks across agents. They are not automated proof of learning outcomes.

## Repository Structure

```text
.
├── skills/
│   └── own-your-code/
│       └── SKILL.md
├── evals/
│   └── scenarios.md
├── install.sh
├── LICENSE
└── README.md
```

## License

MIT
