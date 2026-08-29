---
name: wiki-ingest
description: Build and maintain a project's wiki in docs/wiki - initialize its layout, ingest raw sources (plans, specs, transcripts, notes, another wiki), derive pages from the repo, answer queries from it, and lint it for contradictions and staleness. Use when asked to init/bootstrap/rebuild the wiki or when docs/wiki is missing or empty, when handed a document to "remember"/"file"/"ingest", when answering "what do we know / have we decided" questions, and after merges or incidents.
---
# Wiki ingest

The wiki is the project's second brain. It documents **contract and behavior** —
what a thing is responsible for, who owns it, what order things happen in, and
**what will bite you**. It is deliberately not an API reference: method
signatures and prop tables rot on the first refactor. For "what parameters does
X take", read the code. For "what is X responsible for and what will bite me",
read here.

Everything below is mandatory. A page that does not follow it is a page that
will quietly go wrong.

## The first rule: distil, never mirror

**A page earns its existence by compressing facts scattered across sources.** If
the distillation would just restate its source, do not create the page — link
the source from the hub instead.

Ingest only what is **not trivially recoverable** from the repo: decisions and
their rationale, constraints, dead ends, risks, dependencies between pieces of
work, and the traps that cost someone a day. The repo is greppable; mirrored
pages rot and then mislead.

## Layout

```
docs/wiki/
  index.md          the hub — the ONLY catalog of wiki pages
  log.md            append-only activity log
  knowledge.md      gotchas, dead ends, findings worth acting on
  architecture/     how the system is put together: packages, layers, boundaries
  components/       subsystems: purpose, ownership, triggers, ordering, traps
  concepts/         cross-cutting ideas, naming traps, disciplines, seams
  reference/        normative contracts and catalogs — things you look up
  decisions/        ADRs, one file per decision
```

Choosing an area, in order — take the first that fits:

