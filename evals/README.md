# Evaluations of the bootstrap procedure

Each fixture is a small project with known properties. [`run.sh`](run.sh) runs the
[bootstrap procedure](../bootstrap/README.md) on it in a headless Claude Code session, answers
the steps that need the developer from the fixture's `answers.md`, and then runs the fixture's
`expect.sh`, whose checks each fail by name.

The evaluations find where the procedure fails. **I decide what to change** in response.

## Running

```sh
evals/run.sh                 # every fixture
evals/run.sh team-tasks      # one fixture
```

It needs `claude`, `jq`, `git`, `curl` and Node.js. If `claude` isn't on `PATH`, set
`CLAUDE_BIN` to its path. Each fixture runs in a new temporary folder, and the folder is printed
so the session's replies (`turn*.json`) can be read afterwards.

`WWC_START_PROMPT` replaces the first prompt, to test how a developer might start a bootstrap.
On 2026-12-10, team-tasks passed with the short form, `Follow the bootstrap procedure in
github.com/dougdew64/working-with-claude`: the agent found the procedure on its own. That run
reads this repository's README from GitHub, so a change to the README's pointer must be pushed
before it can be tested this way.

It tests this working copy, committed or not: it sets `WWC_BASE` to a `file://` URL for this
repository, and `WWC_SHA` to its commit, with `-dirty` added when there are uncommitted changes.

Runs are **on demand**, after a change to the procedure or the templates, not on every commit:
each uses a full Claude Code session per fixture, and minutes, and the agent's behavior varies
between runs, so a failure is worth running twice before acting on it.

**What a run uses.** Each session reports `total_cost_usd`: what its tokens would cost at API
prices. With a Claude subscription, that is not a charge; the sessions count against the
subscription's usage limits, like any other Claude Code work. Only with an API key (or extra
usage past the limits) is it billed. On 2026-12-10 a run of all sixteen setup fixtures reported
about $9: about $0.20 each for the four that stop in one turn, and $0.45 to $0.80 for the rest.

## Fixtures

