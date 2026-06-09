#!/bin/sh
# Claude Code status line — shows context %, 5hr limit, 7day limit, model, estimated cost.
# Uses Python (not jq) so it works on Mac and Windows without extra installs.

input=$(cat)

PY=""
for cand in python python3 py; do
    if command -v "$cand" >/dev/null 2>&1 && "$cand" -c "import sys" >/dev/null 2>&1; then
        PY="$cand"
        break
    fi
done
[ -z "$PY" ] && exit 0

CLAUDE_JSON="$input" "$PY" -c '
import os, json, sys

ESC = "\033"
RESET = ESC + "[0m"
GREEN, YELLOW, RED = ESC + "[0;32m", ESC + "[0;33m", ESC + "[0;31m"

try:
    d = json.loads(os.environ.get("CLAUDE_JSON", ""))
except Exception:
    raise SystemExit(0)

def get(path):
    cur = d
    for k in path:
        if not isinstance(cur, dict) or k not in cur:
            return None
        cur = cur[k]
    return cur

def pct(value, label):
    if value is None:
        return label + ": --"
    n = int(round(float(value)))
    c = RED if n >= 75 else YELLOW if n >= 50 else GREEN
    return "%s%s: %d%%%s" % (c, label, n, RESET)

ctx  = pct(get(["context_window", "used_percentage"]), "ctx")
five = pct(get(["rate_limits", "five_hour", "used_percentage"]), "5hr")
week = pct(get(["rate_limits", "seven_day", "used_percentage"]), "7day")

model = get(["model", "display_name"])
model_label = (GREEN + model + RESET) if model else "model: --"

cost = get(["cost", "total_cost_usd"])
cost_label = ("  " + GREEN + ("~$%.2f" % float(cost)) + RESET) if cost is not None else ""

sys.stdout.write("%s  |  %s  |  %s  |  %s%s" % (ctx, five, week, model_label, cost_label))
'
