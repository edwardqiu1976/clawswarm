---
name: clawswarm
description: Multi-agent swarm orchestration with integrated development workflows for OpenClaw — combines ClawTeam with Superpowers skills. Use when building, researching, or debugging projects that benefit from parallel agents and structured development processes.
---

# ClawSwarm: OpenClaw Multi-Agent Development Swarm

Combines **ClawTeam** (orchestration) + **Superpowers** (development workflows) for OpenClaw.

## When to Use This Skill

- Building a new feature/module with multiple agents
- Research tasks that need parallel exploration
- Debugging issues systematically
- Code review and verification flows
- Any task that can be split into parallel subtasks

## Architecture

```
OpenClaw Gateway
    ↓
ClawSwarm (this skill)
    ↓
┌─────────────────────────────────────────────┐
│            ClawTeam Orchestrator            │
│  (spawn, inbox, board, dependencies)       │
└─────────────────────────────────────────────┘
    ↓
┌──────────┬──────────┬──────────┬──────────┐
│ brain-   │ writing-│  test-   │systematic│
│ storming │  plans  │   driven│debugging│
│  skill  │  skill  │  skill  │  skill  │
└──────────┴──────────┴──────────┴──────────┘
    ↓
[Worker Agents] → Isolated git worktrees
    ↓
Inbox coordination + Board monitoring
```

## Workflow Templates

### 1. Standard Build
```
Build [feature/module] with proper planning, TDD, and verification.
```
→ Leader spawns: planner (writing-plans), implementer (TDD), verifier (verification)

### 2. Research Task
```
Research [topic] across multiple angles in parallel.
```
→ Leader spawns: researcher × N, each with different search strategy

### 3. Debug Flow
```
Debug and fix [issue] systematically.
```
→ Leader spawns: investigator (systematic-debugging), fixer, verifier

### 4. Code Review
```
Review [PR/changes] with full review workflow.
```
→ Leader spawns: reviewer (receiving-code-review), requester

## Available Sub-Skills

| Skill | Purpose | Trigger Keywords |
|-------|--------|------------------|
| brainstorming | Ideation, exploration | "brainstorm", "ideas", "explore" |
| writing-plans | Task planning | "plan", "approach", "how to" |
| test-driven-development | TDD workflow | "test", "TDD", "write tests" |
| systematic-debugging | Debug workflow | "debug", "fix", "issue", "error" |
| receiving-code-review | Review workflow | "review", "check code" |
| verification-before-completion | Final verify | "verify", "complete", "done" |
| finishing-a-development-branch | Cleanup/merge | "finish", "merge", "cleanup" |

## Commands

### Create a Team
```bash
clawteam spawn --team my-team --agent-name worker1 --task "Task description"
```

### Check Status
```bash
clawteam board show
clawteam task list my-team
```

### Send Message
```bash
clawteam inbox send my-team worker1 "Message"
clawteam inbox broadcast my-team "Team message"
```

### Merge Results
```bash
clawteam workspace merge my-team worker1
```

## Integration with OpenClaw

This skill integrates with OpenClaw's native capabilities:

- **Memory**: Use OpenClaw memory for cross-session context
- **Channels**: Run swarms from any OpenClaw channel
- **Skills**: Leverage all installed OpenClaw skills
- **Subagents**: Can spawn OpenClaw subagents via sessions_spawn

## Example Prompts

### Build Example
> "Build a user authentication module with login, register, and password reset. Use clawswarm to spawn 3 agents: one for planning, one for implementation with TDD, one for verification."

### Research Example
> "Research the best practices for React performance optimization. Use clawswarm to spawn 4 researchers exploring different angles: useMemo/useCallback, lazy loading, virtualization, and caching."

### Debug Example
> "Fix the authentication timeout issue. Use clawswarm to debug systematically: one agent investigates, one implements fix, one verifies."

## Requirements

1. **ClawTeam installed**: `pip install -e git+https://github.com/edwardqiu1976/ClawTeam-OpenClaw.git`
2. **Superpowers skills**: Available in `skills/` subdirectory
3. **OpenClaw**: Running with exec approvals configured

## Security

- Agents run in isolated git worktrees
- No direct file system access to other agents' workspaces
- Communication via ClawTeam inbox only
- Execution via approved clawteam commands only