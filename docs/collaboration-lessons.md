# Lessons learned — how Claude and I work together

**Purpose:** best practices for how Claude and I collaborate, distilled from HRW and kept
current as we gain experience. It is the source from which the templates are chosen.
**Status:** living document. Entries are added, revised, moved between sections, or retired as
evidence changes.
**Read when:** deciding what a template should contain; after a collaboration episode worth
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
into the templates. Those decisions are recorded in the *Template decisions* section at the foot.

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
  making me the writer. (But see *Ratifying Claude's reasoning as my own* under *What did not
  work*.) Evidence: `docs/CHARTER.md` amendment log, v1.13–v1.23.
- **I task Claude with a goal, not a file.** [general] *"Find bugs in the artifact pane"* beats
  *"refactor `app.rs`"*, because how Claude should approach the code depends on the goal.
  Evidence: 2026-08-21, `docs/working-with-doug.md`, *Two modes*.
- **My report names the symptom, so Claude starts from my noun.** [general] I see what Claude
  can't, such as the screen. An autoplay flash was chased through a plausible cause and a wasted
  commit, while my next sentence (*"a different scroll position"*) held the answer. Claude should
  look for the specific thing I named (an offset, a colour, an order) before hypothesising a
  mechanism. My volunteered details are not colour: *"the 0-second ticks for all three plots are
  aligned"* excluded two hypotheses, and half-using it cost two wrong fixes.
  Evidence: 2026-08-03, `DECISIONS.md`, *what Doug's reports were worth*; 2026-09-04, `CLAUDE.md`,
  *mine the report for its constraining noun*; 2026-09-25, `docs/tech-debt.md`, x-axis entry.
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

### My habits

- **I ask for evidence, and for a measurement instead of a feeling.** [general] *"Do we have
  evidence?"* made the data, not Claude, enumerate the sites. *"Are you confident that we will
  now experience less drift?"* exposed that nobody could know, and produced the "who caught it?"
  ledger. *"Accuracy is a requirement, verify"* stopped a wrong upstream report before it was
  filed. Evidence: 2026-08-15 and 2026-08-16, `DECISIONS.md` and `docs/tech-debt.md`, *the "who
  caught it?" ledger*; 2026-09-02, `CLAUDE.md`.
- **I diagnose friction accurately and retire what isn't paying for itself.** [general] I said
  *"we have been spending a lot of time running checkers"*; the checkers cost 6 seconds, and the
  real cost was the ceremony around them. I retired the size ratchet, the lab-tracking markers,
  the Play button, the HRW Answer and Lab mode, each once its value failed to show.
  Evidence: 2026-08-31, `DECISIONS.md`, *the walked:/authored: machinery is retired*; 2026-11-05,
  2026-11-07 and 2026-12-04, `DECISIONS.md`.
- **I review a whole arc and name the class, not just the instances.** [general] Reading the
  `app.rs` split paragraph by paragraph, I found that a policy had been misapplied. That turned
  four separately filed corrections into one named failure class: scope error.
  Evidence: 2026-08-21, `DECISIONS.md`, *three rulings from the post-`app.rs` review*.
- **I interview Claude about its priorities, and the answers show where the hierarchy has
  drifted.** [general] Asking Claude how it would decide something, and why, tests whether its
  hierarchy of priorities, rules and precedents still matches my goals. My prompt *"when
  attempting to make sense of all of these rules, you seem to struggle with conflicts"* led to an
  audit that found seven contradictions: five stale copies and two dropped scopes. Asking whether
  our ruling-versus-rule hierarchy was recorded found that it never said which wins, and that gap
  became charter Decision 23. Evidence: 2026-08-31, `CLAUDE.md`, *one home per fact*, and
  `docs/working-with-doug.md`; 2026-12-09, conversation.
- **When I ratify, I sometimes correct the draft, and the correction matters.** [general]
  Claude's draft of Decision 18 read a clause as assigning the lecturer's role away. I corrected
  it on ratification, and I proposed the *lab author* rename that fixed a fossil term the charter
  had shipped. Evidence: 2026-09-25, `docs/CHARTER.md` v1.14 and v1.15.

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

### My habits

