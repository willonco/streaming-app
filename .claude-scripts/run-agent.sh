#!/bin/bash
# Run agent with proper flags for autonomous operation

AGENT_TYPE=${1:-"claude"}
PROMPT=$2

if [ -z "$PROMPT" ]; then
    echo "Usage: ./run-agent.sh <claude|codex> <prompt>"
    exit 1
fi

WORKDIR=$(pwd)

if [ "$AGENT_TYPE" = "claude" ]; then
    claude --dangerously-skip-permissions -p "$PROMPT"
elif [ "$AGENT_TYPE" = "codex" ]; then
    codex --dangerously-bypass-approvals-and-sandbox "$PROMPT"
else
    echo "Unknown agent: $AGENT_TYPE"
    exit 1
fi
