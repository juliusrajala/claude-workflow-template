#!/bin/bash

# Start Claude collaboration with specified file or latest one

# Check if a filename was provided as argument
if [[ -n "$1" ]]; then
    # If it's just a filename, assume it's in claude_collaborations folder
    if [[ "$1" != */* ]]; then
        target_file="claude_collaborations/$1"
    else
        target_file="$1"
    fi
    
    if [[ ! -f "$target_file" ]]; then
        echo "❌ File not found: $target_file"
        exit 1
    fi
else
    # Get the most recent timestamped file from claude_collaborations folder
    target_file=$(ls -t claude_collaborations/[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]_*.md 2>/dev/null | head -n1)
    
    if [[ -z "$target_file" ]]; then
        echo "❌ No collaboration files found"
        echo "💡 Use: $0 <filename> or create one with ./new-collab.sh"
        exit 1
    fi
fi

echo
echo "🤝 Starting Claude collaboration with: $(basename "$target_file")"
echo "=============================================="
cat "$target_file" | claude