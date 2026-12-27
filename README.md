<div align="center">

# 🪝 hooktestkit

**Claude Code hooks have no test runner. Now they do.**

[![CI](https://github.com/ecoreal/hooktestkit/actions/workflows/ci.yml/badge.svg)](https://github.com/ecoreal/hooktestkit/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-3fb96f.svg)](LICENSE)
[![node](https://img.shields.io/badge/node-%E2%89%A518.17-339933)](package.json)
[![dependencies](https://img.shields.io/badge/dependencies-0-339933)](package.json)
[![tests](https://img.shields.io/badge/tests-16-5ba1f0)](#development)

[中文说明](README.zh-CN.md)

<img src="docs/demo.gif" alt="hooktestkit replaying a PreToolUse hook: run-config shows it will fire, run feeds it an rm -rf payload and asserts exit code 2" width="100%">

```console
$ hooktestkit run-config --event PreToolUse

🪝 PreToolUse · 1 hook(s) will fire (sample "Bash")
  ok  bash "$CLAUDE_PROJECT_DIR/hooks/guard-rm-rf.sh"  ← project · 10s

  1/1 passed · assertions: hooktestkit run --help
```

Hook authors can only test by opening a real Claude Code session — and "my
hook doesn't fire" is the #1 troubleshooting FAQ. hooktestkit replays any hook
against fixture payloads: real stdin JSON, real exit codes, real JSON
decisions, pass/fail assertions — locally or in CI.

- **`run`** — one hook command + one fixture payload → exit code, stdout,
  stderr, parsed `{"decision":...}` outcome, timing, with TDD assertions
- **`run-config`** — replay every hook configured in your settings for an
  event, respecting matchers, and see which pass
- **`list-hooks` / `list-events`** — the four settings layers flattened, and
  the event registry with documented payload fields
- **Zero dependencies** · offline · nothing is ever modified

## Install

```bash
npm install -g github:ecoreal/hooktestkit   # straight from Git — works today
# or run once, install nothing:
npx github:ecoreal/hooktestkit list-events
# after the first npm release: npm install -g hooktestkit
```

## Usage

```bash
# TDD a hook: fixture in, assertions out (exit code 1 on mismatch)
hooktestkit run "bash ./hooks/guard-rm-rf.sh" \
  --event PreToolUse --tool Bash \
  --input '{"tool_input":{"command":"rm -rf /"}}' \
  --expect-exit 2

# Hooks that answer with a JSON decision instead of exit code 2:
hooktestkit run "node ./hooks/ask-first.js" --input @fixtures/write.json \
  --expect-decision ask

# Will my configured hooks fire, and do they pass?
hooktestkit run-config --event SessionStart
hooktestkit run-config --event PreToolUse --matcher-sample "Bash"

# Inventory
hooktestkit list-hooks            # every hook across the four settings layers
hooktestkit list-events           # event registry + payload fields
```

Hooks run the way Claude Code runs them: the payload arrives as JSON on stdin,
the working directory is the project, and `CLAUDE_PROJECT_DIR` is set, so
`"$CLAUDE_PROJECT_DIR/hooks/x.sh"` in your settings resolves exactly as in a
real session.

## Example: block `rm -rf`

[`examples/guard-rm-rf/`](examples/guard-rm-rf/) is a complete project with a
`PreToolUse` hook and the `.claude/settings.json` that registers it:

```bash
cd examples/guard-rm-rf
hooktestkit run-config --event PreToolUse          # the hook fires and passes
hooktestkit run "bash hooks/guard-rm-rf.sh" \
  --input '{"tool_input":{"command":"rm -rf /tmp/data"}}' --expect-exit 2
```

The second command prints `exitCode: 2 (blocking)`, the hook's stderr, and
`✓ all assertions passed` — the red/green loop for hooks, without opening a
Claude Code session.

## The read-only guarantees

hooktestkit spawns **your hook command** — that's the point — and nothing
else. It never writes to Claude Code's directories, never edits settings, and
never touches the network. The only file it writes is one you asked for.

## Development

```bash
git clone https://github.com/ecoreal/hooktestkit && cd hooktestkit
npm test          # 16 tests with real subprocess replays, offline
```

CI: Ubuntu/macOS/Windows × Node 18/20/22/24.

## Roadmap

- [ ] `hooktestkit snapshot` — capture a real session's hook payloads as fixtures
- [ ] `--update-snapshots` workflow for hook regression suites
- [ ] Prompt-type and MCP-tool hook support

## License

MIT © 2026 [Jerry Lee (ecoreal)](https://github.com/ecoreal)
