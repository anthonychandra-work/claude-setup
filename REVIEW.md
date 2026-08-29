# Review instructions

## Passes
Run three passes and tag each finding with its pass:
- Bugs: logic errors, broken edge cases, subtle regressions
- Security: injection risks, authentication gaps, PII in logs
- Compliance: the change matches spec.md, plan.md, bar.md and wiki/decisions/

## What Important means here
Reserve Important for findings that would break behavior, leak data,
or breach a policy or a wiki decision. Style and naming are nits.

## Cap the nits
Report at most five nits per review; summarize the rest as a count.

## Do not report
Generated files and anything CI already enforces.

## Feedback loop
If a finding repeats across PRs, add the correction to CLAUDE.md in the same review.
