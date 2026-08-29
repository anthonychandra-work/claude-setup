---
name: bar-picker
description: Choose a concrete, inspectable quality bar for a piece of work and write bar.md. Use when a spec is being produced, when someone asks "what should the quality bar be", or when a gauntlet run is being set up and no bar.md exists.
---
# Bar picker

A bar is something an agent can FETCH, INSPECT and COMPARE against.
"Make it amazing" is not a bar. A named thing is.

## Good bars by work type
- UI / frontend: screenshots of a named real product or the approved mock
- Backend: a test suite + a latency/error threshold + a reference implementation
- Writing: named paragraphs/posts with the clarity level wanted
- Perf: a number on a named benchmark, measured the same way every round
- Unknown: research 2-3 candidate comps first, then propose

## Process
1. Read intent.md / spec.md for what "great" would mean to the user.
2. Propose 2-3 candidate bars. For each: what it is, how the critic would
   compare against it, why it's a useful bar (one sentence).
3. The human picks one (or edits). Write templates/bar.md -> bar.md and commit.

## Rules
- The bar need not be reachable; it gives direction and prevents stopping at
  "pretty good for AI".
- Never let the bar be a self-scored rubric — Goodhart's law. Pair every
  subjective comparison with at least one deterministic check.
