# claude-auto-wrapper

A small Bash wrapper for Claude Code that auto-retries after rate limits and resumes your latest session.

## What it does

- Runs Claude in an interactive pseudo-terminal (so normal chat UX works).
- Detects rate-limit responses from Claude output.
- Parses wait durations (hours/minutes/seconds) when present.
- Adds a small safety buffer (+20s), waits, and retries.
- Retries using `claude -c` so it continues the previous conversation.

## Install

```bash
cd ~/Programs/claude-auto-wrapper
bash scripts/install.sh
source ~/.bashrc
```

## Usage

Start normally:

```bash
claude-auto
```

Resume latest session right away:

```bash
claude-auto -c
```

## Notes

- Do not use `claude-auto resume`; `resume` is treated as prompt text, not a resume flag.
- If no wait duration can be parsed from output, it falls back to 960 seconds.

## Requirements

- Bash
- `script` utility from `util-linux`
- Claude CLI available as `claude` in PATH
