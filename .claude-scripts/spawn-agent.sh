#!/bin/bash
# Spawn a coding agent in isolated worktree

set -e

BRANCH_NAME=$1
AGENT_TYPE=${2:-"claude"}  # claude, codex
PROMPT=$3

if [ -z "$BRANCH_NAME" ] || [ -z "$PROMPT" ]; then
    echo "Usage: ./spawn-agent.sh <branch-name> <agent-type> <prompt>"
    exit 1
fi

WORKTREE_PATH="../workspace-${BRANCH_NAME}"
REPO_DIR=$(pwd)

echo "📦 Creating worktree for: $BRANCH_NAME"

# Create worktree
git worktree add "$WORKTREE_PATH" -b "$BRANCH_NAME" origin/main 2>/dev/null || {
    echo "Worktree already exists, using existing..."
    cd "$WORKTREE_PATH"
    git checkout "$BRANCH_NAME"
}

cd "$WORKTREE_PATH"

# Install deps if needed
if [ ! -d "node_modules" ]; then
    echo "📦 Installing dependencies..."
    npm install 2>/dev/null || true
fi

# Create tmux session
SESSION_NAME="agent-${BRANCH_NAME}"
tmux new-session -d -s "$SESSION_NAME" -c "$(pwd)" 2>/dev/null || {
    echo "Session exists, killing old..."
    tmux kill-session -t "$SESSION_NAME" 2>/dev/null || true
    tmux new-session -d -s "$SESSION_NAME" -c "$(pwd)"
}

# Update task registry
TASK_JSON=$(cat <<TASK
{
  "id": "${BRANCH_NAME}",
  "tmuxSession": "${SESSION_NAME}",
  "agent": "${AGENT_TYPE}",
  "startedAt": $(date +%s000),
  "status": "running"
}
TASK
)

mkdir -p ~/.claude-swarm
echo "$TASK_JSON" | jq "." > ~/.claude-swarm/active-tasks.json

echo "✅ Agent spawned: $SESSION_NAME"
echo "   Worktree: $(pwd)"
echo "   Monitor: tmux attach -t $SESSION_NAME"
