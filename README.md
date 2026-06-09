# claude-statusline

Adds a status bar to Claude Code showing context usage, rate limits, model, and estimated session cost.

```
ctx: 12%  |  5hr: 8%  |  7day: 3%  |  claude-sonnet-4-6  ~$0.14
```

Color codes: green = fine, yellow = 50%+, red = 75%+.

## Install (Mac / Linux)

```bash
git clone https://github.com/robinlemon2005/claude-statusline.git
cd claude-statusline
sh install.sh
```

Restart Claude Code. The status bar appears below the input prompt.

## Install (Windows)

1. Install [Git for Windows](https://git-scm.com/download/win) (provides Git Bash).
2. Open Git Bash and run:
   ```bash
   git clone https://github.com/robinlemon2005/claude-statusline.git
   cd claude-statusline
   sh install.sh
   ```
3. If `python` isn't on your PATH, install Python from [python.org](https://python.org) and re-run.
4. Restart Claude Code.

## What it shows

| Field | Description |
|---|---|
| `ctx` | How full the current context window is |
| `5hr` | 5-hour rate limit usage |
| `7day` | 7-day rate limit usage |
| Model name | Which Claude model is active |
| `~$X.XX` | Estimated session cost (client-side estimate — may differ from actual bill) |

## Requirements

- Claude Code CLI
- Python 3 (standard on Mac/Linux; install from python.org on Windows)
