#!/bin/bash
# Send message to running agent

SESSION=$1
MESSAGE=$2

if [ -z "$SESSION" ] || [ -z "$MESSAGE" ]; then
    echo "Usage: ./agent-msg.sh <session-name> <message>"
    exit 1
fi

tmux send-keys -t "$SESSION" "$MESSAGE" Enter
echo "✅ Sent to $SESSION: $MESSAGE"
