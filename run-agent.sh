#!/bin/bash

# Check if API key is set
if [ -z "$ANTHROPIC_API_KEY" ]; then
    echo "Error: ANTHROPIC_API_KEY environment variable is not set."
    echo ""
    echo "Please set it first:"
    echo "  export ANTHROPIC_API_KEY=\"your-api-key-here\""
    echo ""
    echo "Then run this script again."
    exit 1
fi

# Run the agent you specify
if [ -z "$1" ]; then
    echo "Usage: ./run-agent.sh [chat|read|list_files|bash_tool|edit_tool]"
    echo ""
    echo "Available agents:"
    echo "  chat        - Basic chatbot"
    echo "  read        - Chat + read files"
    echo "  list_files  - Chat + read + list files"
    echo "  bash_tool   - Chat + read + list + run bash commands"
    echo "  edit_tool   - Chat + read + list + bash + edit files"
    echo ""
    echo "You can also run with verbose mode:"
    echo "  ./run-agent.sh chat --verbose"
    exit 1
fi

AGENT="$1"
VERBOSE="${2:-}"

if [ -f "./$AGENT" ]; then
    echo "Starting $AGENT agent..."
    echo "Type your questions and press Enter. Use Ctrl+C to quit."
    echo ""
    ./"$AGENT" $VERBOSE
else
    echo "Agent '$AGENT' not found. Available: chat, read, list_files, bash_tool, edit_tool"
    exit 1
fi
