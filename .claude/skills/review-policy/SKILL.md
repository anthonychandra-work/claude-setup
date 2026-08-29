---
name: review-policy
description: Run the repository's code-review passes on a PR or diff. Use when reviewing any pull request, when asked to review changes, or when acting as the reviewer agent in CI.
---
# Review policy

Read REVIEW.md at the repo root — it is the authoritative pass list and
severity definition. This skill is the procedure around it.

## Procedure
1. Load REVIEW.md, spec.md, plan.md, bar.md and wiki/index.md for this change.
2. Run each pass in REVIEW.md over the full diff. Tag every finding with its
   pass and severity (Important / Nit) per REVIEW.md's definitions.
3. Compliance pass includes wiki/decisions/: a diff that contradicts a
   recorded decision is Important, and the finding must cite the page.
4. Respect the nit cap. Never approve or block — findings inform the human
   code owner; branch protection holds the gate.
5. If a finding repeats from a previous PR, propose the CLAUDE.md correction
   in the same review.

## Separation of duties
If you (or a sibling agent in this session) wrote the code, you may run the
passes but must say so at the top of the review, and a fresh-context review
is still required.
