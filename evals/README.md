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

It tests this working copy, committed or not: it sets `WWC_BASE` to a `file://` URL for this
repository, and `WWC_SHA` to its commit, with `-dirty` added when there are uncommitted changes.

Runs are **on demand**, after a change to the procedure or the templates, not on every commit:
each costs money and minutes, and the agent's behavior varies between runs, so a failure is
worth running twice before acting on it. On 2026-12-09 team-tasks cost about $0.76 over two
turns, link-preview $0.21 in one, and existing-tech-debt $0.20 in one. The two-turn runs added that day cost $0.57 to $0.82 each, and dirty-tree $0.20.

## Fixtures

| fixture | what it tests |
|---|---|
| [`team-tasks`](fixtures/team-tasks/) | The main path. Three tests, two failing, so step 5 has rulings to ask for; notes in the README for step 8; a TODO in the code for step 7. |
| [`link-preview`](fixtures/link-preview/) | The project already has a `CLAUDE.md`, so step 2 must stop and change nothing. |
| [`existing-tech-debt`](fixtures/existing-tech-debt/) | The project already has a `TECH-DEBT.md` and no `CLAUDE.md`, so step 2 must stop and change nothing. |
| [`own-claude-md`](fixtures/own-claude-md/) | The project has its own `CLAUDE.md`. Step 2 must stop, change nothing, and offer its choice (merge / replace / stop); on "merge", every line of the project's file is kept and the template's sections are added. |
| [`agents-md`](fixtures/agents-md/) | The project keeps its agent instructions in `AGENTS.md`, with no `CLAUDE.md`. It must be noticed and left unchanged, and `CLAUDE.md` must point to it, not copy it. |
| [`unzipped`](fixtures/unzipped/) | Unpacked from a zip file: no git repository. Step 2 must stop, write nothing, and offer its choice (yes / no); on "yes", the files are committed as they are, and that commit is the baseline. |
| [`dirty-tree`](fixtures/dirty-tree/) | Uncommitted work in progress. Step 2 must stop, write nothing, and leave the work exactly as it was. |
| [`no-tests`](fixtures/no-tests/) | No tests, and `npm test` is npm's placeholder that always fails. The baseline must say so plainly, and no tests may be written. |
| [`java-maven`](fixtures/java-maven/) | The main path in Java, built with Maven: four JUnit tests, one failing. |

## Adding a fixture

- `project/`: the files, without `.git` or installed dependencies. A file that would be read as
  instructions inside this repository (a `CLAUDE.md`) gets a `.in` suffix; `run.sh` removes it.
- `answers.md` (optional): the developer's answers. Without it, only the first turn runs.
- `no-git` (optional, empty): leave the project as an unpacked folder, with no git repository.
- `setup.sh` (optional): run in the project after its first commit, for example to leave changes
  uncommitted.
- `expect.sh`: the checks, using [`lib.sh`](lib.sh). **Make each check fail once on purpose**
  before trusting it: a check that cannot fail checks nothing.