- **Starting features before their goal was settled, or for a goal outside the project's
  purpose.** [general] The Play button was built so labs could be screen-recorded for LinkedIn,
  and was removed three months later. In my words, *"a LinkedIn-motivated feature was always kind
  of suspect."* Before it went, it had spawned an authoring rule constraining Claude's answers.
  The `authored:` markers protected a goal I had named once in passing; they were never used, and
  I withdrew the goal. The HRW Answer was built under my 2026-09-02 ruling to *"answer through
  HRW"*, against our founding thin-emitter agreement, and was removed when I restated that
  agreement. Lab mode *"never really worked all that well."* Experiments are cheap; the cost is
  the rules, documents and ceremony each one accrued before it was removed.
  Evidence: 2026-08-03 and 2026-11-05, 2026-08-31, 2026-11-07, `DECISIONS.md`; 2026-12-04,
  `docs/architecture.md`, *Lab mode — removed*.
- **Deciding quickly, then reversing.** [general] On 2026-12-03 I chose to move HRW's views into
  VS Code pages and remove the Question Bar. The entry was superseded the same day because the
  choice *"rested on a misunderstanding"*. The record doesn't say whose. The rule for when to
  rebase on upstream was restated four times between 11-06 and 11-28. The charter, our most
  binding document, was amended 23 times in five months, seven times on 2026-09-01 alone. Several
  amendments corrected an earlier one (v1.15, v1.16, v1.19, v1.21), despite the charter's own
  standard of *"amended deliberately, never drifted from."* Fast reversal is sometimes the right
  call; the cost is churn in documents meant to be stable.
  Evidence: 2026-12-03, `DECISIONS.md`; `CLAUDE.md`, *when to rebase again*; `docs/CHARTER.md`
  amendment log.
- **Ratifying Claude's reasoning as my own.** [general] I ratified the text of a Decision 2
  clause whose rationale was Claude's inference, not my stated reasoning, so the record had to
  warn later sessions not to cite it as my position. Decision 2's candidate list of robot kits,
  also ratified, was falsified within seven weeks. When ratifying, I should say whether I agree
  only with the text or also with its reasoning.
  Evidence: 2026-09-19, `DECISIONS.md`, *two v1.13 items accepted PROVISIONALLY*; 2026-09-01,
  `docs/CHARTER.md` Decision 13.
- **Approving numbers that had no derivation.** [general] The reading-budget targets (1,900 and
  250 lines) were *"approved by Doug, never derived from anything"*, and became a toll of fifteen
  raises in one day. A 30 GB memory ceiling I proposed could never have fired on a machine with
  31.7 GB total and 7.8 GB free. The question to ask before approving a number is "what is it
  derived from?" Evidence: 2026-08-31, `docs/reading-budgets.txt`; `docs/architecture.md`, *guard
  on free RAM*.
- **Stating important background late.** [general] Two months in, I mentioned that I had built
  DAE export and a generated C solver at Caterpillar, and that the goal was a career in VVUQ. Until
  then Claude had pitched half the material as introductions when it was reminders for me, and
  nothing in the repo said why any of it was being learned. A short intake at the start of a
  project would have carried both. Evidence: 2026-09-19, `docs/working-with-doug.md`, *He has
  built the back half of a Modelica compiler*.
- **Requesting UI layout changes that only I could verify.** [HRW-shaped, probably general] The
  divider and transport-bar arc was the largest cluster of rework in the project: eight commits,
  *"second theory dead"*. Layout is the one surface Claude's tests cannot check. I concluded on
  my own that I should *"minimize or even entirely avoid"* layout changes.
  Evidence: 2026-08-12 to 2026-08-23, `docs/tech-debt.md`, *the surface Doug's column keeps
  landing on is UI layout*.

---

## Template decisions

*My decisions about which entries go into the templates.*

