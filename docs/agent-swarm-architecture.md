# Agent Swarm Architecture

Based on Elvis' setup from OpenClaw + Codex/ClaudeCode Agent Swarm.

## Overview

Single human (CEO) orchestrating a fleet of AI coding agents.

## Architecture

```
Human (You)
    ↓
OpenClaw (Orchestrator)
    ↓
Codex/Claude Code (Workers)
    ↓
Git Worktrees (Isolation)
    ↓
GitHub PR → CI → Code Review → Merge
```

## Why This Works

- **Context is zero-sum**: Don't fill coding agents with business context
- **Specialization**: Each AI has exactly what it needs
- **Feedback loop**: Agent fails → orchestrator analyzes → adjusts prompt → respawns

## Components

### 1. Worktree Isolation
Each agent gets:
- Isolated git branch
- Separate node_modules
- Dedicated tmux session

### 2. Spawn Pattern
```bash
git worktree add ../feat-x -b feat/x origin/main
cd ../feat-x && npm install
tmux new-session -d -s "agent-feat-x"
```

### 3. Agent Flags

**Claude Code:**
```bash
claude --dangerously-skip-permissions -p "prompt"
```

**Codex:**
```bash
codex --dangerously-bypass-approvals-and-sandbox "prompt"
```

### 4. Monitoring

Not polling agents (expensive). Instead:
- Task registry in JSON
- Cron job every 10 min checks:
  - tmux sessions alive?
  - PRs open?
  - CI status via gh cli

### 5. Mid-Task Redirection

```bash
# Wrong direction
tmux send-keys -t agent-feat-x "Stop. Focus on API first" Enter

# Needs context
tmux send-keys -t agent-feat-x "Schema is in src/types/" Enter
```

## Definition of Done

For a PR to be considered complete:

- [ ] PR created
- [ ] Branch synced to main (no conflicts)
- [ ] CI passing (lint, types, unit tests, E2E)
- [ ] Codex review approved
- [ ] Claude Code review approved  
- [ ] Gemini review approved
- [ ] Screenshots included (if UI changes)

## Automated Code Review

Every PR gets 3 AI reviewers:

| Reviewer | Strength |
|----------|----------|
| Codex | Edge cases, logic errors, false positives very low |
| Gemini | Security, scalability |
| Claude Code | Validates what others flagged |

## Requirements

- RAM: 16GB = 4-5 agents max
- Each worktree = separate node_modules
- Agents run builds, type checks, tests in parallel

## Scripts

See `.claude-scripts/`:

- `spawn-agent.sh` - Create worktree + start agent
- `run-agent.sh` - Run with autonomous flags
- `check-agents.sh` - Monitor all agents
- `agent-msg.sh` - Redirect running agent

## Future Enhancements

- [ ] Auto-respawn failed agents (max 3 attempts)
- [ ] Cost tracking per agent
- [ ] Multi-repo support
- [ ] Telegram/Slack notifications
