#!/bin/sh
# Installs the Claude Code status line on Mac or Linux.
# Run once per machine: sh install.sh

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
CLAUDE_DIR="$HOME/.claude"
SETTINGS="$CLAUDE_DIR/settings.json"

mkdir -p "$CLAUDE_DIR"

# Copy the statusline script
cp "$SCRIPT_DIR/statusline-command.sh" "$CLAUDE_DIR/statusline-command.sh"
chmod +x "$CLAUDE_DIR/statusline-command.sh"

# Wire it into settings.json
if [ ! -f "$SETTINGS" ]; then
    echo '{
    "statusLine": {
        "type": "command",
        "command": "sh ~/.claude/statusline-command.sh"
    }
}' > "$SETTINGS"
    echo "Created $SETTINGS"
else
    # Check if statusLine is already there
    if grep -q '"statusLine"' "$SETTINGS"; then
        echo "statusLine already present in $SETTINGS — skipping (edit manually if needed)"
    else
        # Back up and inject the statusLine block
        cp "$SETTINGS" "$SETTINGS.bak.$(date +%Y%m%d%H%M%S)"
        python3 -c "
import json, sys
with open('$SETTINGS') as f:
    d = json.load(f)
d['statusLine'] = {'type': 'command', 'command': 'sh ~/.claude/statusline-command.sh'}
with open('$SETTINGS', 'w') as f:
    json.dump(d, f, indent=4)
print('Added statusLine to $SETTINGS')
"
    fi
fi

echo ""
echo "Done. Restart Claude Code — you should see:"
echo "  ctx: 0%  |  5hr: 0%  |  7day: 0%  |  claude-sonnet-4-6  ~\$0.00"
