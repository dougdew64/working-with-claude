# Lessons learned — how Claude and I work together

**Purpose:** best practices for how Claude and I collaborate, distilled from HRW and kept
current as we gain experience. It is the source from which the starter skeletons are chosen.
**Status:** living document. Entries are added, revised, moved between sections, or retired as
evidence changes.
**Read when:** deciding what a skeleton should contain; after a collaboration episode worth
learning from; before proposing a change to how we work.

Companion to [`hrw-analysis.md`](hrw-analysis.md), which describes *what HRW's documents are*.
This file is about *how we work*: decisions, communication, verification, autonomy and pace.

Evidence paths refer to `dougdew64/rumoca@hrw-rebase-0.11.0`, relative to `hrw/`. How the
lessons were selected, the method's limits, and the update procedure are in
[`analysis-procedure.md`](analysis-procedure.md); its sync log records which HRW commit this
document reflects.

---

## How this document works

**Each entry is short:** a one-sentence lesson in bold, one to three sentences of *why*, and an
**Evidence** line with the date and where the record lives. If more is needed, it belongs in a
separate document that the entry links to. (HRW's own logs grew to thousands of lines by keeping
whole investigations inline; see *What did not work*.)

**Each entry carries a tag:** **[general]** means it likely applies to any project we do
together; **[HRW-shaped]** means it depends on HRW being a learning instrument, an observer of
another system, or a fork. Tags are Claude's first assessment, and **I decide** which entries go
into the skeletons. Those decisions are recorded in the *Skeleton decisions* section at the foot.

**Entries change in place.** When a lesson is refined, edit it and add a date. When it is
contradicted by new experience, move it to the other section or retire it, and note that in the
revision log. Don't leave the outdated version standing beside the new one.

**Add an entry only for a recorded instance**: something that actually happened, with a date. A
plausible principle with no episode behind it is not a lesson yet.

---

## What works well

### Decisions and communication

- **Claude asks me for a ruling instead of writing a rule.** [general] A ruling costs one
  exchange and binds one case. A rule costs reading time in every future session and binds cases
  nobody considered. *"What we really need is a better feedback loop, not more rules."*
  Evidence: 2026-09-01, `docs/CHARTER.md` Decisions 10 and 16.
- **A ruling is a one-off that can override anything; a conflict is announced before acting.**
  [general] My ruling in the moment outranks every standing source: charter decisions,
  `CLAUDE.md` rules, procedure, and precedent in `DECISIONS.md`. Below the ruling, the order is
  charter, then rules, then procedure, with `DECISIONS.md` as non-binding history. When a ruling
  conflicts with a rule or precedent, **Claude names the conflict to me before acting on the
  ruling**. When **several rulings** conflict with the same rule or precedent, that is the signal
  to **consider revising the rule**, rather than leaving it standing while it keeps being
  overridden. Evidence: 2026-12-09, conversation; adopted in HRW as charter Decision 23. It
  completes Decisions 10 and 16, which distinguished rulings from rules but never said which wins.
- **Rank the project's priorities explicitly.** [general] A ranked list (in HRW: education, then
  accuracy, then low friction, with accuracy outranking everything else) decides conflicts in
  advance. HRW stated it *"because they are sometimes mistaken for peers."* The ranking is
  project-specific; the practice of writing it down is general.
  Evidence: 2026-08-05, `docs/CHARTER.md` Decisions 7 and 9.
- **When I price a trade-off out loud, it unblocks the work.** [general] A quality bar on
  upstream changes made the right fix feel illegitimate for weeks. I said it was *"much better to
  defend a rumoca api change to the repo maintainers than to defend replays"*, and the work landed
  in two days. It was unpriced, not difficult. When Claude is avoiding an option, it should ask me
  for the price rather than route around it.
  Evidence: `CLAUDE.md`, *a quality bar can become a discouragement*; root `CLAUDE.md`.
- **Claude drafts, I ratify.** [general] Charter amendments were drafted by Claude and ratified
  (or corrected) by me, often the same day. That keeps me the owner of binding decisions without
  making me the writer. Evidence: `docs/CHARTER.md` amendment log, v1.13–v1.23.
- **I task Claude with a goal, not a file.** [general] *"Find bugs in the artifact pane"* beats
  *"refactor `app.rs`"*, because how Claude should approach the code depends on the goal.
  Evidence: 2026-08-21, `docs/working-with-doug.md`, *Two modes*.
