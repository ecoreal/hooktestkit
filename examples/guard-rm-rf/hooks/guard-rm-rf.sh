#!/usr/bin/env bash
# PreToolUse hook: refuse Bash commands that contain a recursive force-delete.
# Reads the Claude Code payload on stdin; exit 2 blocks the tool call.
command=$(node -e 'let s="";process.stdin.on("data",d=>s+=d).on("end",()=>{try{console.log(JSON.parse(s).tool_input.command||"")}catch{}})')
case "$command" in
  *"rm -rf"*|*"rm -fr"*|*"rm -r -f"*|*"rm -f -r"*)
    echo "guard-rm-rf: blocked destructive delete → $command" >&2
    exit 2 ;;
  *) exit 0 ;;
esac
