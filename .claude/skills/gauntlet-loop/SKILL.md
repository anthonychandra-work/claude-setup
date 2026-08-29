---
name: gauntlet-loop
description: Run builder/critic quality loops against a concrete bar until the work wins a blind comparison. Use when plan.md says "mode - gauntlet", when the user asks for a gauntlet run, or when work must beat a reference rather than merely pass tests. (Technique credit - Matt Shumer.)
---
# Gauntlet loop

Core: split -> build -> judge blind -> fix biggest gap -> repeat. No fixed
round count. The exit is winning, or a human calling it.

## Roles
- LEAD (you): read spec.md + bar.md + plan.md. Split the goal into the
  smallest pieces that can be improved and judged independently. Assign each
  piece a builder (own git worktree) and, per round, a FRESH critic subagent.
- BUILDER: makes the piece. Follows ratchet-rule for commits. Never judges
  its own work. Never edits tests during a fix task.
- CRITIC: fresh context. Gets the goal, the bar, the rules, and the ACTUAL
  artifact (real pixels / running output / test results) — never the
  builder's summary or history. Compares ours vs the bar blind (unlabeled
  when possible). Binary verdict: which is better. If the bar wins, name the
  single biggest remaining gap. Never fixes anything.

## Loop per piece
1. Builder produces/improves the piece.
2. Ratchet check (see ratchet-rule): keep or rollback the commit.
3. Fresh critic judges blind vs bar. Ours wins AND deterministic checks
   pass -> piece done. Else -> biggest gap goes back to builder. Repeat.

## Whole-artifact passes
- After each major wave, spawn one fresh SMOOTHER agent: make the pieces
  feel like one thing. Fix conflicts and inconsistencies only; no redesign.
- Maintain progress.html (or progress.md): timestamps, screenshots/outputs,
  round counts, current gaps. The human watches this instead of interrupting.

## Failure modes to actively avoid
- Vague bar -> critic invents a comparison and approves everything.
- Builder judging itself -> always a separate fresh critic.
- Soft critic -> binary job (which is better), not a score out of 10.
- Fixed round count -> the exit is winning or the human stopping the run.
