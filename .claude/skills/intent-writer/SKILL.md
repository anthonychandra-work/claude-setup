---
name: intent-writer
description: Turn a brainstorm or a raw idea into a committed intent.md. Use whenever someone describes a problem, feature idea, bug, or incident that should enter the development pipeline, or asks to "write this up" / "capture this as an intent".
---
# Intent writer

Goal: capture WHAT is wanted, WHY, and under which CONSTRAINTS — in the
originator's own words. Never design the solution here.

## Process
1. Ask the questions an analyst would: who is affected, what does better look
   like, what is out of scope, what constraints exist (auth, data, deadline).
   One round of questions max; don't interrogate.
2. Before writing, query wiki/index.md: has this been tried or decided before?
   If yes, cite the page in the intent's Open questions.
3. Write the result using templates/intent.md. Keep it under one page.
4. Read it back to the originator; correct anything misunderstood.
5. Save as intent/<slug>.intent.md and commit (or open a PR into the intent
   home). The owner's merge is the acceptance gate — never merge it yourself.

## Rules
- Plain language. No solution architecture, no file paths, no estimates.
- Every unresolved point goes in Open questions, never silently dropped.
