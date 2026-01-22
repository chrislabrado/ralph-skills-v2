#!/bin/bash
# Ralph Skills Installer for Linux/macOS
# Usage: ./install.sh /path/to/your/project

set -e

if [ -z "$1" ]; then
    echo "Usage: ./install.sh <project-path>"
    echo "Example: ./install.sh /home/user/my-project"
    exit 1
fi

PROJECT_PATH="$1"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Validate project path
if [ ! -d "$PROJECT_PATH" ]; then
    echo "Error: Project path does not exist: $PROJECT_PATH"
    exit 1
fi

CLAUDE_DIR="$PROJECT_PATH/.claude"
COMMANDS_DIR="$CLAUDE_DIR/commands"
EXTERNAL_SKILLS_DIR="$CLAUDE_DIR/external-skills/vega"

echo "Creating directories..."
mkdir -p "$COMMANDS_DIR"
mkdir -p "$EXTERNAL_SKILLS_DIR"

echo "Copying command files..."
cp "$SCRIPT_DIR/commands/"* "$COMMANDS_DIR/"

echo "Copying external skill files..."
cp "$SCRIPT_DIR/external-skills/vega/"* "$EXTERNAL_SKILLS_DIR/"

# Handle skills.json
TARGET_SKILLS_JSON="$CLAUDE_DIR/skills.json"

if [ -f "$TARGET_SKILLS_JSON" ]; then
    echo "Warning: skills.json already exists. Backing up to skills.json.bak"
    cp "$TARGET_SKILLS_JSON" "$TARGET_SKILLS_JSON.bak"
    echo "You may need to manually merge the Ralph skills into your existing skills.json"
else
    cp "$SCRIPT_DIR/skills.json" "$TARGET_SKILLS_JSON"
fi

echo ""
echo "Ralph Skills installed successfully!"
echo ""
echo "Installed to: $CLAUDE_DIR"
echo ""
echo "Next steps:"
echo "  1. Restart Claude Code to load new skills"
echo "  2. Verify with: /ralph --help"
echo "  3. List skills with: /skill list"
echo ""
