#!/usr/bin/env bash
# Deterministic wiki scaffold for the wiki-ingest skill (INIT step 2).
#
# Creates docs/wiki/ with the five areas plus index.md, log.md and knowledge.md.
# Idempotent and NON-DESTRUCTIVE: an existing file is never overwritten, so
# running this against a populated wiki only fills in what is missing.
#
#   ./scaffold.sh            create anything missing
#   ./scaffold.sh --check    report only, write nothing (exit 1 if incomplete)
set -euo pipefail

CHECK=0
[ "${1:-}" = "--check" ] && CHECK=1

ROOT=$(git rev-parse --show-toplevel 2>/dev/null) || { echo "not inside a git repo" >&2; exit 2; }
WIKI="$ROOT/docs/wiki"
SLUG=$(basename "$ROOT")
TODAY=$(date '+%Y-%m-%d')
NOW=$(date '+%Y-%m-%d %H:%M')
SHA=$(git -C "$ROOT" rev-parse --short HEAD 2>/dev/null || echo "unpinned")

AREAS="architecture components concepts reference decisions"
created=0; existed=0; missing=0

note() { if [ "$CHECK" = 1 ]; then echo "MISSING  $1"; missing=$((missing+1)); else echo "created  $1"; created=$((created+1)); fi; }
have() { echo "ok       $1"; existed=$((existed+1)); }

for a in $AREAS; do
  if [ -d "$WIKI/$a" ]; then have "$a/"; else note "$a/"; [ "$CHECK" = 0 ] && mkdir -p "$WIKI/$a"; fi
  # .gitkeep only while an area holds no pages, so git tracks the empty folder
  if [ "$CHECK" = 0 ]; then
    if ! ls "$WIKI/$a"/*.md >/dev/null 2>&1; then touch "$WIKI/$a/.gitkeep"
    else rm -f "$WIKI/$a/.gitkeep"; fi
  fi
done

fm() { printf -- '---\ntype: wiki\nproject: %s\narea: %s\nstatus: in_flux\nupdated: %s\ntags: [wiki, %s]\n---\n\n' "$SLUG" "$1" "$TODAY" "$SLUG"; }

if [ -e "$WIKI/index.md" ]; then have "index.md"; else note "index.md"; [ "$CHECK" = 0 ] && {
  { fm reference
    printf '# %s — Wiki hub\n\n' "$SLUG"
    printf 'The only catalog of this project'"'"'s wiki pages. Read the index first, drill in second.\n\n'
    printf '**0 pages.** Scaffolded %s at `%s`. Pages document contract and behavior — purpose,\n' "$TODAY" "$SHA"
    printf 'ownership, ordering, traps — not method signatures. Every derived page carries a\n'
    printf '`source: <path>@<commit>` pin; counts are written with that anchor, never bare.\n\n'
    printf '## Start here\n\n| If you'"'"'re… | Read |\n|---|---|\n| _(no pages yet)_ | — |\n\n'
    for s in Architecture Components Concepts Reference Decisions; do printf '## %s\n\n_(none yet)_\n\n' "$s"; done
    printf '## Project pages\n\n- `knowledge.md` — gotchas, `## Dead ends`, findings worth acting on\n'
    printf -- '- `log.md` — append-only activity log\n\n'
    printf '## Corrections already applied\n\n_(none yet — later reading that contradicts a page is folded in\n'
    printf 'as an inline `⚠ Corrected` block on that page and summarized here, never applied silently)_\n\n'
    printf '## Known gaps\n\nEverything. No subsystem has been derived yet.\n'
  } > "$WIKI/index.md"; }
fi

if [ -e "$WIKI/knowledge.md" ]; then have "knowledge.md"; else note "knowledge.md"; [ "$CHECK" = 0 ] && {
  { fm concepts
    printf '# %s — Knowledge\n\n' "$SLUG"
    printf 'Gotchas, findings worth acting on, and approaches already ruled out. Everything here is\n'
    printf 'something the repo does not already say.\n\n'
    printf 'When a topic accumulates ~3 related bullets or needs structure, promote it to\n'
    printf '`concepts/<slug>.md` and leave a one-line pointer behind. One home per fact.\n\n'
    printf '## Gotchas\n\n_(none recorded yet)_\n\n## Findings worth acting on\n\n_(none recorded yet)_\n\n'
    printf '## Dead ends\n\nApproaches already tried and ruled out. Check this before proposing work — each entry\n'
    printf 'records what was tried, why it failed, and when.\n\n_(none recorded yet)_\n'
  } > "$WIKI/knowledge.md"; }
fi

if [ -e "$WIKI/log.md" ]; then have "log.md"; else note "log.md"; [ "$CHECK" = 0 ] && {
  { fm reference
    printf '# Wiki log (append-only)\n'
    printf '<!-- Format: ## [YYYY-MM-DD HH:MM] <type> | <title>\n'
    printf '     Types: ingest, derive, correction, lint, recall-gap, schema -->\n\n'
    printf '## [%s] schema | Wiki scaffolded at `%s`\n\n' "$NOW" "$SHA"
    printf 'Tree created by `scaffold.sh`. No pages derived yet.\n'
  } > "$WIKI/log.md"; }
fi

echo
if [ "$CHECK" = 1 ]; then
  echo "check: $existed present, $missing missing"; [ "$missing" -eq 0 ] || exit 1
else
  echo "scaffold: $created created, $existed already present  ($WIKI)"
fi
