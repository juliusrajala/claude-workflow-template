# Claude Workflow

A simple workflow system for managing collaborative sessions with Claude Code using structured templates.

## Requirements

- Bash shell
- Claude Code CLI tool installed and configured
- `ls`, `cat`, `date` commands (standard on Unix systems)

## Usage

### Creating a New Collaboration

```bash
./new-collab.sh
```

This script will:
1. Prompt you for a collaboration label
2. Create a timestamped file in `claude_collaborations/` folder
3. Copy the collaboration template with your session details

### Starting a Collaboration

```bash
# Start with the most recent collaboration file
./start-collab.sh

# Or specify a particular file
./start-collab.sh my_collaboration_file.md
./start-collab.sh claude_collaborations/20250813110601_create_readme.md
```

This script will pipe the collaboration file content to Claude Code, allowing you to work together on the defined task.

## Files

- `collaboration-template.md` - Template file with structured sections for collaboration planning
- `new-collab.sh` - Script to create new collaboration sessions
- `start-collab.sh` - Script to start Claude with a collaboration file
- `claude_collaborations/` - Directory containing timestamped collaboration files