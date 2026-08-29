#!/bin/bash
# Blocks production deploys unless a release authorization file exists.
# Release manager, from a terminal:
#   echo "TICKET-123" > .claude/flags/release-approval    # authorize
#   rm .claude/flags/release-approval                     # revoke (do this after the deploy)
input=$(cat)
cmd=$(printf '%s' "$input" | sed -n 's/.*"command"[[:space:]]*:[[:space:]]*"\(.*\)".*/\1/p' | head -n1)
# Fail-closed-ish: if parsing fails, screen the raw input instead of allowing.
[ -z "$cmd" ] && cmd="$input"

if printf '%s' "$cmd" | grep -qi 'deploy' && printf '%s' "$cmd" | grep -qi 'prod'; then
  APPROVAL="${CLAUDE_PROJECT_DIR:-.}/.claude/flags/release-approval"
  if [ ! -f "$APPROVAL" ]; then
    echo "Blocked: production deploys require release authorization. Release manager: echo TICKET > .claude/flags/release-approval" >&2
    exit 2
  fi
fi
exit 0