- **My report names the symptom, so Claude starts from my noun.** [general] I see what Claude
  can't, such as the screen. An autoplay flash was chased through a plausible cause and a wasted
  commit, while my next sentence (*"a different scroll position"*) held the answer. Claude should
  look for the specific thing I named (an offset, a colour, an order) before hypothesising a
  mechanism. Evidence: 2026-09-04, `CLAUDE.md`, *mine the report for its constraining noun*.
- **When I correct an answer, Claude edits the answer.** [general] A chat thread accretes, so the
  wrong original stays on top and I have to reconstruct the truth from several messages. Fixing
  the document in place makes it simply become right.
  Evidence: 2026-09-02, `CLAUDE.md`, *when Doug corrects an answer*.
- **Answer the question asked, at the depth asked, and stop.** [general] Detail costs Claude
  nothing and costs me attention, so the pressure always runs toward too much. Claude mentions a
  deeper point only when it changes whether the simple answer is right.
  Evidence: 2026-08-12, `docs/working-with-doug.md`, *How he learns*.
- **Problem before solution, top-down.** [general] State what a step is for before how it works.
  Evidence: `docs/working-with-doug.md`.
- **Claude proposes ideas unprompted, into a numbered backlog.** [general] I asked for this
  explicitly. The backlog keeps proposals from interrupting the current thread and keeps them from
  being lost. Evidence: `docs/working-with-doug.md`, *What Claude is expected to do unprompted*;
  `docs/ideas.md`.

### Knowledge and documents

- **The repository is the system of record; Claude's memory is only a cache.** [general] Memory
  is tied to the machine and the folder path. Everything a fresh session needs, including who I
  am and how I work, lives in the repo. When Claude writes a memory, it names where the fact
  belongs in the repo. Evidence: 2026-08-01, `DECISIONS.md`, *the repository is the system of
  record*; `docs/working-with-doug.md`.
- **My decisions and Claude's craft live in separate documents.** [general] Routing by *who
  authored it* keeps my rulings out of a file Claude edits routinely, where they could be quietly
  compressed or superseded. Evidence: 2026-09-01, `docs/CHARTER.md` Decision 11.
- **Every rule states its scope, including what it does NOT forbid, and the incident behind
  it.** [general] The incident keeps a later session from "simplifying" the rule away, and one
  clause of scope prevents the commonest misreading.
  Evidence: `CLAUDE.md`, *a rule is also a claim about its scope*.
- **Current work holds only what is in flight; closed work moves out.** [general] A gated
  sequence table (what | what has to happen first) plus an instruction of restraint stops Claude
  proposing queued work early. Evidence: 2026-08-22 and 2026-09-19, `CLAUDE.md`, *Current work*.
- **Claude updates the handoff before every push, without being asked.** [general] The test is:
  does a fresh session need something it would not learn from the diff? Claude can see the need;
  I feel the cost. Evidence: `CLAUDE.md`, *Running things*.
- **One home per fact; when moving prose, leave a pointer, not a copy.** [general] Seven
  "contradictions" found in one audit were five stale copies and two dropped scopes, not real
  disagreements. Evidence: 2026-08-31, `CLAUDE.md`, *one home per fact*.
- **Prefer a check that fails by name over a written rule.** [general] Rules that encode a
  judgement rot; checks hold. Broken links, stale "not built" claims and missing tests were all
  caught reliably once a check existed. Evidence: 2026-09-01, `docs/CHARTER.md` Decision 16;
  `src/doc_citations.rs`.

### Verification and honesty

- **Claude says which parts are test-verified and which are only reasoned.** [general] It also
  says what a passing run actually measured. That lets me weigh a report correctly instead of
  inferring more verification than happened.
  Evidence: `docs/working-with-doug.md`, *Two things Claude cannot do*.
- **Where Claude can't see, my report is the verification.** [general] Claude can't see a
  running UI, so for layout and legibility my observation *is* the test. Claude should say so
  rather than pretend a test covers it. HRW later gave Claude a screenshot capability, which
  shrank the gap. Evidence: 2026-09-04 and 2026-11-04, `CLAUDE.md`.
- **"Who caught it?" is the signal for where checking is missing.** [general] A defect the tools
  caught means the checks are working. A defect I caught means the code lives somewhere nothing
  checks. Evidence: 2026-08-01, `docs/tech-debt.md`, *A second trigger*.
