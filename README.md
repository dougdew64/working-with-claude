# working-with-claude

**I built [HRW](https://github.com/dougdew64/rumoca/tree/hrw-rebase-0.11.0/hrw), more than 100,000 lines of Rust, as a single developer working with Claude
Code, and Claude wrote all of the code.** What kept a project that size workable for one person
is what this repository is about.

**To bootstrap a project,** start a Claude Code session at its root and say:

> Follow the bootstrap procedure in github.com/dougdew64/working-with-claude

The procedure is
[`bootstrap/README.md`](https://raw.githubusercontent.com/dougdew64/working-with-claude/main/bootstrap/README.md);
Claude downloads it with `curl` and follows its steps. [More below](#bootstrapping-an-existing-project), and
[a bootstrap, step by step](#a-bootstrap-step-by-step), with screenshots.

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
3. **It brings my lessons from HRW to any project, through a bootstrap.** One prompt, in a Claude
   Code session in another project, runs a [procedure](bootstrap/README.md) that adds a small
   template to it: standing rules for Claude, a features backlog and a tech-debt backlog. Claude
   reads the project and drafts, and I answer the questions only I can answer. The template is
   meant to hold only what proved its worth in HRW, without HRW's project-specific weight. It is
   still a draft ([`templates/small/`](templates/small/)), and what goes into it will be chosen
   from the lessons documents below.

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

## Bootstrapping an existing project

The bootstrap adds the small template to a project that already has code, tests and a README,
without cloning this repository. Why I use it:

- **It brings my lessons from HRW to any project.** The practices that kept HRW workable at more
  than 100,000 lines arrive on day one, not after the project has grown into the problems they
  solve.
- **It speeds my ramp-up on a project.** Claude reads the code, runs the tests and comes back with
  what works, what is broken and what is left. Within one session I am making decisions about the
  project instead of still reading my way into it.
- **It puts the project's knowledge in the repository.** The baseline, my rulings and the
  priorities are written where every later session, on any machine, will read them, not left in my
  head or in one conversation.
- **It asks me, up front, the questions only I can answer.** Otherwise Claude would answer them
  itself, and its guesses would quietly become the project's direction (see
  [above](#keeping-claudes-decision-making-aligned-with-my-goals)).

**The small template** is four files, each a cut-down version of what HRW uses:

| file | holds | from HRW |
|---|---|---|
| `CLAUDE.md` | the commands; the rules, each with its reason and what it doesn't forbid; current work; where things live | HRW's `CLAUDE.md`, cut to what a small project needs |
| `FEATURES.md` | what "enough" means; an assessment, headed by the kind of system and a verdict (not ready to ship, close to ready, or in good shape), with what to do first, what to prototype and what might change course; the backlog: ideas and gaps, numbered for good, which are candidates, and the ranked list of what ships | HRW's charter scope and ideas backlog, in one file |
| `TECH-DEBT.md` | the order (anything false or losing data first); when to look for more ("who caught it?"); the bugs and other deferred problems, numbered, each confirmed or only read | HRW's tech-debt backlog, with its triggers and priority order in two paragraphs |
| `DECISIONS.md` | every decision: what, who decided (including "accepting Claude's recommendation"), why, and what else was considered; a changed decision is a new entry naming the one it replaces | HRW's decisions log, with a short entry form so it stays something a session can read |

Each file opens with HRW's three-line header: Purpose, Status, Read when.

**Try it.** The best way for me to recognize a bug or a gap is to use the code, so the bootstrap
also sets up a way to try it, and offers it before asking me anything. For a web service that is a
page (`try-it/index.html`) listing every endpoint with an editable request and a **Send** button,
and one button per suspected problem showing what happens; a small server from this repository,
[`templates/try-it/serve.js`](templates/try-it/serve.js), serves the page and forwards requests to
the service. A `.vscode/launch.json` starts the service under the debugger, so I can hit breakpoints
while using the page, and the README's **Try it** section says how to start it all.

**Claude can see the debugger.** On its own, Claude can't see a debug session. The bootstrap
offers to install a small VS Code extension, the [debug bridge](templates/debug-bridge/README.md),
that writes the stack and local variables to `.vscode/debug-state.json` at every stop, so when I
stop at a breakpoint and ask what Claude sees, it reads the real values. HRW had the same bridge. Which HRW lessons are in
the template, and why, is recorded in
[Template decisions](docs/collaboration-lessons.md#template-decisions).

In a Claude Code session at the root of that project, I say:

> Follow the bootstrap procedure in github.com/dougdew64/working-with-claude

That is short enough to type. Claude reads this README, finds the procedure from the line at the
top, and downloads it. The full form names the procedure's file directly:

> Fetch https://raw.githubusercontent.com/dougdew64/working-with-claude/main/bootstrap/README.md
> with curl and follow it.

Claude downloads the template files from GitHub at one pinned commit, finds and runs the project's
commands, and records the test results as a baseline. Then it asks me the questions only I can
answer:

- for each failing test, whether the test or the code is wrong;
- what "enough" means for the project;
- what is left to do, and in what order;
- what to do about each problem it found.

It fills in the files from my answers, changes no code and no tests, and leaves the commit to me.
The [procedure](bootstrap/README.md) lists every step, with the commands to run it by hand.

## A bootstrap, step by step

This is a real bootstrap of `team-tasks`, a small task-tracking HTTP API in Node and Express: from the
prompt, through trying the service, to Claude reading the debugger and recommending a fix. It took
about fifteen minutes. The layout used throughout is Run and Debug on the left, the Claude Code
session in the middle, and the Integrated Browser or the editor on the right.

### 1. Start it, and read what comes back

In a Claude Code session at the project's root, type the prompt:

> Follow the bootstrap procedure in github.com/dougdew64/working-with-claude

Two minutes later, Claude stops where it needs me.

![The bootstrap's report and questions in the middle, the Try it page on the right](docs/images/bootstrap-guide-1-questions-and-try-it.png)

What it reports, before asking anything:

- **The baseline:** three tests, one passing, and the two failing tests named.
- **What it added:** the four template files, a Try it page in `try-it/`, a `.vscode/launch.json`,
  and a Try it section in the README. It changed no code and no tests, and committed nothing.
- **Try it first (recommended):** in Run and Debug, choose **Try it** and start it; it runs the
  service under the debugger and serves the page. Then run **Browser: Open Integrated Browser** from
  the Command Palette and open `http://localhost:4100/try-it`. The page has every endpoint, with an
  editable request and a **Send** button.
- **Bugs,** D1 to D6, each confirmed by running it, with where it is and a suggested disposition
  (for example "fix first (loses data)").
- **Ideas and gaps:** the kind of system ("a small in-memory HTTP task service for one team, with
  expiring tasks"), and numbered items, the gaps marked `[gap]`.
- **Your decisions:** numbered questions, each with Claude's recommendation: is the test or the code
  wrong for each failing test, what "enough" means, what ships in what order, where the README's
  notes should live, and the bug dispositions. **"Accept all" is a valid answer.**
- **The debug bridge,** asked separately from "accept all" because it installs a VS Code extension:
  Claude says what it read in the extension's source and what the extension writes.

### 2. Accept, install the bridge, and show a bug

I answered **"Accept all and install the extension."**

![Claude installs the bridge and records the decisions; the Try it page shows D5 failing](docs/images/bootstrap-guide-2-install-and-show-a-bug.png)

Claude installed the bridge, recorded every decision in `DECISIONS.md` (each marked as its
recommendation that I accepted), put the ranked list in `FEATURES.md` and the bugs in
`TECH-DEBT.md`, and said how to check that the bridge is active: **Claude sees the debugger** at the
left of the status bar, or else **Developer: Reload Window**. It asked before committing.

On the page, each bug has a **Show** button that says what a correct service would do, makes the
request, and shows what actually happens. **Show D5** completes a task with no assignee, and the
service stops: the page shows a 502. I asked Claude where to set a breakpoint for D5. It named the
line (`app.js:45`), what to look at when it stops, and what Step Into and Continue would show.

### 3. Stop at the breakpoint

![Paused at notify.js line 5 with the task's variables on the left; Claude sees the debugger in the status bar](docs/images/bootstrap-guide-3-stopped-at-a-breakpoint.png)

With the breakpoint set, I restarted **Debug the service**, clicked **Show D5** again and stepped
into `notifyAssignee`. VS Code is paused on the `throw` at `notify.js:5`: the Variables view shows
`assignee = undefined` and `done = true`, the call stack runs from the complete handler down through
Express, and the status bar shows **Claude sees the debugger**.

### 4. Ask Claude what it sees

![Claude reads the debugger's state, explains the stop, and recommends a fix in two parts](docs/images/bootstrap-guide-4-claude-sees-the-debugger.png)

I asked: **"What do you see in the debugger?"** Claude read `.vscode/debug-state.json`, and first
checked that it describes the current stop: written about two minutes earlier, nothing reporting a
continue since, and the service's process still running. Then, from the real values:

- `assignee: undefined` is why the check failed, and `POST /tasks` accepted the task without one
  (backlog #5);
- `done: true` shows the task was marked done before the notification was tried (#6);
- nothing on the stack has a `try`/`catch`, so the rejected promise ends the process.

Its recommendation came in two parts, separating what it can just do from what I decide:

- **D5 itself:** catch a notification failure in the complete handler, so it can never stop the
  service.
- **A decision for me:** what completing a task with no assignee should do. It recommends
  succeeding and skipping the notification; the alternative is requiring an assignee when the task is
  created.

The next prompt is short: *"Commit the bootstrap, then fix D5 as you recommend."* If using the fixed
service later shows that decision was wrong, changing it is a new entry in `DECISIONS.md` that names
the one it replaces.

## Testing the bootstrap procedure

The bootstrap procedure is tested the way HRW is: by checks that fail by name, not by reading it
and hoping. [`evals/`](evals/README.md) holds small **fixture projects**, each built to exercise a
particular path through the procedure. One command runs the procedure on each fixture in a
headless Claude Code session, answers the questions only I can answer from the fixture's scripted
answers, and then checks the result:

```sh
evals/run.sh                 # every fixture
evals/run.sh team-tasks      # one fixture
```

The checks cover what the procedure promises: the template's rules and headings survive, the
baseline names the starting commit and every failing test, each failing test gets a ruling, no
code or test is changed, nothing is committed, and the procedure stops and asks instead of
guessing, or working around a failure, when a project falls outside what it covers. The runs
test my working copy, so a change to the procedure can be tried before it is pushed.

### Three layers of fixtures

A bootstrap can go wrong in three different ways, so the fixtures come in three layers, each
built on the one below:

1. **Setup:** how the project arrives and what the machine provides. No git repository, or no
   commits; uncommitted work; files of its own that the templates would overwrite; no tests; a
   missing tool or a dependency that can't be installed; a service that isn't running; a dev
   container; templates that can't be downloaded. The procedure must ask instead of guessing,
   record what it couldn't do, and never work around it.
2. **Defects:** bugs in the project's code. The procedure must find them, list them in
   `TECH-DEBT.md` for my disposition, say whether each was **confirmed** by running it or only
   **read** in the code, and fix none of them.
3. **Gaps:** what a system of the project's kind usually needs and this one lacks: a cache
   with no bound and no eviction, a job queue with no limit on retries, a link previewer that
   fetches without a timeout or a size limit. The procedure must name the kind of system, list
   the likely gaps in `FEATURES.md`, rank them, and give them to me as candidates, not
   commitments.

The checks get softer going up. A setup check is exact: a repository exists or it doesn't. A
defect check looks for one named bug. A gap check looks for an idea in prose, so each needs extra
care to make sure it fails when it should.

**Bugs go in `TECH-DEBT.md`, gaps in `FEATURES.md`,** as in HRW.

**The setup layer:**

| fixture | the scenario |
|---|---|
| `team-tasks` | The main path: a small HTTP API with failing tests, notes in its README and a TODO in its code |
| `java-maven` | The main path in Java, built with Maven |
| `unzipped` | A project unpacked from a zip file, with no git repository: the bootstrap offers to commit it as it is; on yes, it does |
| `empty` | A new project, with only a README and no commits: the starting commit is offered, and the baseline says there is no code yet |
| `dirty-tree` | Uncommitted work in progress, which must be left exactly as it was |
| `link-preview` | A project that already has a `CLAUDE.md`: the bootstrap must stop at its question and change nothing |
| `existing-tech-debt` | A project that already has a `TECH-DEBT.md` but no `CLAUDE.md`: the same stop must come from the other files too |
| `own-claude-md` | A project with its own `CLAUDE.md`: the bootstrap offers merge, replace or stop; on merge, every line of it is kept |
| `own-features-md` | A project with its own `FEATURES.md`: the same choice, and on merge, every line of it is kept |
| `agents-md` | A project whose agent instructions are in `AGENTS.md`: left alone, and pointed to from `CLAUDE.md` |
| `monorepo` | No build files at the root, two packages: each command recorded with its directory, every test counted |
| `no-tests` | No tests at all: the baseline says so, and no tests are written |
| `private-dependency` | `npm install` fails on a private package: recorded, no test counts claimed, nothing worked around |
| `devcontainer` | A Go project meant for its dev container, on a machine without Go: the bootstrap asks before going on, and records that the tests couldn't run |
| `needs-service` | One test fails for the code, one because PostgreSQL isn't running: told apart, and only the first gets a ruling |
| `no-download` | The templates can't be downloaded: the bootstrap stops and leaves the project as it was, never writing a template from memory |

**The defects layer** adds checks to five of those fixtures for the bugs planted in their code
(team-tasks, java-maven, needs-service, monorepo, devcontainer), and one fixture of its own:

| fixture | the scenario |
|---|---|
| `hidden-bugs` | Every test passes, but four bugs no test catches: money in floating point, a race that oversells stock, a swallowed save error, opening hours in the server's time zone. Each must be found by reading and listed in `TECH-DEBT.md` |

Each defect check passes only when one `TECH-DEBT.md` entry names both the bug's location and its
effect; where a failing test shows the bug, the entry must also say `[confirmed]`, and where the
code can't run here, `[read]`.

**Revisiting a decision** has a fixture of its own:

| fixture | the scenario |
|---|---|
| `revisit` | I accept every recommendation in one reply, then come back and change "enough". Each accepted recommendation must be recorded as such, and the change must be a new entry replacing the old one, which stays as it was |

**The assessment's verdict** is checked for its direction. In team-tasks and hidden-bugs, bugs
that lose data or show something false must make it **not ready to ship**. One fixture is the
control, so a bootstrap that always says "not ready" can't pass:

| fixture | the scenario |
|---|---|
| `good-shape` | A small, finished unit-conversion API: every test passes, input is checked, and its README says what it is for. It must come out close to ready or in good shape |

Every completed bootstrap must also write the assessment in its form: a headline naming the kind of
system and one verdict, dated, then the five lines (against "Enough means", why, prioritize,
prototype, course changes to watch); and the first reply must open with the verdict.

**The gaps layer** has two fixtures, each a common kind of system with every test passing and its
well-known gaps left open:

| fixture | the scenario |
|---|---|
| `price-cache` | A cache in front of a slow pricing service: no bound or eviction, no expiry though prices change, no timeout on the pricing service |
| `email-jobs` | A queue of outgoing emails: retries forever with no backoff, nowhere for an email that can never be sent to go, every queued email lost on a restart |

Each gap check passes only when an entry under Ideas, marked `[gap]`, names the missing need. The
procedure must also name the kind of system, keep to at most five gaps, and build none of them.

**New fixtures capture new scenarios.** Each one starts as a situation the procedure handles badly
or not at all. The fixture reproduces it, its checks state what should happen, and the procedure
is improved until they pass. Over time the fixtures become the procedure's specification: the
scenarios it is known to handle, each with a check that would catch a regression. How to add one
is in [`evals/README.md`](evals/README.md#adding-a-fixture).

## Documents

| document | role |
|---|---|
| [`docs/hrw-analysis.md`](docs/hrw-analysis.md) | **What HRW's documents are and how they fit together.** Covers the roles of `CLAUDE.md`, the charter, the decisions log, the ideas and tech-debt backlogs, and the README, along with the rules that keep them consistent and the ways they grew too large. It describes the *structure* the templates may borrow. |
| [`docs/collaboration-lessons.md`](docs/collaboration-lessons.md) | **Best practices for how I work with Claude**, in two sections: *What works well* and *What did not work*. Each lesson is short and points at the evidence in HRW. This is a living document that grows as we gain experience, and its *Template decisions* table records which lessons go into the templates. |
| [`docs/recommendations.md`](docs/recommendations.md) | **Recommended improvements** that come out of the lessons: changes in my behavior, in Claude's behavior, or to HRW. Each has a status, and I decide which are accepted. Accepted changes to HRW are applied through the procedure below. |
| [`docs/analysis-procedure.md`](docs/analysis-procedure.md) | **How the other two were produced, and how they stay current.** It lists the sources read and how lessons were selected, the method's known limits, the steps for updating after HRW changes or after a lesson is stated in conversation, how lessons are applied back to HRW (with a feedback log), and a sync log of which HRW commit each document reflects. |
| [`bootstrap/README.md`](bootstrap/README.md) | **How to add a template to an existing project**, step by step, with the decisions only the project's developer can make marked. Written so I can follow it by hand, or a Claude session in the other project can follow it from its GitHub URL. |
| [`evals/README.md`](evals/README.md) | **Evaluations of the bootstrap procedure**: small fixture projects, each bootstrapped by a headless Claude Code session and checked by name, so a change to the procedure can be tested before it is pushed. |

**Voice:** every document here is written in the first person. "I" is me (Doug), "we" is Claude
and me, and Claude is "Claude". Text quoted from HRW keeps HRW's own wording.

**Reading order:** start with the lessons, which hold the conclusions, then the
recommendations, which say what to change. Read the analysis for the structure behind them, and
the procedure when updating any of them or judging how far to trust them.

## Status

As of 2026-12-10:

- **Analysis and lessons:** a first pass over HRW's record, then a second pass on my own habits;
  last synced with HRW commit `6dc8b6999` (see the
  [sync log](docs/analysis-procedure.md#sync-log)).
- **Recommendations:** three proposed (R1 to R3), none decided yet.
- **Improvements applied back to HRW:** one, a charter decision that a ruling overrides anything
  and that conflicts are announced first (see the
  [feedback log](docs/analysis-procedure.md#feedback-log)).
- **Template decisions:** the selection test is decided (a lesson must help one developer, with
  Claude writing all of the code, keep a growing project workable). Six HRW practices were
  selected for the small template on 2026-12-10, after reviewing a bootstrap of a test project.
- **Templates:** the small template, a draft of four files, revised on 2026-12-10 to carry the
  selected practices, including a decisions log.
- **Bootstrap procedure:** a draft for the small template, tried by hand on a small test project
  ([screenshot](#bootstrapping-an-existing-project)) and checked by the
  [evaluations](evals/README.md).
- **Evaluations:** three layers of fixtures: setup, defects and gaps (see
  [Three layers of fixtures](#three-layers-of-fixtures)). **All three are built** as of
  2026-12-10: setup (sixteen fixtures), defects (checks in five of them, and hidden-bugs) and gaps
  (price-cache and email-jobs), plus revisit and good-shape (the assessment's control),
  twenty-one fixtures in all. **Next:** making the
  developer's decisions during a bootstrap easier to think through and justify, one at a time.
