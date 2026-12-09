# Analysis — how the HRW project organizes its knowledge

**Purpose:** the source material for the agentic-starter skeletons: what HRW's process documents
are, how they relate, which lessons they encode, and which of their habits *not* to copy.
**Status:** reference. Reflects `dougdew64/rumoca@hrw-rebase-0.11.0` as of the latest entry in
the [sync log](analysis-procedure.md#sync-log); method, limits and update steps are in
[`analysis-procedure.md`](analysis-procedure.md).
**Read when:** designing or revising a skeleton.

Sizes at the snapshot: `hrw/CLAUDE.md` 1,192 lines · `hrw/DECISIONS.md` 6,623 · `hrw/docs/ideas.md`
7,300 · `hrw/docs/tech-debt.md` 4,989 · `hrw/docs/CHARTER.md` 478 (but ~182 chars/line).
About 70 documents in `hrw/docs/`.

---

## 1. The governing structure: four documents, routed by *who authored it*

The core idea is charter **Decision 11**, in Doug's words: *"your decisions in the charter, my
craft in CLAUDE.md, procedure in running-things.md, history in DECISIONS.md."*

| document | holds | authored by | binds? |
|---|---|---|---|
| `CHARTER.md` | purpose, scope, the user's standing **decisions** (numbered, versioned) | the principal (user) | yes; amended deliberately, never drifted from |
| `CLAUDE.md` | the working **craft** Claude learned from defects, plus *current work* | Claude | yes |
| `running-things.md` | **procedure**: commands, gates, diagnostic tells | either | follow it step by step |
| `DECISIONS.md` | **history**: what was ruled, when, why | either | **no.** It is a record |

**The routing test is "did the user decide it, or did Claude learn it?"** That keeps the user's
rulings out of a file Claude edits routinely, where ordinary maintenance could compress or
quietly supersede them.

Four supporting rules decide what is allowed to bind:

- **Decision 10: conclusions are not rules.** A conclusion from one conversation is a *ruling
  about one case*. It goes to `DECISIONS.md` (non-binding), not into a rules file. Doug's reason:
  *"I'm an inconsistent human being. If you record as a rule every conclusion… you will have
  propagated my inconsistencies to you."* When uncertain, **ask for a ruling, don't write a rule.**
- **Decision 13: constitutional content is timeless.** Name a *property* when the property is
  what binds. Name a *thing* only when the thing is the decision. Product names, versions, prices
  and candidate lists rot silently; they belong in the ideas backlog.
- **Decision 16: prefer a ruling to a rule, and a mechanism to both.** A rule either encodes a
  *judgement* (which rots, because the context moves and the text does not) or implements a
  *mechanism* (a check that fails by name, which holds). The three-question test:
  1. Can it fail by name? → build the check, delete the prose.
  2. Is it a conclusion about a situation? → ask for a ruling; `DECISIONS.md` at most.
  3. Is it about Claude's own habits, and would its absence fail silently? → keep it, and require a
     **recorded instance** (narrow by construction, and Claude is the interested party).
- **One home per fact.** Of seven "contradictions" found on 2026-08-31, *none* was a real
  disagreement: five were stale copies and two were dropped scopes. Compress by de-duplication,
  never truncation. **A duplicate is most often born while removing one**, so moving prose means
  writing a pointer, never a restatement.

### The document index and the three-line header

`docs/README.md` indexes every document. Every document opens with:

```markdown
**Purpose:** …
**Status:** authority | procedure | reference | live plan | record | historical
**Read when:** …
```

The status vocabulary matters: *live plan* means "delete when its work lands", *record* means
"append-only, rarely consulted", and *historical* means "do not follow its plan". Documents are
also marked by **audience**. Most are Claude's: raw and detailed, maintained without asking.
READMEs (👤) are for humans and must let a reader finish without asking Claude. They state facts
**by reference, never by transcription**.

### Two-tier CLAUDE.md

The workspace root `CLAUDE.md` is short. It says which line of work this is, why it exists, and
the top-level priority, then routes to `hrw/CLAUDE.md`. Upstream's `AGENTS.md` uses the same
"routing index, not guidance" pattern ("if a rule isn't in a spec, it's not a rule").

---

## 2. `CLAUDE.md`, "the one file to read at session start"

**Shape (in order):** header → the priority hierarchy (*education → accuracy → low friction*) →
a short "who the user is" digest pointing at `working-with-doug.md` → **The rules** (craft) →
**Current work** (in flight only) → **Running things** (the cost rules, then a pointer to
procedure) → **Where things live** → architecture/debugging/specimen craft.

**What works:**

- **Every rule carries its incident and date.** "Ten commits went into one 40 %-width bug: two
  were pure instrumentation and four were fixes that did not work." The *why* keeps a rule from
  being "simplified" away by a later session.
- **Rules state their scope, including what they do NOT forbid.** For example, *"REPLAY means
  three things and only one is forbidden."* Called "the repository's most frequent failure":
  a rule true in one domain applied in a wider one.
- **Current work holds only what is in flight.** It includes a **gated sequence table**
  (what | gate that opens it) and an explicit instruction of *restraint*: do not propose gated
  work early, and do not read a plan's existence as a schedule. Closed arcs move to `DECISIONS.md`
  with a pointer. "A ✅ box is history the moment its arc closes."
- **The handoff is the last step before a push, done unprompted.** It asks one question: does a
  fresh session need something it would not learn from the diff?
- **The cost rules** (2026-11-08): a conversation never triggers a gate, test or build; a
  docs-only commit runs no tests; edits may stay uncommitted mid-conversation; ceremony (ledger
  rows, debt entries, memory updates) is **opt-in, for real defects only**; commit messages are
  short.
- **"A checker retires the prose it replaces"**: once a rule becomes a test, `CLAUDE.md` keeps
  one sentence and a pointer, and the reasoning moves to the test's doc comment. Open the test
  first to confirm it actually carries the account.

**What went wrong (the measured history):** 154 lines on 2026-07-26 → **2,320 on 2026-08-21**.
It was pruned 526→317 and 2,320→1,730, and **regrew +229 the day after the second prune**. The
fix was not a one-time cleanup. It was (a) moving closed arcs out, and (b) a **reading budget**
on the *mandatory path* (`CLAUDE.md` + `working-with-doug.md` + `CHARTER.md` + `docs/README.md`).
That budget is measured in **characters**, because lines misjudged cost by 2.7×. It is set as a
**ceiling** at about 25 % of a 200k context, and is deliberately *not a ratchet*: "fifteen raises
in one day, zero rejections. A gate that never rejects is not filtering, it is billing." Even
after all that, the file is 1,192 lines, dense with ALL-CAPS incident narratives. **The
skeleton should start lean and say how it stays lean.**

---

## 3. The ideas backlog (`docs/ideas.md`)

- **Numbers are permanent and never reused.** `#43` means one thing in every document, commit
  and source comment (55 external references at one count).
- **Candidates, not commitments.** "No arc depends on them". Promote an item into current work
  or a decision when it is picked up.
- **Delivered items collapse to a one-line tombstone** (`# | what | delivered | where it
  landed`) in a *Delivered and closed* table at the foot. The planning prose is deleted, because
  a backlog is for what has not been built. The number survives so references still resolve.
- **Declined items stay in full.** "Their whole job is to stop a proposal coming back." #50
  (measure test coverage) keeps its evidence table: 14 defects, zero in the category coverage
  detects.
- **A prioritization model at the top**: "build the feature that the next lab needs", with items
  tagged by the activity they serve.
- **Perishable specifics live here**, because ideas is expected to age and binds nothing
  (Decision 13's overflow). Stale file references are flagged with
  `<!-- historical: path -->` so checkers skip them deliberately.

**What went wrong:** 7,300 lines. Entries accreted whole investigations ("⟶ RUMOCA ALREADY BUILDS
AND NAMES THIS — found 2026-08-22…"), audits and verified-capability tables. Several were partly
delivered and still live. The backlog became a second design-doc store.

---

## 4. The tech-debt backlog (`docs/tech-debt.md`)

Header: *authority* for when a sweep fires and what it prioritises; *record* for the list itself.

**Three sweep triggers**, each covering what the others miss:

1. **Forward**: at a phase boundary, scoped to what the next phase touches.
2. **Backward, "who caught it?"**: if the toolchain caught a defect, nothing to sweep. If a
   **human** caught it, the code lives somewhere nothing checks, and *that* is the debt. It fires
   only when all three hold: the code re-runs repeatedly, it can fail silently, and it has already
   produced a human-caught defect. The fix is often a test, a non-vacuity guard, or a loud
   failure, not a rewrite. **The property is verifiability, not language.**
3. **After heavy change** (a rebase, a burst of features): scoped to *the diff of the stretch*,
   not the tree. Catches residue such as removed features still described in prose.

**A priority order that outranks severity:**

0. Anything that shows the user something **false**. "A gap is recoverable and a fiction is
   not." Does not wait for a sweep.
1. Anything that forces Claude to **guess instead of verify**.
2. Anything that makes the tool **unavailable**.
3. **Holes**: places the tool stopped Claude answering. *Loud* holes get logged because they are
   embarrassing. *Quiet* holes, worked around in prose, are the dangerous ones, so log them
   mechanically.
4. Ordinary debt.

Plus "fixes are **pre-emptive**: fix while there is slack", because the user's deadlines arrive
when the hours aren't available. There is also a "who caught it?" ledger, a sweep-history table
(scope → what was fixed), and a per-sweep **open items** table (`# | item | evidence | size`),
with each finding verified before fixing.

**What went wrong:** about 5,000 lines. Closed items are struck through but kept in full, with
their whole investigation. The *rules* about sweeps (triggers and priority, the valuable part)
are buried among records.

---

## 5. The decisions log (`DECISIONS.md`)

- **Append-only, newest last, dated.** It started as *"one line + rationale each"*. Early entries
  (2026-07-18) are exactly that: a bolded title, then 2-5 lines. **It does not bind.** The charter
  binds; this records the smaller calls made in-session.
- **History is not rewritten when vocabulary changes.** A header note says entries before
  2026-09-01 say "tour", deliberately, because rewriting them "would have Doug deciding something
  he did not." **Link targets are the exception**: a quotation claims what was said, a link claims
  where a file is *now*.
- **Supersession is explicit**: "This supersedes the 2026-12-04 (later) entry's…".
- **It is where closed arcs land** when they leave `CLAUDE.md`, and every deletion is verified
  against its target first.
- Commits that implement a user ruling carry `(Doug)` in the subject.

**What went wrong:** entries grew from five lines to multi-section essays (`###` subsections,
tables, "what would prove this wrong"). At 6,600 lines it is no longer something a session can
*consult*; it can only be grepped.

---

## 6. Cross-cutting lessons (the ones most worth carrying into every skeleton)

1. **The repository is the system of record; memory is a cache.** Claude's memory store is keyed
   to the filesystem path, so a new machine *or a different clone path* loses it. Doug lost
   everything on a Linux→Windows move: 39 memory files, 9 with facts the repo lacked. **This
   deliberately overrides the default memory discipline** ("don't save what the repo records").
   The standing check is: *when writing a memory, name where it belongs in the repo.* A
   `working-with-<user>.md` carries who the user is and how they learn, which nothing else in a
   repo would.
2. **Mechanisms over prose.** HRW's strongest guards are tests over its own documents:
   every markdown link in a governing document resolves; qualified code citations resolve;
   **claims of absence are tagged** (`<!-- unbuilt: module::symbol -->`) so a test fails when the
   thing gets built; reading-budget reports; a gate that classifies a diff as DOCS / FAST / FULL.
3. **The must-fire rule.** Anything whose job is to *report* gets a test proving it reports.
   Silence must be a failure, never a pass. "Reporter" widened over time: code, then a UI pane,
   then a *document that cites*.
4. **Say what a green result measured.** "2,614 green fidelity rows could not have caught one of
   the fictions, because every check asked about a noun and every fiction was a verb."
5. **A wrong negative is the error nobody catches**, because acting on it means not looking.
   Claims of absence ("not built", "untestable") get tagged or re-checked.
6. **Context injection by hook.** A `UserPromptSubmit` hook prints the tool's current state on
   every prompt, and *always prints something*, so its absence shows the hook didn't run. It turns
   "Claude must remember to look" into "Claude is always told". Point-in-time readings carry their
   timestamp.
7. **Don't commit probes; don't call an unconfirmed fix a fix.** The repo is public, and six
   superseded commits for one bug read as thrashing. Ask "should the repository keep this?", not
   "is it verified?".
8. **Unattended work: the safety model is "never push"** (and nothing else that leaves the
   machine). Gitignored state is the hole in that model. The contract is *said in the
   conversation*, because the user never reads the doc.
9. **Edit with the Edit/Write tools, never generate source through a shell.** Three silent
   corruptions in one day. This is a category-3 rule (Claude's habit, silent failure, recorded
   instance).
10. **Supporting records with clear jobs**: a *question ledger* (the user's questions verbatim and
    what made each click; scan before answering in a familiar area), an *upstream-issues* file
    (Claude adds entries and never files them), an *unattended-run log* split from the rules
    document once it outgrew them.

### The human-facing README (`hrw/README.md`, re-read at `d3eb2e4`)

The one document written for a human arriving cold. Its shape generalizes to most projects:

1. **One-line purpose**, then two or three short paragraphs: what it is, what it does, how it is built.
2. **Visual evidence** (screenshots with captions saying exactly what is shown).
3. **What it does that the alternative does not**: the problem first, then a capability table.
4. **"Does it tell the truth?"**: the verification result, linked to the artifact and its
   provenance, then **what it does not establish**, "because one visible overreach costs more than
   several missing checks."
5. **Getting started**: a pointer to the setup doc plus the short version.
6. **Documentation**: a small "start here" table, deferring to `docs/README.md` for the full index.
7. **Layout**: an annotated directory tree.
8. **An HTML comment at the foot for maintainers**: when to retake captures, platform quirks
   (GitHub video rules), and the open audience argument, recorded "on the record, not a decision."

Rules it embodies: facts by reference (numbers point at the generated artifact); Claude keeps it
**accurate and current**, but the **persuasive value case is a joint rewrite**, because whether prose
lands is the one signal Claude cannot generate.

**What the README makes clear is HRW-specific:** HRW is an *observer* (its failure mode is silent
misreporting) paired with a *reasoner* (point, then ask). The must-fire rule, the invent-nothing /
omit-nothing fidelity programme, rank 0 "shows something false", and the context hook all follow
from that pairing and are not general defaults. What generalizes is narrower: **any claim of
correctness says what its verification does not establish.**

### Anti-patterns to design against

| HRW symptom | root cause | skeleton countermeasure |
|---|---|---|
| CLAUDE.md 154 → 2,320 lines in a month | closed arcs and incident narratives kept in the mandatory path | a mandatory-path character ceiling from day one; closed work moves out |
| backlogs and logs over 5,000 lines | records held whole investigations | entry templates with a size norm; long material goes in its own doc, the entry links it |
| rules contradicting each other | copies drifting; conclusions promoted to rules | one home per fact; rulings go to the log, not to rules |
| budgets became a toll | ratchets set at the achieved value | ceilings derived from context cost, never re-tightened |
| process pestering the user (walk-tracking, ceremony) | bookkeeping without a consumer | cost rules: ceremony is opt-in and reserved for real defects |
| a charter clause false in silence | perishable names in binding text | Decision 13's test; perishables go in ideas |

---

## 7. Implications for the skeletons (proposal, not yet decided)

A minimal **new-project skeleton** that carries the lessons without the bulk:

```
README.md                 # human-facing: purpose, what it does, does it work (+ limits), start, docs, layout; maintainer comment at foot
CLAUDE.md                 # short: priorities, rules (each with scope + why), Current work, handoff, cost rules, pointers
.claude/settings.json     # optional context hook; permissions
docs/README.md            # index + status vocabulary + audience marks + the 3-line header convention
docs/CHARTER.md           # purpose, scope, numbered user decisions, amendment log; Decisions 10/11/13/16 pre-installed
docs/working-with-<user>.md
docs/running-things.md    # procedure: gate, test, build commands
docs/DECISIONS.md         # entry template; non-binding; supersession rule
docs/ideas.md             # numbered forever; tombstone + declined tables at the foot
docs/tech-debt.md         # triggers + priority order at the top; open-items table; ledger
docs/question-ledger.md   # optional: only for learning-centred projects
```

An **existing-project (analyze and improve) skeleton** would add a bootstrap procedure. It would
inventory existing docs and memory, route each fact by the who-authored-it test, port anything
living only in memory into the repo, seed the debt backlog from a first sweep using the three
triggers, and record the adoption in `DECISIONS.md`.

Open questions for the user are listed in the conversation that produced this file.
