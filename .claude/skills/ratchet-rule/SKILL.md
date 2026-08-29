---
name: ratchet-rule
description: Metric-gated commits - run a time-boxed check after each change, keep the change only if the metric improved, otherwise git rollback; log every attempt. Use during any build loop, gauntlet run, or optimization work. (Pattern credit - Karpathy autoresearch.)
---
# Ratchet rule

Progress only moves one way. Every change is an experiment; the metric
decides if it survives.

## Per change
1. Make ONE focused change (a commit-sized diff).
2. Run the check, TIME-BOXED and identical every round (same command, same
   budget) so results are comparable regardless of what changed.
3. Read ONE primary metric (tests passed, val score, latency, lighthouse,
   pixel-diff %). Secondary checks may veto but never substitute.
4. Improved (or equal with a simplification) -> commit with the metric in
   the message: "piece-a: cache status calls (p95 412ms -> 188ms)".
   Worse -> `git checkout -- .` / `git reset --hard` back to last good.
5. Append every attempt — kept OR discarded — to experiments.log:
   `[ts] <change one-liner> | metric before -> after | kept|rolled-back`

## Rules
- Never weaken the check to make the metric move (no deleting tests,
  no lowering thresholds, no measuring differently).
- If 5 consecutive attempts fail to improve, stop and write a stuck-report:
  what was tried, hypotheses, the smallest question a human could answer.
- experiments.log is an artifact: commit it with the work. It is the
  experiment lineage the wiki's lessons draw from.