**The selection test (my ruling, 2026-12-09):** a lesson earns a place in a template only if it
helps **one developer, working with Claude, with Claude generating 100 % of the code**, keep a
growing project workable. That means never hitting a wall where the code, documents or rules
outgrow what Claude can reliably hold and maintain. Lessons that only made sense for HRW's
particular subject do not qualify. See the
[README](../README.md#the-requirement-behind-everything-here-never-hit-a-wall).

| entry | decision | date |
|---|---|---|
| *Claude proposes ideas unprompted, into a numbered backlog* | **In the small template:** `FEATURES.md` has numbered Ideas (candidates, not commitments, numbers kept forever), a Ranked list that names items by number, and Delivered and declined. A bootstrap had ranked items by position, and the debt list already said "fix after Ranked item 2", which breaks on the first reordering. | 2026-12-10 |
| *Every rule states its scope, including what it does NOT forbid* | **In the small template:** each rule in `CLAUDE.md` gives its reason and what it doesn't forbid. A new project has no incidents yet, so the reason stands in for one. | 2026-12-10 |
| *Current work holds only what is in flight* | **In the small template:** a Current work section in `CLAUDE.md`, by backlog number, with a line deleted when its item lands. | 2026-12-10 |
| *"Who caught it?" is the signal for where checking is missing* | **In the small template:** one of the three triggers at the top of `TECH-DEBT.md`. | 2026-12-10 |
| The debt priority order ([analysis](hrw-analysis.md#4-the-tech-debt-backlog-docstech-debtmd)) | **In the small template:** "anything false or losing data first", at the top of `TECH-DEBT.md`. | 2026-12-10 |
| The three-line header ([analysis](hrw-analysis.md#the-document-index-and-the-three-line-header)) | **In the small template:** Purpose, Status and Read when open each file. | 2026-12-10 |
| Bugs in `TECH-DEBT.md`, gaps in `FEATURES.md` (as in HRW) | **In the small template:** a bug, including one shown by a failing test, is a `D` item; Ideas holds features and gaps; Ranked can name either. | 2026-12-10 |
| *Claude says which parts are test-verified and which are only reasoned* | **In the small template and the bootstrap:** each `D` item is marked `[confirmed]` (seen by running it) or `[read]` (from the code only). | 2026-12-10 |
| The kind of system, and its gaps | **In the small template and the bootstrap:** `FEATURES.md` names the kind of system; step 7 lists at most five gaps, marked `[gap]` in Ideas, as candidates, and builds none. | 2026-12-10 |
| *Where Claude can't see, my report is the verification* | **In the bootstrap:** a **Try it** step, offered before the questions: for a web service, a page of every endpoint and one button per suspected problem, served by `templates/try-it/serve.js`, with a launch configuration to debug the service while using it, and a Try it section in the README. Using the code is how I recognize bugs and gaps; what I find is recorded as found by me. | 2026-12-10 |
| *Where Claude can't see, my report is the verification*, for the debugger | **In the bootstrap and the small template:** the debug bridge, a VS Code extension in `templates/debug-bridge/` after HRW's, offered at Try it and installed only on my yes; it writes the stack and variables at each stop, and `CLAUDE.md` says to read them, checking `writtenAt`, `seq` and `stopped` first. | 2026-12-10 |
| A separate charter, decisions log, ledger and reading budgets | **Not in the small template:** for a small project their cost exceeds their use; `FEATURES.md` holds my decisions instead. **The decisions log was reversed the same day** (next row). | 2026-12-10 |
| A decisions log (`DECISIONS.md`) | **In the small template**, reversing the row above: every decision, who made it (including "accepting Claude's recommendation"), why, and the alternatives, with a changed decision recorded as a new entry that names the one it replaces. I can accept recommendations quickly and revisit any of them deliberately, and the record shows each change and its reason. The entry form is short, because HRW's log grew to 6,600 lines of essays. | 2026-12-10 |
| An assessment of the whole project, before its parts | **In the small template and the bootstrap:** `FEATURES.md` has an **Assessment**, and the bootstrap opens its questions with it (step 9a): a headline naming the kind of system and a verdict (not ready to ship, close to ready, or in good shape) against "Enough means", then why, what to prioritize, what to prototype, and which decisions might change course once the result is used. A bootstrap had given me only parts (a baseline, bugs, gaps), leaving me to judge where the project stood. The headline replaces the separate Kind of system line. | 2026-12-10 |

## Revision log

| date | change |
|---|---|
| 2026-12-09 | Created from the HRW snapshot at `d3eb2e4`. |
| 2026-12-09 | Added the template selection test (never hit a wall). |
| 2026-12-09 | Added *rulings override anything, conflicts announced first* (my statement in conversation) and *rank priorities explicitly*. |
| 2026-12-09 | Switched to first person: "I" is Doug. |
| 2026-12-09 | Analysis pass on my habits: a *My habits* subsection in both sections; two existing entries refined. |
| 2026-12-09 | Added *I interview Claude about its priorities*. |
| 2026-12-10 | First template decisions: six practices in the small template, four left out. |
| 2026-12-10 | Bugs in `TECH-DEBT.md` and gaps in `FEATURES.md`; bugs marked confirmed or read. |
| 2026-12-10 | The kind of system and at most five gaps, in the small template. |
| 2026-12-10 | A decisions log in the small template, reversing the morning's decision to leave it out. |
| 2026-12-10 | Try it in the bootstrap: a page, a debug configuration and a README section. |
| 2026-12-10 | The debug bridge, so Claude can read the debugger. |
| 2026-12-10 | An assessment of the whole project, headed by the kind of system and a verdict. |
