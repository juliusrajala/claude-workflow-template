#!/bin/bash

# Create new collaboration from template
# Creates a timestamped copy of the template with user-provided label

echo "🤝 Create New Collaboration"
echo "==========================="
echo

# Get label from user
read -p "Enter a label for this collaboration: " label

# Validate label is not empty
if [[ -z "$label" ]]; then
    echo "❌ Label cannot be empty"
    exit 1
fi

# Generate timestamp and filename
timestamp=$(date +"%Y%m%d%H%M%S")
# Convert label to lowercase and replace spaces/special chars with underscores
clean_label=$(echo "$label" | tr '[:upper:]' '[:lower:]' | sed 's/[^a-z0-9]/_/g')
filename="claude_collaborations/${timestamp}_${clean_label}.md"

# Check if template exists
if [[ ! -f "collaboration-template.md" ]]; then
    echo "❌ Template file 'collaboration-template.md' not found"
    exit 1
fi

# Create output directory if it doesn't exist
mkdir -p claude_collaborations

# Copy template to new file
cp "collaboration-template.md" "$filename"

# Add creation timestamp to the bottom
echo "" >> "$filename"
echo "*Created: $(date)*" >> "$filename"

echo
echo "✅ Created: $filename"
echo "📝 Edit this file to customize for your collaboration"