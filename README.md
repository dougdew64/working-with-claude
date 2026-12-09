# working-with-claude

**I built [HRW](https://github.com/dougdew64/rumoca/tree/hrw-rebase-0.11.0/hrw), more than 100,000 lines of Rust, as a single developer working with Claude
Code, and Claude wrote all of the code.** What kept a project that size workable for one person
is what this repository is about.

This project does three things:

1. **It analyzes and learns from how I have used AI to build software**, specifically HRW, built
   with Claude Code in
   [my fork of Rumoca, on the hrw-rebase-0.11.0 branch](https://github.com/dougdew64/rumoca/tree/hrw-rebase-0.11.0/hrw).
   Over several months of working with Claude, HRW accumulated a way of organizing project
   knowledge (a `CLAUDE.md`, a decisions log, an ideas backlog, a tech-debt backlog and more), and
   a record of which working practices helped and which did not.

   The analysis aims at objectivity. It covers both of us, so my habits that cause trouble are
   named as plainly as Claude's failures. Claude is also a participant, and its evidence is HRW's
   record, written mostly by Claude. So my own observations about how we work outrank anything
   derived from that record.
2. **It recommends improvements to how Claude and I work together in HRW.** Building on
   that analysis, Claude proposes changes, recorded in
   [`docs/recommendations.md`](docs/recommendations.md). A change can be to my behavior, to
   Claude's behavior, or to HRW itself. **The recommendations are only proposals: I decide which
   improvements are actually made.** Those I accept are applied back to HRW, so its rules,
   decisions and procedures are revised there, not only recorded here.
3. **It provides project starter templates based on the lessons from HRW**: skeletons for starting a
   new project, or for analyzing and improving an existing one. Each skeleton is meant to contain
   only the files and guidance that proved their worth, without HRW's project-specific weight.

Only the smallest template exists so far, as a draft carried over from an earlier starter
([`templates/small/`](templates/small/)). The [bootstrap procedure](bootstrap/README.md) adds it
to an existing project without cloning this repository. The rest will be chosen from the lessons
documents below.

## The requirement behind everything here: never hit a wall

**HRW was built by a single developer, me, working with Claude, and Claude generates 100 % of
the code.** HRW is more than 100,000 lines of Rust. A key requirement throughout has been that
the project must **never hit a wall as it grows**: a point where the code, the documents, or
the accumulated rules exceed what Claude can reliably hold, reason about and maintain, so that
progress stalls or quality silently degrades with no team to fall back on.

That requirement shaped most of what HRW learned:

- **Code is structured for Claude's comprehension**, because Claude is its author and primary
  maintainer. It is refactored when that improves Claude's ability to understand, maintain or
  test it, never to satisfy a line count.
- **Project knowledge lives in the repository, not in Claude's memory or in old
  conversations**, so a fresh session on any machine starts with everything it needs.
- **The documents a session must read first are kept small**, because the wall first appeared in
  the documents rather than in the code. `CLAUDE.md` grew from 154 to 2,320 lines in a month
  before that was brought under control.
- **Checks that fail by name are preferred over written rules**, because a single developer
  cannot review everything, and Claude cannot reliably detect its own mistakes from the inside.

**The templates inherit this requirement.** A practice earns its place in a template by helping
one developer and Claude keep a growing project workable. Practices that only made sense for
HRW's particular subject don't.

## Keeping Claude's decision-making aligned with my goals

When Claude writes 100 % of the code, every line reflects a decision Claude made, and Claude
makes those decisions through a hierarchy of priorities, rules and precedents. That hierarchy
lives in the charter, `CLAUDE.md`, the procedures and the decisions log. **If that hierarchy is
inconsistent with my goals, the code drifts away from them**, often silently, because I don't
review every line. So keeping the hierarchy consistent with my goals matters as much as anything
else in the project.

**It has been hard to keep consistent.** Rules were added from one-off conclusions. Copies of the
same rule drifted apart. A rule written for one situation got applied to a wider one. On one day
alone, an audit found seven apparent contradictions among HRW's governing documents. None of them
was a real disagreement about what I want, but each could have steered Claude wrong.

**Often the most effective way to find these problems is to interview Claude** about its
priorities in HRW, and check whether its decision-making is aligned with my goals. What it says
it would do, and why, shows where the hierarchy has drifted, and points to improvements. During
those interviews I'm sometimes reminded of the scene in *Westworld* where Dolores is asked
whether she has ever questioned the nature of her reality
([clip](https://www.youtube.com/watch?v=RRWTVhA2zEM)).

## Documents

| document | role |
|---|---|
| [`docs/hrw-analysis.md`](docs/hrw-analysis.md) | **What HRW's documents are and how they fit together.** Covers the roles of `CLAUDE.md`, the charter, the decisions log, the ideas and tech-debt backlogs, and the README, along with the rules that keep them consistent and the ways they grew too large. It describes the *structure* the templates may borrow. |
| [`docs/collaboration-lessons.md`](docs/collaboration-lessons.md) | **Best practices for how I work with Claude**, in two sections: *What works well* and *What did not work*. Each lesson is short and points at the evidence in HRW. This is a living document that grows as we gain experience, and its *Skeleton decisions* table records which lessons go into the templates. |
| [`docs/recommendations.md`](docs/recommendations.md) | **Recommended improvements** that come out of the lessons: changes in my behavior, in Claude's behavior, or to HRW. Each has a status, and I decide which are accepted. Accepted changes to HRW are applied through the procedure below. |
| [`docs/analysis-procedure.md`](docs/analysis-procedure.md) | **How the other two were produced, and how they stay current.** It lists the sources read and how lessons were selected, the method's known limits, the steps for updating after HRW changes or after a lesson is stated in conversation, how lessons are applied back to HRW (with a feedback log), and a sync log of which HRW commit each document reflects. |
| [`bootstrap/README.md`](bootstrap/README.md) | **How to add a template to an existing project**, step by step, with the decisions only the project's developer can make marked. Written so I can follow it by hand, or a Claude session in the other project can follow it from its GitHub URL. |

**Voice:** every document here is written in the first person. "I" is me (Doug), "we" is Claude
and me, and Claude is "Claude". Text quoted from HRW keeps HRW's own wording.

**Reading order:** start with the lessons, which hold the conclusions, then the
recommendations, which say what to change. Read the analysis for the structure behind them, and
the procedure when updating any of them or judging how far to trust them.

## Status

- Analysis and lessons: first pass complete (see the sync log for the HRW commit).
- Skeleton decisions: not yet made.
- Templates: the small template is a draft, not yet checked against the skeleton decisions.
- Bootstrap procedure: drafted for the small template; not yet tried on a real project.
- Improvements applied back to HRW: see the feedback log in
  [`docs/analysis-procedure.md`](docs/analysis-procedure.md#feedback-log).
