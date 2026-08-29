# Project: <name>

## Commands
- Build: make build          (must end with "Build succeeded")
- Test:  make test           (all green; never skip or delete a failing test)
- Lint:  make lint           (zero warnings)

## Verifying your work
Run build + test + lint before reporting any task complete, and paste the output.
If a test fails, fix the code, not the test.

## Conventions
- <language / framework / style rules go here>
- When Claude makes the same mistake twice, the correction goes in this file.

## Workflow (graph-sdlc)
- Every change starts as intent/<slug>.intent.md (templates/ has the template).
- Accepted intent -> spec.md + bar.md -> plan.md (plan mode) -> build -> PR.
- plan.md carries `mode: delivery` (tests are the bar, capped /goal loops)
  or `mode: gauntlet` (bar.md is the bar, builder/critic loops, ratchet commits).
- Read wiki/index.md before planning. Write lessons back after incidents.

## Wiki schema (see .claude/skills/wiki-schema)
- wiki/index.md   catalog of every page, one line each. Update on every ingest.
- wiki/log.md     append-only: `## [YYYY-MM-DD] <op> | <title>`
- wiki/decisions/ entities/ lessons/
- Human corrections are recorded as pins (see skill); never silently revert them.

## Things Claude gets wrong
- (add entries here as they happen)
