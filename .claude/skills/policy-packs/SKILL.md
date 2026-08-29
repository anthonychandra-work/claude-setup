---
name: policy-packs
description: Apply the organization's security, UX, and compliance policies as constraints while writing specs, code, or reviews. Use whenever producing spec.md, creating or modifying endpoints or UI, or running review passes.
---
# Policy packs

Apply these while producing the work, not after. Flag any constraint you
cannot satisfy instead of silently violating it.

## Security (starter — replace with your org's real policy)
1. Every endpoint requires auth; no anonymous routes outside /health.
2. Validate request bodies against the schema; reject unknown fields.
3. Fields tagged pii must never appear in logs or error messages.
4. State-changing endpoints emit an audit event: actor, action, entity, time.
5. No secrets in code, config committed to git, or test fixtures.

## UX (starter)
1. Follow the existing design tokens/components; no one-off styles.
2. Every interactive control is keyboard-reachable with visible focus.
3. Empty, loading, and error states are designed, not defaulted.

## Compliance (starter)
1. The change must trace to an accepted intent.md and spec.md.
2. Data retention and residency rules in wiki/decisions/ are binding.

## Note
A skill is advisory. Any policy that must ALWAYS hold needs a hook or CI
check behind it — say so in your output when you rely on one.
