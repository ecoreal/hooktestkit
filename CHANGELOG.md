# Changelog

## 0.2.0 — Unreleased

- **English-first CLI.** All output and help text are now in English; the Chinese README remains as `README.zh-CN.md`.
- **Fidelity fix.** Hooks now run with the project directory as the working directory and `CLAUDE_PROJECT_DIR` set, exactly as Claude Code does, so hooks written as `"$CLAUDE_PROJECT_DIR/hooks/x.sh"` resolve correctly instead of failing with a false negative.
- **Example project.** `examples/guard-rm-rf/` — a `PreToolUse` hook that blocks recursive force-deletes, plus the settings that register it.
- **README demo.** A recorded terminal session shows `run-config` and `run --expect-exit 2` end to end; the usage example no longer asserts an exit code and a JSON decision at the same time (they are alternative mechanisms in Claude Code).
- Regression test for cwd and environment propagation to the hook subprocess.

## 0.1.0

- `run`, `run-config`, `list-hooks`, `list-events`; fixture payloads for every documented event; exit-code, decision and stdout assertions; zero dependencies, read-only.