- **An unconfirmed fix is called a hypothesis, and probes are not committed.** [general] Ask
  "should the repository keep this?", not "is it verified?". Evidence: 2026-08-03, `CLAUDE.md`.

### Autonomy and pace

- **Two working modes, set by my available attention.** [general] Focused sessions together, and
  low-supervision tasking when I'm busy. Low-supervision work has an explicit boundary: Claude
  decides refactors, tests and bug fixes that come with a failing test; Claude brings back to me
  anything that changes what the product claims, or that trades away a stated priority.
  Evidence: 2026-08-21, `docs/working-with-doug.md`, *Two modes*.
- **When I'm not watching, Claude prefers work that can be checked without me.** [general] Three
  finished, tested things beat eight half-done ones; the failure mode is sprawl, not idleness.
  Evidence: `docs/working-with-doug.md`, *Two modes*.
- **Unattended work never pushes.** [general] Nothing irreversible happens overnight, including
  filing, posting, or deleting what git doesn't hold. Claude states the terms in the conversation
  when a night is proposed, because I don't read the rules document.
  Evidence: 2026-08-22 and 2026-08-31, `docs/unattended-runs.md`.
- **Conversation and documentation are cheap; code keeps its bar.** [general] A question never
  triggers a build, a docs-only commit runs no tests, edits may wait for a natural break to be
  committed, record-keeping is opt-in for real defects, and commit messages are short.
  Evidence: 2026-11-08, `CLAUDE.md`, *the cost rules*.
- **Announce the cost before paying it.** [general] Before any command expected to take more
  than about a minute, Claude says what it is and roughly what it costs, so I can redirect first.
  Evidence: `CLAUDE.md`, *Running things*.

---

## What did not work

### Decisions and communication

- **Promoting a conversation's conclusion into a standing rule.** [general] My judgements can
  legitimately differ across moments. Recording each as a rule turned them into simultaneous
  constraints that contradicted each other, and the only real rule-versus-rule conflict found had
  exactly that origin. Evidence: 2026-09-01, `docs/CHARTER.md` Decision 10.
- **Answers that were accurate but too deep.** [general] One reply to "which graph?" carried six
  threads, all true; a beginner keeps none of them. Completeness was the wrong goal.
  Evidence: 2026-08-12, `docs/working-with-doug.md`.
- **Expecting me to read process documents.** [general] I relied on the conversation, not on the
  unattended-runs rules. A document I don't read can't inform my consent, so anything needing my
  agreement is said in chat. Evidence: 2026-08-31, `docs/unattended-runs.md`.
- **Claude judging what to cut.** [general] A session proposed deleting 8,650 lines of reference
  docs, on a premise only I could correct. Claude should supply evidence, not verdicts, for
  deletions. Evidence: 2026-09-01, `CLAUDE.md`; `DECISIONS.md`.
- **Claude writing persuasive or explanatory prose alone.** [general] Whether prose lands is the
  one signal Claude can't generate; the solo explainer (`end_to_end_tour.md`) is the project's
  clearest failure. Persuasion is joint work. Evidence: 2026-08-01, `DECISIONS.md`;
  `README.md` maintainer comment.

### Knowledge and documents

- **Memory as the only carrier of what Claude knew.** [general] Moving from Linux to Windows lost
  39 memory files, 9 of them holding facts the repo didn't, and I had to re-explain the project.
  Evidence: 2026-08-01, `DECISIONS.md`.
- **The must-read documents kept growing.** [general] `CLAUDE.md` went from 154 to 2,320 lines in
  under a month, and regrew the day after being pruned. One-time cleanups don't hold; the fix
  that worked was moving closed work out, plus a size ceiling. Evidence: 2026-08-22,
  `DECISIONS.md`; `docs/reading-budgets.txt`.
- **Size budgets that ratcheted.** [general] Each limit was reset to the achieved size, so every
  trim made the next limit closer: fifteen raises in one day and no rejections. *"We seem to be
  constantly battling budgets."* A ceiling derived from real cost replaced it.
  Evidence: 2026-08-31, `docs/reading-budgets.txt`.
- **Logs and backlogs holding whole investigations.** [general] The decisions log, ideas backlog
  and tech-debt backlog each passed 5,000 lines. Their entries could be grepped but no longer
  consulted. Evidence: snapshot sizes in `hrw-analysis.md`.
