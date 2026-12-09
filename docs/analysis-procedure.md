# Procedure — analysing HRW and maintaining the lessons

**Purpose:** how [`hrw-analysis.md`](hrw-analysis.md) and
[`collaboration-lessons.md`](collaboration-lessons.md) were produced, what that method can and
cannot see, and how both documents are kept up to date.
**Status:** procedure. The *Sync log* at the foot is the one place that records which HRW commit
each document reflects.
**Read when:** before updating either document; when judging how far to trust them.

---

## 1. Sources

The source is `dougdew64/rumoca`, branch `hrw-rebase-0.11.0`, cloned into a scratch directory.
It is not vendored into this repo.

| source | role | how it was read (first pass) |
|---|---|---|
| root `CLAUDE.md`, `AGENTS.md`, `.claude/settings.json` | top-level routing, hooks | in full |
| `hrw/CLAUDE.md` | rules, current work, craft | in full |
| `hrw/docs/CHARTER.md` | user decisions | amendment log; Decisions 10, 11, 12, 13, 16 in full |
| `hrw/docs/working-with-doug.md` | the user, and the working agreements | sections on learning, unprompted work, standing rules, and limits, in full |
| `hrw/docs/README.md`, `hrw/docs/reading-budgets.txt` | index, status vocabulary, size limits | in full |
| `hrw/DECISIONS.md` (~6,600 lines) | history | head, heading outline, tail, and the entries cited by other docs |
| `hrw/docs/ideas.md` (~7,300 lines) | ideas backlog | head, heading outline, *Delivered and closed*, one declined item (#50) |
| `hrw/docs/tech-debt.md` (~5,000 lines) | debt backlog | head, the three triggers, priority order, holes, sweep history, heading outline |
| `hrw/README.md` | human-facing front page | in full (at `d3eb2e4`) |
| `hrw/docs/unattended-runs.md`, `question-ledger.md`, `context-assembly.md`, `src/context_hook.rs` | supporting practices | opening sections; the module doc comment |

**Not read:** the three large records in full; git history beyond the last 50 commits (the
clone is shallow, and HRW's earlier history lives on the frozen `hrw` branch); the other ~60
documents in `hrw/docs/`; source code beyond the hook and checker names.

## 2. How lessons were selected

1. **Collect candidates** from places where HRW records a correction. These are rules with a
   dated incident, DECISIONS entries quoting Doug, charter amendments, tech-debt's "who caught
   it?" material, and the "what this does NOT forbid" passages.
2. **Keep only candidates that are about working together**: decisions, communication,
   verification, autonomy, pace, documents, and Claude's habits. Product-specific design (HRW's
   views, Rumoca instrumentation, specimens) goes to `hrw-analysis.md` or nowhere.
3. **Require a recorded instance.** Each lesson needs a dated episode in the HRW record. A
   principle with no episode behind it is not admitted.
4. **Sort by outcome.** A lesson goes in *What works well* if the practice was adopted and held.
   It goes in *What did not work* if it was abandoned, reversed or corrected. Many lessons are a
   pair (the failure, then the fix), and the pair is split across the two sections.
5. **Condense.** Each entry gets one lesson sentence, one to three sentences of why, and an
   evidence pointer, with the quotation kept only where Doug's words carry the reason.
6. **Tag** each entry [general] or [HRW-shaped]. This is Claude's assessment. Whether an entry
   goes into a skeleton is Doug's decision.

## 3. Known limits of this method

- **The evidence is HRW's own account, written mostly by Claude.** Lessons nobody wrote down
  are invisible, and the record reflects what Claude judged worth recording. Doug's view enters
  through quotations and corrections, not as an independent source. **Lessons Doug states
  directly outrank anything derived from the record.**
- **Partial reading of the big records.** Lessons that live only deep inside `DECISIONS.md`,
  `ideas.md` or `tech-debt.md` may be missed.
- **Dates are when something was recorded,** which may be later than when it happened.
- **The [general] tags are untested.** No project besides HRW has yet used these practices.

## 4. Updating

### When

- Doug says HRW has changed, or asks for an update.
- Doug states a lesson directly in conversation, in any project.
- Before Doug makes skeleton decisions, if the last sync is more than a few weeks old.
- When we gain experience in **this** project or a project started from a skeleton. Those are
  lessons too, and they test the [general] tags.

### Steps for a sync with HRW

1. **Fetch** the branch, with enough depth to reach the last synced commit from the *Sync log*
   (or unshallow the clone).
2. **List what changed** since that commit:
   `git log --oneline <last>..HEAD -- hrw/CLAUDE.md hrw/DECISIONS.md hrw/docs/ hrw/README.md CLAUDE.md`,
   then read the diffs. `DECISIONS.md` and the ledgers are append-mostly, so the new tail is
   usually the substance. Commits whose subject includes `(Doug)` record his rulings and get
   read first.
3. **Classify each change** as one of:
   - **refines** an existing lesson: edit the entry in place and add the date;
   - **contradicts** an existing lesson: move or rewrite the entry, and say so in the revision
     log;
   - **new lesson**: admit it only under the rules in §2;
   - **structural change** to HRW's documents: update `hrw-analysis.md`;
   - **nothing for us**: skip it.
4. **Apply** the edits. Remove superseded text; never leave an old and a new version side by
   side.
5. **Record** the sync in the *Sync log* below and add a line to each changed document's
   revision log (or, for `hrw-analysis.md`, its header).
6. **Report in the conversation** what changed and why, and list any entry whose tag or section
   moved, because those may affect skeleton decisions already made.

### Steps for a lesson stated in conversation

Add or edit the entry, with evidence `<date>, conversation`, and record the change in the
revision log. If it conflicts with a lesson derived from the HRW record, Doug's statement wins.
Note the conflict rather than silently dropping the old entry.

### Who decides what

Claude maintains these three documents and reports each change in the conversation. Doug's
decisions live in the *Skeleton decisions* table in `collaboration-lessons.md`, and Claude does
not edit that table except to record a decision Doug has stated.

---

## Sync log

| date | HRW commit | documents updated | scope |
|---|---|---|---|
| 2026-12-09 | `49168ae` | `hrw-analysis.md` | first pass, sources as in §1 |
| 2026-12-09 | `d3eb2e4` | `hrw-analysis.md` (README section), `collaboration-lessons.md` (created) | `hrw/README.md` re-read; `working-with-doug.md` sections read in full |
