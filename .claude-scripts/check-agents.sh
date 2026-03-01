#!/bin/bash
# Check status of all active agents

TASKS_FILE=~/.claude-swarm/active-tasks.json

if [ ! -f "$TASKS_FILE" ]; then
    echo "No active tasks"
    exit 0
fi

echo "🤖 Active Agents Status"
echo "======================"

jq -c '.[]' "$TASKS_FILE" 2>/dev/null | while read task; do
    ID=$(echo "$task" | jq -r '.id')
    SESSION=$(echo "$task" | jq -r '.tmuxSession')
    STATUS=$(echo "$task" | jq -r '.status')
    
    # Check if tmux session is alive
    if tmux has-session -t "$SESSION" 2>/dev/null; then
        TMUX_STATUS="🟢 running"
    else
        TMUX_STATUS="🔴 dead"
    fi
    
    echo "• $ID | $STATUS | $TMUX_STATUS"
done

echo ""
echo "📊 Summary"
echo "=========="
RUNNING=$(jq '[.[] | select(.status == "running")] | length' "$TASKS_FILE" 2>/dev/null || echo 0)
DONE=$(jq '[.[] | select(.status == "done")] | length' "$TASKS_FILE" 2>/dev/null || echo 0)
echo "Running: $RUNNING | Done: $DONE"