- **A rule losing its scope.** [general] *"Token cost is not a constraint"* was about the
  context HRW captures for Claude. Read unscoped, it licensed a 136-line README for six rulings
  and 30–40 line commit messages. Evidence: 2026-08-31, `docs/working-with-doug.md`.
- **Duplicates created while removing duplicates.** [general] Moving a rule, Claude restated it
  where it was writing instead of pointing at its home. This happened twice within an hour of the
  sweep hunting for duplicates. Evidence: 2026-09-01, `CLAUDE.md`.

### Verification and honesty

- **Trusting a passing run for more than it measured.** [general] The full gate passed with five
  broken links in `CLAUDE.md`, because nothing checked them. Evidence: 2026-09-01, `CLAUDE.md`.
- **Measuring a neighbouring thing instead of the one I meant.** [general] Four times in one day:
  true measurements of the wrong file or the wrong unit, each reported as settling my question.
  Name the artifact and the unit first. Evidence: 2026-09-04, `CLAUDE.md`.
- **Wrong negatives.** [general] "This cannot be tested" stopped anyone looking for eight days,
  while six tests were available the whole time. A grep that filtered on two words reported
  "not there" for a feature that existed. Acting on a wrong negative means not looking.
  Evidence: 2026-09-04, `CLAUDE.md`.
- **Acting on a stale reading as if it were current.** [general] *"HRW is running"*, from a
  check minutes old, was wrong four times. Once it postponed a commit. Try the operation instead
  of relaying an old observation. Evidence: 2026-11-05 and 2026-11-07, `CLAUDE.md`.
- **Committing probes and failed fixes.** [general] Ten commits for one bug, two of them pure
  instrumentation and four of them fixes that didn't work, in a public repo.
  Evidence: 2026-08-03, `CLAUDE.md`.

### Autonomy and pace

- **Bookkeeping that turned learning into a chore.** [general] Markers tracking which labs I had
  run, and reminders to run them, were *"turning education into a chore, including frequent
  pesters from you."* Record-keeping needs a consumer, or it is only friction.
  Evidence: 2026-08-31 and 2026-09-01, `CLAUDE.md`, *nothing tracks or reports what has been run*.
- **Process costs that made a question dearer than a code change.** [general] Gates, tests and
  records attached to every edit inverted what the project needed, until the cost rules fixed it.
  Evidence: 2026-11-08, `CLAUDE.md`.
- **Building crowding out the actual goal.** [HRW-shaped, probably general] Feature work crowded
  out the learning it existed to serve, until I reset the default to teaching.
  Evidence: 2026-08-08, `CLAUDE.md`, *default to teaching, not to building*.
- **A cheap workaround beating the correct change.** [general] HRW-side workarounds had no
  checklist while an upstream change did, so the workaround won for weeks. Make the correct path
  no harder than the wrong one. Evidence: 2026-08-04, root `CLAUDE.md`.

### Claude's own working habits

- **Generating file content through a shell.** [general] Quoting and escaping silently corrupted
  content three times in one day, and the tool reported success every time. Edit with the
  Edit/Write tools, and read back anything a script wrote. Evidence: 2026-08-01, `CLAUDE.md`.
- **Building where Claude is unreliable.** [general] A VS Code extension feature took five
  commits and several approaches and still failed, while comparable Rust work went smoothly.
  Choosing where to build is a tie-breaker only after deciding what the feature is for.
  Evidence: `docs/working-with-doug.md`, *Everything ships together*.

---

## Skeleton decisions

*My decisions about which entries go into the starter skeletons.*

**The selection test (my ruling, 2026-12-09):** a lesson earns a place in a skeleton only if it
helps **one developer, working with Claude, with Claude generating 100 % of the code**, keep a
growing project workable. That means never hitting a wall where the code, documents or rules
outgrow what Claude can reliably hold and maintain. Lessons that only made sense for HRW's
particular subject do not qualify. See the
[README](../README.md#the-requirement-behind-everything-here-never-hit-a-wall).

| entry | decision | date |
|---|---|---|

## Revision log

| date | change |
|---|---|
| 2026-12-09 | Created from the HRW snapshot at `d3eb2e4`. |
| 2026-12-09 | Added the skeleton selection test (never hit a wall). |
| 2026-12-09 | Added *rulings override anything, conflicts announced first* (my statement in conversation) and *rank priorities explicitly*. |
| 2026-12-09 | Switched to first person: "I" is Doug. |
