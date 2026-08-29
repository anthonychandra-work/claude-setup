# graph-sdlc kit

One workflow: intent -> spec+bar -> plan -> build (delivery or gauntlet,
ratcheted) -> review -> deploy -> monitor -> back to intent. A wiki
compounds everything learned. Open tutorial.html for the full manual,
architecture, schema, and a worked example.

## Install
Copy the contents of this folder into your repo root (merge .claude/ if you
already have one). Then:
1. Edit CLAUDE.md: real commands, real conventions.
2. Replace the starter policies in .claude/skills/policy-packs/SKILL.md.
```
Rewrite .claude/skills/policy-packs/SKILL.md so it contains only policies that are TRUE for this project. Work in three phases:
PHASE 1 — RESEARCH (read-only)
1. Read the current .claude/skills/policy-packs/SKILL.md (starter rules).
2. Scan the repo for evidence of real policies:  
    - enforcement configs: linters, CI workflows, pre-commit hooks, branch protection docs, security middleware, auth setup.
    - conventions in practice: how existing endpoints do auth, validation, logging; how the UI handles errors/loading/focus; test patterns
    - written rules: README, CONTRIBUTING, docs/, wiki/decisions/
3. If the stack has well-known security baselines (e.g. our framework's auth/validation norms), do a quick web check that your assumptions about it are current.
  
PHASE 2 — CHECK (classify every candidate rule)
For each starter rule and each rule you found, classify it:                                         
    [ENFORCED]     something deterministic already checks it (name the check: CI job, linter rule, middleware, hook)
    [PRACTICED]    consistently followed in code but nothing enforces it (cite 2 example files)
    [ASPIRATIONAL] someone wrote it down but the code contradicts it
    [NOT US]       starter rule that doesn't apply to this project
Show me this classification table and STOP for my confirmation.
                                                            
PHASE 3 — EDIT (after I confirm)
Rewrite the SKILL.md:
- Keep ENFORCED and PRACTICED rules, each with a one-line "evidence:" citation (the config, middleware, or example files).
- Drop NOT US rules entirely.
- Move ASPIRATIONAL rules to a clearly-marked "## Not yet enforced" section at the bottom with what would make each real (a hook, a CI check).
- Keep the frontmatter description accurate; keep the whole file under one page; keep the closing note that always-must-hold policies need a hook behind them. Then verify the skill triggers: describe 3 different tasks (new endpoint, UI change, spec writing) and confirm the skill would load for each based on its description. Show me the final diff before committing.
```
3. `chmod +x .claude/hooks/*.sh` (already set if you unzip on unix).
4. First change: "Use the intent-writer skill" and follow the chain.

## What's inside
- tutorial.html            the field manual (open in a browser)
- CLAUDE.md, REVIEW.md     project brain + review rules
- templates/               intent / spec / bar / plan
- docs/wiki/               index.md (hub), log.md, knowledge.md, and
                           architecture/ components/ concepts/ reference/ decisions/
- .claude/skills/          intent-writer, bar-picker, policy-packs,
                           gauntlet-loop, ratchet-rule, review-policy,
                           wiki-ingest
- .claude/agents/          lead, builder, critic, smoother, reviewer,
                           babysitter, monitor, librarian
- .claude/hooks/           protect-tests.sh, production-gate.sh
- .claude/settings.json    hook wiring

## Credits
AI-native SDLC playbook (Anthropic), loop engineering (Claude Code team),
gauntlet loop (Matt Shumer), autoresearch + llm-wiki patterns (Andrej
Karpathy).
