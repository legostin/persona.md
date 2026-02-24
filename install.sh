#!/bin/bash
set -e

SKILL_DIR="$HOME/.claude/skills/persona"
CMD_DIR="$HOME/.claude/commands/persona"

echo "Installing PERSONA.md skill for Claude Code..."
echo ""

# Create directories
mkdir -p "$SKILL_DIR"
mkdir -p "$CMD_DIR"
mkdir -p "$HOME/.persona/history"

# Copy skill
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

cp "$SCRIPT_DIR/SKILL.md" "$SKILL_DIR/SKILL.md"
cp "$SCRIPT_DIR/SPEC.md" "$SKILL_DIR/SPEC.md" 2>/dev/null || true
cp "$SCRIPT_DIR/commands/build.md" "$CMD_DIR/build.md"
cp "$SCRIPT_DIR/commands/update.md" "$CMD_DIR/update.md"
cp "$SCRIPT_DIR/commands/show.md" "$CMD_DIR/show.md"

echo "✓ Skill installed to $SKILL_DIR"
echo "✓ Commands installed to $CMD_DIR"
echo "✓ Persona directory created at ~/.persona/"
echo ""

# Check if CLAUDE.md exists and suggest adding persona line
CLAUDE_MD="$HOME/.claude/CLAUDE.md"
if [ -f "$CLAUDE_MD" ]; then
    if grep -q "persona" "$CLAUDE_MD" 2>/dev/null; then
        echo "✓ CLAUDE.md already references persona"
    else
        echo "Add this line to $CLAUDE_MD:"
        echo ""
        echo '  Read ~/.persona/PERSONA.md at the start of each session for user context.'
        echo ""
        read -p "Add it now? [y/N] " -n 1 -r
        echo
        if [[ $REPLY =~ ^[Yy]$ ]]; then
            echo "" >> "$CLAUDE_MD"
            echo "Read ~/.persona/PERSONA.md at the start of each session for user context." >> "$CLAUDE_MD"
            echo "Respect the disclosure_level specified in the file." >> "$CLAUDE_MD"
            echo "✓ Added to CLAUDE.md"
        fi
    fi
else
    echo "No ~/.claude/CLAUDE.md found."
    echo "Create one and add:"
    echo ""
    echo '  Read ~/.persona/PERSONA.md at the start of each session for user context.'
fi

echo ""
echo "Done. Open Claude Code and run: /persona:build"
