# ClawSwarm

Multi-agent swarm orchestration with integrated development workflows for **OpenClaw** — combines **ClawTeam** (orchestration) + **Superpowers** (development workflows).

## Why ClawSwarm?

| Component | What it Provides |
|-----------|-----------------|
| **OpenClaw** | Multi-channel AI gateway, memory, skills system |
| **ClawTeam** | Multi-agent spawn, coordination, git worktree isolation |
| **Superpowers** | Structured development workflows (TDD, planning, debugging) |
| **ClawSwarm** | Glue that makes them work together |

## Quick Start

### 1. Install Prerequisites

```bash
# Install ClawTeam (OpenClaw fork)
git clone https://github.com/edwardqiu1976/ClawTeam-OpenClaw.git
cd ClawTeam-OpenClaw
pip install -e .

# Copy the skill to OpenClaw
mkdir -p ~/.openclaw/workspace/skills/clawteam
cp skills/openclaw/SKILL.md ~/.openclaw/workspace/skills/clawteam/

# Setup exec approvals
openclaw approvals allowlist add --agent "*" "*/clawteam"
```

### 2. Install ClawSwarm

```bash
# This repository
git clone https://github.com/edwardqiu1976/clawswarm.git ~/.openclaw/workspace/clawswarm
```

### 3. Use It

From any OpenClaw channel:

> "Build a user auth module. Use clawswarm to spawn 3 agents: planner, implementer with TDD, verifier."

## Project Structure

```
clawswarm/
├── SKILL.md              # Main skill orchestration
├── skills/
│   ├── brainstorming/   # Superpowers brainstorming
│   ├── writing-plans/ # Superpowers planning
│   ├── test-driven-development/
│   ├── systematic-debugging/
│   ├── receiving-code-review/
│   └── verification-before-completion/
├── scripts/
│   └── install.sh    # Installation script
└── README.md
```

## Available Workflows

| Workflow | Agents | Purpose |
|----------|-------|----------|
| **Build** | planner + implementer + verifier | Standard feature development |
| **Research** | researcher × N | Parallel exploration |
| **Debug** | investigator + fixer + verifier | Systematic debugging |
| **Review** | reviewer + requester | Code review flow |

## Example Usage

### Build a Feature
```
User: "Build auth module with login/register"
→ ClawSwarm activates
→ Spawns planner agent (writing-plans skill)
→ Spawns implementer agent (TDD skill)
→ Spawns verifier agent (verification skill)
→ Coordinates via inbox
→ Merges results
```

### Research a Topic
```
User: "Research React performance"
→ ClawSwarm activates
→ Spawns 4 researcher agents
→ Each explores different angle
→ Synthesizes findings
```

## Documentation

- [ClawTeam Docs](https://github.com/edwardqiu1976/ClawTeam-OpenClaw)
- [Superpowers](https://github.com/edwardqiu1976/superpowers)
- [OpenClaw Docs](https://docs.openclaw.ai)

## License

MIT