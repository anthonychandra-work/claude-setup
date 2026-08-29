#!/bin/bash
# Blocks test-file modification while a fix task is active — via Edit/Write
# AND via Bash-mediated writes (python/sed -i/redirects/etc).
# Toggle: touch .claude/flags/fix-task   |   rm .claude/flags/fix-task
FLAG="${CLAUDE_PROJECT_DIR:-.}/.claude/flags/fix-task"
[ -f "$FLAG" ] || exit 0

input=$(cat)
TEST_PAT='(^|/)(tests?|__tests__|spec)(/|$)|\.(test|spec)\.[a-zA-Z]+'

path=$(printf '%s' "$input" | sed -n 's/.*"file_path"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' | head -n1)

# --- Edit/Write tools: judge the target path ---
if [ -n "$path" ]; then
  if printf '%s' "$path" | grep -qE "$TEST_PAT"; then
    echo "Blocked: test files are locked during a fix task (.claude/flags/fix-task exists). Fix the code, not the test." >&2
    exit 2
  fi
  exit 0
fi

# --- Bash tool: block commands that reference a test path AND can write ---
cmd=$(printf '%s' "$input" | sed -n 's/.*"command"[[:space:]]*:[[:space:]]*"\(.*\)".*/\1/p' | head -n1)
[ -z "$cmd" ] && cmd="$input"   # parse failed -> screen raw input (fail-closed)

if printf '%s' "$cmd" | grep -qE "$TEST_PAT"; then
  # ignore fd duplications (2>&1, >&2, 1>&2) — they are not file writes
  scrub=$(printf '%s' "$cmd" | sed -E 's/[0-9]*>&[0-9]+//g')
  if printf '%s' "$scrub" | grep -qE '(>|\btee\b|\bsed\b[^|]*-i|\bpython[0-9]?\b|\bperl\b|\bnode\b +-e|\bmv\b|\bcp\b|\brm\b|\btruncate\b|\bdd\b|\bpatch\b|<<)'; then
    echo "Blocked: this command could modify a test file during a fix task (.claude/flags/fix-task exists). Read-only inspection (cat, grep, sed -n) and running the tests are fine; writes are not. Fix the code, not the test." >&2
    exit 2
  fi
fi
exit 0