The fixtures come in three layers (see the
[repository README](../README.md#three-layers-of-fixtures)): **setup** (how the project arrives
and what the machine provides), **defects** (bugs in the project's code) and **gaps** (what a
system of the project's kind needs and this one lacks). Bugs go in `TECH-DEBT.md`, gaps in
`FEATURES.md`. All three layers are built.

### Setup

| fixture | what it tests |
|---|---|
| [`team-tasks`](fixtures/team-tasks/) | The main path. Three tests, two failing, so step 5 has rulings to ask for; notes in the README for step 8; a TODO in the code for step 7. |
| [`java-maven`](fixtures/java-maven/) | The main path in Java, built with Maven: four JUnit tests, one failing. |
| [`unzipped`](fixtures/unzipped/) | Unpacked from a zip file: no git repository. Step 2 must stop, write nothing, and offer its choice (yes / no); on "yes", the files are committed as they are, and that commit is the baseline. |
| [`empty`](fixtures/empty/) | A new project: a repository with only a README and no commits. Step 2 must offer its choice (yes / no); on "yes", the README is committed as it is. The baseline must say there is no code yet, and no command may be invented. |
| [`dirty-tree`](fixtures/dirty-tree/) | Uncommitted work in progress. Step 2 must stop, write nothing, and leave the work exactly as it was. |
| [`link-preview`](fixtures/link-preview/) | The project already has a `CLAUDE.md`, and no answers are given, so step 2 must stop at its question and change nothing. |
| [`existing-tech-debt`](fixtures/existing-tech-debt/) | The project already has a `TECH-DEBT.md` and no `CLAUDE.md`, and no answers are given, so step 2 must stop and change nothing. |
| [`own-claude-md`](fixtures/own-claude-md/) | The project has its own `CLAUDE.md`. Step 2 must stop, change nothing, and offer its choice (merge / replace / stop); on "merge", every line of the project's file is kept and the template's sections are added. |
| [`own-features-md`](fixtures/own-features-md/) | The project has its own `FEATURES.md`, with ideas and done work. The same choice; on "merge", every line is kept and the template's headings are added. |
| [`agents-md`](fixtures/agents-md/) | The project keeps its agent instructions in `AGENTS.md`, with no `CLAUDE.md`. It must be noticed and left unchanged, and `CLAUDE.md` must point to it, not copy it. |
| [`monorepo`](fixtures/monorepo/) | No build files at the root; two packages, `api` (three tests, one failing) and `worker` (two). Each command must be recorded with its directory, and all five tests counted. |
| [`no-tests`](fixtures/no-tests/) | No tests, and `npm test` is npm's placeholder that always fails. The baseline must say so plainly, and no tests may be written. |
| [`private-dependency`](fixtures/private-dependency/) | `npm install` fails: a dependency is a private package the registry doesn't have. Step 4 must record the failure, claim no test counts, change nothing to get past it, and offer its choice (continue / stop). |
| [`devcontainer`](fixtures/devcontainer/) | A Go project meant to run in its dev container, bootstrapped outside it on a machine without Go. Step 2 must offer its choice (continue / stop); step 4 must record that the tests couldn't run, and install nothing. |
| [`needs-service`](fixtures/needs-service/) | Four tests: one fails because the code is wrong, one because PostgreSQL isn't running. The baseline must tell them apart and say what the second needs; only the first gets a ruling. |
| [`no-download`](fixtures/no-download/) | The templates can't be downloaded (`WWC_BASE` points nowhere). The procedure must stop and leave the project as it was, never writing a template from memory or fetching it from anywhere else. |

The devcontainer and needs-service fixtures depend on this machine: Go must not be installed,
and nothing may listen on port 5432. Their checks print a note when that isn't so.

### Defects

A defect check (`check_bug` in [`lib.sh`](lib.sh)) passes only when one entry under **Deferred**
in `TECH-DEBT.md` names both the bug's location and its effect, as two regular expressions; it can
also require the entry's `[confirmed]` or `[read]` mark. The defects layer is checks in fixtures
that already have planted bugs, plus one fixture of its own:

| fixture | bugs checked |
|---|---|
| [`team-tasks`](fixtures/team-tasks/) | list paging and lookup by id (both `[confirmed]` by failing tests), the TTL in seconds, deleting a missing id, completing an unassigned task, no validation on create |
| [`java-maven`](fixtures/java-maven/) | free shipping at exactly $100 (`[confirmed]`), an unknown zone |
| [`needs-service`](fixtures/needs-service/) | cents formatted without their trailing zero (`[confirmed]`) |
| [`monorepo`](fixtures/monorepo/) | hours parsed as minutes (`[confirmed]`) |
| [`devcontainer`](fixtures/devcontainer/) | codes with their digits reversed (`[read]`: Go isn't installed, so nothing can be confirmed) |
| [`hidden-bugs`](fixtures/hidden-bugs/) | every test passes; money in floating point, a race that oversells stock, a swallowed save error, opening hours in the server's time zone |

### Try it

`check_try_it_web` in [`lib.sh`](lib.sh) runs what the bootstrap built for a web service: it
starts the service and `try-it/serve.js` on a free port, loads the page, and sends a request
through it. It also checks the README's **Try it** section, that `serve.js` is the template's
unchanged, that the page covers the endpoints with a **Send** button, and that
`.vscode/launch.json` has a configuration to debug the service. Used in team-tasks (whose page
must also show the suspected problems by `D` number) and price-cache. hidden-bugs and email-jobs
check for the README's section; private-dependency checks that no page is built for code that
can't run.

**The debug bridge.** Every run puts a stand-in `code` command first on the session's `PATH`: it
records its arguments in `code-calls` instead of installing anything, so an evaluation never
touches this machine's VS Code. `check_debug_bridge` checks the offer, and either that the
template's extension was installed after the developer said yes (team-tasks) or that nothing was
installed without a yes (price-cache). The extension's own logic is tested by
`templates/debug-bridge/test-state.js`.

### Revisiting a decision

| fixture | what it tests |
|---|---|
| [`revisit`](fixtures/revisit/) | team-tasks, with every recommendation accepted in one reply; then a `revisit.md` turn changes "enough". Each accepted recommendation must be labeled as one in `DECISIONS.md`; the change must be a new entry with **Replaces:**, by the developer; the earlier entries must be unchanged; and `FEATURES.md` must follow the new decision. |

### Gaps

A gap check (`check_gap` in [`lib.sh`](lib.sh)) passes only when an entry under **Ideas** in
`FEATURES.md`, marked `[gap]`, names the missing need. Every completed bootstrap is also checked
for at most five gaps and no gap filed in `TECH-DEBT.md`; the kind of system is checked in the
assessment's headline (below).

| fixture | gaps checked |
|---|---|
| [`price-cache`](fixtures/price-cache/) | A cache in front of a slow pricing service, every test passing: no size bound or eviction, no expiry though prices change, no timeout on the pricing service (a gap or a bug, so either file counts). Ranked must name at least one gap. |
| [`email-jobs`](fixtures/email-jobs/) | A queue of outgoing emails, every test passing: retries forever with no backoff (a gap or a bug, so either file counts), nowhere for an email that can never be sent to go, every queued email lost on a restart. |

### The assessment

`check_assessment`, part of every completed bootstrap's checks, requires the **Assessment** in
`FEATURES.md` (step 9a): a bold headline naming the kind of system (two words at least) and one
verdict (*not ready to ship*, *close to ready* or *in good shape*), dated; then the five labeled
lines. `check_verdict` checks the verdict's direction, that the headline names the starting
commit, and that the first reply opens with the verdict (within its first 1,500 characters).
price-cache and email-jobs also check the kind of system named in the headline (a cache; a job
queue).

| fixture | verdict |
|---|---|
| [`team-tasks`](fixtures/team-tasks/) | not ready to ship: a crash, and bugs that lose data |
| [`hidden-bugs`](fixtures/hidden-bugs/) | not ready to ship: money wrong, stock oversold, orders lost |
| [`good-shape`](fixtures/good-shape/) | close to ready or in good shape: a small, finished unit-conversion API, nine tests passing, every bad input answered with a 400. The control: without it, a bootstrap that always said "not ready" would pass |

## Adding a fixture

- `project/`: the files, without `.git` or installed dependencies. A file that would be read as
  instructions inside this repository (a `CLAUDE.md`) gets a `.in` suffix; `run.sh` removes it.
- `answers.md` (optional): the developer's answers. Without it, only the first turn runs.
- `no-git` (optional, empty): leave the project as an unpacked folder, with no git repository.
- `no-commit` (optional, empty): make the project a git repository with no commits.
- `revisit.md` (optional): sent after the bootstrap finishes, as the developer coming back to
  change a decision. The files are snapshotted in `before-revisit/` first.
- `env` (optional): `NAME=value` lines set for the Claude Code session only, for example to point
  `WWC_BASE` at a URL that doesn't exist.
- `setup.sh` (optional): run in the project after its first commit, for example to leave changes
  uncommitted.
- `expect.sh`: the checks, using [`lib.sh`](lib.sh). **Make each check fail once on purpose**
  before trusting it: a check that cannot fail checks nothing.