- **reference/** — is it a contract someone must conform to, or a catalog they
  look things up in? (a wire format, an event catalog, a config layering)
- **architecture/** — is it a package or layer, described by its boundaries and
  what it may not do?
- **components/** — is it a runnable subsystem with an owner and a lifecycle?
- **concepts/** — is it an idea, discipline, trap or seam that cuts across
  several components?

If a page fits two areas, it is probably two pages.

## Frontmatter (every page, no exceptions)

```yaml
---
type: wiki                  # or: decision
project: <repo-slug>
area: architecture | components | concepts | reference | decisions
status: stable | in_flux | superseded
updated: YYYY-MM-DD
source: <path>@<commit>     # what this page was derived from
tags: [wiki, <repo-slug>]
---
```

`source:` is the load-bearing field. It pins the page to the commit it was
derived from, which is what makes staleness detectable later. Pin the narrowest
true path — a directory, a file, or a spec document. It is required on every
page **derived from something**. Two kinds of page legitimately have no source
and omit the field: the hub (`index.md`), which catalogs rather than derives, and
discipline pages that record a practice or a ruling rather than describe code —
those state their origin in prose instead. Never invent a pin to satisfy the
field.

**Commits and counts belong in this wiki.** Write "8 of 14 kinds implemented as
of `<sha>`", "the include list is five globs as of `<sha>`", "2,027 → 877 lines".
A number without a pin is a rumour; a number with a pin is evidence, and a later
reader can check whether it moved. Never write a bare present-tense count with no
anchor.

### Where the source itself lives

**The repo is the archive; the wiki is the distillation.** Never paste a whole
source into a page.

- **Source already in the repo** (a spec, an ADR, a design doc, code) — do not
  copy it anywhere. Pin it: `source: <repo-relative path>@<commit>`.
- **Source from outside** (a pasted document, a transcript, a chat log, an
  external article) — it must be committed into the repo first, wherever that
  project keeps documents, and *then* pinned. A page whose source cannot be
  committed says so in prose and is marked `status: in_flux`, because nobody can
  later check it.

## Page anatomy

1. **Title** — `# <thing>` with its path when it has one.
2. **Thesis paragraph** — one paragraph saying what this is and what its
   *defining constraint* is. Not a summary of the sections below. If there is one
   thing a reader must not get wrong, it goes here, and it goes in **bold** —
   wherever it falls, not mechanically at the start, and in the opening paragraph
   or the one right after it. A purely descriptive thesis needs no bold. Bold
   marks a hazard, not a topic sentence.
3. **Thematic sections** — whatever the subject actually has. Prefer tables for
   anything enumerable: file / lines / role, contract / as-built, path / owner.
4. **⚠ Trap sections** — `## ⚠ <the trap, stated as the mistake>`. A trap is
   anything where the obvious reading is wrong, the failure is silent, or the fix
   is non-local. These are the highest-value lines in the wiki; do not bury them
   in prose.
5. **Cross-references** — `[[wikilinks]]` with a dash and a reason to follow each.
6. **Sources** — the paths and specs this was derived from, each `@<commit>`.

### Gap tables

When a contract describes more than the code implements, say so in a table:

| Contract says | As built @ `<commit>` |
|---|---|
| 14 registered node kinds | the builder implements **8** |
| behavior scripts | empty registry — warn-and-skip |

Knowing what *isn't* there saves a reader from assuming capability. Absence is
content.

## Links and naming

- Cross-reference with `[[wikilinks]]`, never bare paths.
- **Basenames must be unique across the whole wiki** — wikilinks resolve by
  basename. Rename on collision; never bare-link a generic name like `[[index]]`,
  `[[log]]`, `[[knowledge]]`, `[[overview]]`. Qualify those with a path
  (`[[docs/wiki/knowledge|knowledge]]`).
- A link to something deliberately kept **outside** this wiki keeps its real
  target and says so in the label, so nothing is silently lost.
- Every page gets exactly **one** line in `index.md` and nowhere else. One home
  per fact. If two pages want to own a fact, one owns it and the other links.

## The hub (`index.md`)

Not a list. In order:

1. **Provenance line** — how many pages, when they were built, against which
   commits, and which have been re-derived since.
2. **Start here** — a routing table, `| If you're… | Read |`, keyed on the
   reader's *task*, not on the wiki's structure.
3. **Thematic groups** — one line per page: `[[page]] — what it covers, and the
   one thing worth knowing`. Bold the warning when there is one.
4. **Corrections already applied** — every page later reading contradicted, with
   what changed and at which commit.
5. **⚠ Standing banners** — categories of known-partial pages, with why they were
   not re-derived.
6. **Known gaps** — what is genuinely not covered, so a reader stops looking.

## decisions/

One file per decision, named `YYYY-MM-DD-<slug>.md`. Frontmatter `type: decision`,
`area: decisions`. Body:

```markdown
# <the decision, as a claim>

**<YYYY-MM-DD>.** <what was decided, in one or two sentences>

**Rationale:** <why — including what it was chosen over>

**Reverses if:** <the concrete condition that would undo this>
```

`Reverses if:` is required. A decision with no reversal condition is a
preference, and writing one forces you to state what the decision actually
depends on.

**A finding is not a decision.** A verdict on something observed — "accepted as
known-unverified", "real but out of scope" — has no reversal condition. Findings
go to `knowledge.md`.

Record **stated intent separately from verified outcome**. If a human gives a
rationale the repo cannot corroborate, attribute it (`stated by the maintainer,
<date>`) and say plainly that it is unverified. Never promote an intent into an
achievement.

## knowledge.md

Gotchas, findings worth acting on, and — under `## Dead ends` — approaches
already ruled out, so nobody re-attempts them. Dead ends are first-class: each
gets what was tried, why it failed, and when.

**Promotion:** when a topic here accumulates ~3 related bullets or needs
structure, promote it to `concepts/<slug>.md` and leave a one-line `[[link]]`
pointer behind.

## log.md

Append-only. Never rewrite history — an entry that has become untrue is corrected
by a later entry, not by editing the old one. One entry per write:

```
## [YYYY-MM-DD HH:MM] <type> | <title>
```

plus 1–3 lines. Types: `ingest`, `derive`, `correction`, `lint`, `recall-gap`,
`schema`.

## Operations

### INIT — the wiki is absent or empty

Do this before anything else, never alongside it.

1. **Pin one commit** — `git rev-parse --short HEAD`. Every page written in this
   pass carries that same sha. Do not mix commits inside one init.
2. **Build the tree by running the script, not by hand** —
   `bash .claude/skills/wiki-ingest/scaffold.sh`. It creates the five folders plus
   `index.md`, `log.md` and `knowledge.md`, deriving the project slug from the repo
   and stamping the current sha. It is idempotent and never overwrites an existing
   file, so it is safe to run against a populated wiki; `--check` reports what is
   missing and writes nothing. Do not hand-create the tree — that is how the shape
   drifts between projects.
3. **Survey before writing.** Walk the repo and produce the *page inventory* —
   which pages should exist and in which area — and put that list in the hub
   before a single page is derived. Scope is then visible and arguable.
4. **Derive in tranches**, one area at a time, updating the hub after each. A
   half-built wiki whose hub is honest about what is missing is usable; one that
   claims coverage it lacks is not.
5. Append a `schema` entry to `log.md`, then a `derive` entry per tranche.

### INGEST — one source

A plan, spec, design doc, transcript, set of notes, merged PR, or incident.

1. **Place the source** per *Where the source itself lives*, and get its commit.
2. **Distil.** Pull out only the durable material, and route it by kind:

   | Material | Home |
   |---|---|
   | A commitment, with a rationale and a reversal condition | `decisions/YYYY-MM-DD-<slug>.md` |
   | A verdict on something observed, no reversal condition | `knowledge.md` |
   | A gotcha, a trap, an approach ruled out | `knowledge.md` (`## Dead ends` for the last) |
   | How a subsystem behaves, who owns it, what order it runs in | the owning `components/` page |
   | A contract or catalog others conform to | `reference/` |
   | A boundary, a layer, a purity rule | `architecture/` |
   | An idea or discipline cutting across several pages | `concepts/` |

3. **Merge into existing pages, don't append duplicates.** One source may touch
   many pages. Update the section that already owns the fact.
4. Cross-reference with `[[wikilinks]]`, add each new page's one line to
   `index.md`, and append one `ingest` entry to `log.md`.

If the source is a plan for work not yet done, say so — it belongs in whatever
this project uses to track work, not as a wiki page describing something that
does not exist.

### BULK INGEST — a whole directory or another wiki

For an existing knowledge store: another repo's `wiki/`, a `docs/adr/` folder, a
design-doc directory, an exported vault.

1. **Inventory first.** File tree with sizes. Classify each file into an area
   bucket, or mark it **skip** — changelogs, workflow bookkeeping, status
   dashboards, generated files and anything describing a process rather than this
   project do not belong.
2. **Build the collision rename map before converting anything.** Every target
   basename must be unique across the destination wiki. Grep the source for
   `[[wikilinks]]` that point at pages you are renaming, at pages you are
   skipping, and at pages outside the destination — all three need a planned
   rewrite. Decide each: repoint locally, keep the external target with a label
   naming it, or replace with prose.
3. **Convert with a script, and keep it idempotent** — always regenerate targets
   from untouched sources, so a crashed or half-finished run can simply be rerun.
   Replace any source status header with this schema's frontmatter, pin
   `source: <path>@<commit>`, keep the body, `## Cross-references` and
   `## Sources` intact, and apply the rename map.
   **Verify the count after copying.** A loop that silently skips nothing, or
   silently copies everything, is the normal failure here — count the output and
   compare it against the inventory before moving on.
4. **Write the hub**, grouped by area, one line per page.
5. **Spot-review a sample before committing** — one page per area, plus every
   renamed page and every rewritten link.
6. Append **one** `ingest` entry: what was adopted, what was skipped and why.

For a **non-curated** bulk source (issue logs, chat archives, research dumps),
distil-don't-mirror still rules: delegate each large file to a subagent that
returns only candidate durable facts, then merge those. Never copy bulk.

### ADOPT — pages from another wiki, under proof

Adopting finished pages is legitimate and often far cheaper than re-deriving —
but only under proof. For each page, run
`git diff --stat <its pin>..HEAD -- <the paths it describes>`:

- **No churn** → the page's subject has not moved since its pin. Keep the page and
  **keep its original pin**; the diff is the verification. Do not re-pin to HEAD —
  that claims a reading you did not do.
- **Churn** → re-read the changed code and fold in a `⚠ Corrected` block, or
  re-derive the page if its subject was replaced. Only then may it carry a new pin.

A page that already carries correction blocks was last verified at the commit
those corrections cite, not at its original pin — measure drift from the later
one, and say in the hub which method you used. Measuring whether files moved is
evidence, not proof that a page's claims still hold; label it as such.

Copy the source wiki's own correction blocks and staleness banners along with its
pages. They are the record of what was already known to be wrong; dropping them
silently re-asserts claims their author had already retracted.

**Check every factual claim the adopted pages make about the destination repo.**
Claims about config files, standards docs and tooling are the ones that go stale
first, and they are cheap to verify.

### DERIVE — a page from the repo

Read the code — actually read it, not a grep sample — then write contract and
behavior, pin `source:`, state counts with their commit, and list what you did
*not* cover under the hub's Known gaps.

### QUERY

Read `index.md` first, drill into the one matching page, answer with `[[page]]`
citations. Never scan the wiki to answer a question. If the answer is not there,
say so plainly and append a `recall-gap` entry to `log.md` — never guess and
present it as memory.

### LINT

Start with `bash .claude/skills/wiki-ingest/scaffold.sh --check` to confirm the
tree is intact. Then find contradictions between pages, claims superseded by newer
commits, orphan pages, missing cross-references, dangling wikilinks, and `source:`
pins whose target has moved or no longer exists. Fix only the mechanical; flag the
rest.

## ⚠ Fold, never re-derive off a delta

When a change touches a page's subject, **add an inline correction block to that
page** — do not rewrite the page from the change. Rewriting subsystem pages off
one mission's delta is how a wiki acquires errors it cannot trace.

```markdown
> ⚠ **Corrected <YYYY-MM-DD> @ `<commit>`:** <what is now different>.
> <what is still accurate, so the rest of the page stays usable>.
```

Re-derive a page outright only when its **subject was replaced**, not aged — and
when you do, say so on the page and in the hub, because a patch would have been
dishonest.

Always state what a correction did *not* change. "Behaviour, ordering and traps
are unchanged; only the names moved" is what keeps the rest of a page usable.

## ⚠ Contradictions are recorded, never overwritten

When new material contradicts what a page already claims, do **not** silently
replace the old claim. Keep both, mark the spot `⚠ CONFLICT` with the two
versions and their commits, and surface it to a human. Silent overwrites destroy
the one thing a wiki has that code does not: the record of what people used to
believe and why they stopped.

## ⚠ Pins — human corrections survive regeneration

When a human corrects a page, record it at the top of that page:

```markdown
<!-- PIN [YYYY-MM-DD]: <the claim, stated as intent> (anchor: <section>) -->
```

After any regeneration, re-check every pin: still satisfied → keep; contradicted
by a newer source → surface it to the human; its section is gone → flag it
orphaned. **Never silently drop or revert a pin.**

## What does not belong here

- Mirrored code, or a page that restates its source instead of compressing it.
- Method signatures, prop tables, exhaustive parameter lists.
- Moving state — who is working on what, current task status, ingest backlogs.
- Process and tooling that belong to the workflow rather than this project.
- Any count, threshold or file size without a `@<commit>` anchor.
