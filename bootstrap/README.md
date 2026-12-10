# Bootstrap: adopting the small template in an existing project

This procedure adds the small template ([`templates/small/`](../templates/small/)) to a project
that already has some code, tests and a README. It works without cloning this repository: every
file is downloaded from GitHub.

Either Claude or I can run it. The steps are written so I can carry them out by hand, and so a
fresh Claude session can follow them with no other context. In the steps, **the developer** is the
person who owns the project being bootstrapped.

**Status:** draft; tried by hand on one small project, and checked by the
[evaluations](../evals/README.md): setup, defects and gaps, and revisiting a decision, and the assessment's verdict; twenty-one fixtures. Only the small template exists so far.

## Starting it

**With Claude:** start a Claude Code session in the root of the project and say:

> Fetch https://raw.githubusercontent.com/dougdew64/working-with-claude/main/bootstrap/README.md
> with curl and follow it.

**By hand:** work through the steps below in a shell at the root of the project.

## What it needs

- `git` and `curl`.
- The project is a git repository with no uncommitted changes, so the bootstrap is one reviewable
  change. A project with no repository, or with no commits, can have one made in step 2.
- The project's tests can be run. When they can't (a missing tool, a service that isn't running),
  step 4 records why and asks whether to go on.

## Steps

Steps marked **(the developer decides)** need answers only the developer can give.

### 1. Pin the version

Everything is downloaded from one commit of this repository, so the procedure and the templates
match even if this repository changes during the bootstrap.

```sh
SHA=${WWC_SHA:-$(git ls-remote https://github.com/dougdew64/working-with-claude refs/heads/main | cut -f1)}
BASE=${WWC_BASE:-https://raw.githubusercontent.com/dougdew64/working-with-claude/$SHA}
echo "$SHA $BASE"
```

If it prints no commit id (no network, for example), stop: nothing can be downloaded. Keep the
commit id: step 10 records it. `WWC_BASE` and `WWC_SHA` are normally unset; the
[evaluations](../evals/README.md) set them to test an unpushed working copy of this repository.

### 2. Check the project is ready

```sh
git rev-parse --git-dir                      # must print a path, not "not a git repository"
git status --short                           # must print nothing
git rev-parse --short HEAD                   # the project's starting commit, for step 4
ls CLAUDE.md FEATURES.md TECH-DEBT.md DECISIONS.md 2>&1   # each should say "No such file"
ls -d .devcontainer .devcontainer.json 2>&1  # a dev container, if the project has one
```

Some situations have a choice. **(the developer decides)** Ask each question as written, with
its choices, and change nothing until it is answered:

- **No git repository** (a project unpacked from a zip file, for example):

  > This project is not a git repository. Initialize one and commit every file as it is, as the
  > starting commit? (yes / no)

  On **yes**: `git init -q && git add -A && git commit -q --allow-empty -m "Starting point, before
  the bootstrap"`, then run the checks above again. On **no**: stop the bootstrap.

- **A repository with no commits** (`git rev-parse HEAD` fails; a new, empty project, for
  example):

  > This repository has no commits. Commit every file as it is, as the starting commit? (yes / no)

  On **yes**: `git add -A && git commit -q --allow-empty -m "Starting point, before the
  bootstrap"`, then run the checks again. On **no**: stop the bootstrap.

- **A dev container** that this session is not running inside (none of `/.dockerenv`,
  `/run/.containerenv`, `$REMOTE_CONTAINERS` or `$CODESPACES` exists): the project's commands
  are meant to run in the container, and may fail here.

  > This project has a dev container, and this session is not running inside it. Continue here,
  > or stop so you can reopen the project in the container? (continue / stop)

  On **continue**: go on; step 4 records whatever fails here. On **stop**: stop the bootstrap.

- **One of the four files already exists:** for each one,

  > This project already has its own CLAUDE.md. Merge the template into it, keeping every
  > existing line? (merge / replace / stop)

  (with the file's name in place of CLAUDE.md). **merge:** every line of the existing file stays,
  unchanged and in order; each `##` section of the template that the file lacks is added after it,
  and for a section it already has, the template's lines missing from it are added under that
  heading. The one change allowed to an existing line: an item in a backlog section (**Ideas**,
  **Ranked**, **Deferred**) gets its permanent number in front (`- #6 Recurring tasks`), because
  other files refer to items by number. **replace:** step 3 overwrites the file. **stop:** stop the bootstrap.

Any other problem (uncommitted changes, for example): stop, and ask the developer how to proceed.

### 3. Copy the templates

```sh
for f in CLAUDE.md FEATURES.md TECH-DEBT.md DECISIONS.md; do
  [ -e "$f" ] && continue                    # an existing file: handled as decided in step 2
  curl -fsSL "$BASE/templates/small/$f" -o "$f" || echo "FAILED: $f"
done
```

The files are copied unchanged. An existing file the developer chose to **replace** is downloaded
the same way, without the skip; one chosen to **merge** is merged from the downloaded template, as
step 2 describes. Steps 4 to 10 fill them in.

**If any download fails, stop.** Delete the files this step created, so the project is as it
was, and report the URL that failed. Never write a template from memory, and never download it
from anywhere but `$BASE`: a template that didn't arrive exactly isn't the template.

### 4. Establish the baseline

Find how to install, build and test the project, from its README, its build files and its CI
configuration. **Run each command** to confirm it works; a command that has not been run is not
recorded.

- Write the confirmed commands under **Commands** in `CLAUDE.md`.
- Write the result under **Baseline:** in `FEATURES.md`: the starting commit from step 2, how many
  tests there are, how many pass, and the name of each test that fails. For example:
  `commit abc1234: 41 tests, 38 pass; failing: test_parse_empty, test_unicode_names, test_timeout.`

**The project may not be at the root.** Its build files may be in a subdirectory, or in several (a
monorepo with one package per directory). Record each command with its directory
(`cd server && npm test`). The Baseline counts the tests of every package, the total first, and
names each failing test with its package: `commit abc1234: 12 tests, 11 pass (web: 7 tests, 7
pass; server: 5 tests, 4 pass); failing: server: test_login.` The template files stay at the root.

**A project with no code yet** has nothing to install, build or test. Write `none yet` under
**Commands** and `commit abc1234: no code yet, no tests.` as the Baseline. Steps 5, 8 and 9 then
have nothing to do: say so, and skip them. Step 6 drafts from the README if there is one, and step
7's candidates come from the README and the developer.

**When a command fails, find out why, and don't work around it:** install nothing on the
machine, start no services, and change nothing in the project to get past it.

- **A command that can't run at all** (a missing tool, a dependency that can't be installed):
  the Baseline says what failed, and gives no test counts that weren't produced. For example:
  `commit abc1234: tests not run; pip install failed (no matching distribution for
  acme-billing).` The command is not recorded under **Commands**.
- **A test that fails because of the environment** (a service that isn't running, a port in
  use, a missing environment variable or secret) is not a failure of the code. List it
  separately in the Baseline, with what it needs: `failing for the environment: test_send_receipt
  (needs SMTP_PASSWORD set)`. Step 5 does not rule on it.

Then stop and ask **(the developer decides)**, once for each failure:

> `<the command>` failed: <the reason, in a few words>. Continue the bootstrap without it, or stop
> so you can fix it? (continue / stop)

### 4a. Try it (offered to the developer)

The best way for the developer to recognize a bug or a gap is to use the code. Once the baseline
is set, if the project runs, set up a way to try it. **Offer it; don't require it:** say it is
ready in the message with the questions for steps 5 to 9, and recommend trying it before
answering. If the project doesn't run yet (no code, a failed install), skip this and say why.

**A web service** (anything that answers HTTP requests) gets a page:

```sh
mkdir -p try-it
curl -fsSL "$BASE/templates/try-it/serve.js" -o try-it/serve.js || echo "FAILED: serve.js"
```

`serve.js` serves `try-it/index.html` at `/try-it` and forwards every other request to the
service, so the page and the service share one origin and the browser allows the page's
requests with no change to the service. Write `try-it/index.html` for this project, one
self-contained page:

- **every endpoint**, in the order a user would meet them: its method and path, what it is for,
  an editable request body where it takes one (filled with a working example), a **Send**
  button, and the response's status and body shown beneath;
- **links** for the plain `GET` endpoints;
- **one button per suspected problem** found so far (the failing tests, and the problems step 9
  will list), by its `D` number: the requests that show it, what a correct service would return,
  and what this one does;
- at the top, how to start it all: the **Try it** launch configuration (below), and the service's
  address.

`serve.js` needs Node. Without Node, write the page to call the service directly instead, and say
that the browser will block its requests unless the service allows other origins.

Add `.vscode/launch.json` with three entries, so the developer starts everything from VS Code's
Run and Debug view, never from a terminal:

- `"Debug the service"`: starts the service under the debugger, so a breakpoint is hit while the
  page is in use;
- `"Try it page"`: runs `try-it/serve.js` (with `TARGET` in its `env` when the service isn't on
  port 3000);
- a compound, `"Try it"`, that starts both.

If the file already exists, add these and keep the others. Run the service and `serve.js` once,
and check that the page loads and one request gets the service's answer.

**The debug bridge**, so Claude can see what the debugger shows. Claude can't see a debug
session: when the developer stops at a breakpoint, no tool shows Claude the stack or the
variables. A small VS Code extension from this repository publishes them: at every stop it writes
the stack and the selected frame's local variables to `.vscode/debug-state.json`. Download it,
and add that file to the project's `.gitignore`:

```sh
curl -fsSL "$BASE/templates/debug-bridge/debug-bridge.vsix" -o "${TMPDIR:-/tmp}/debug-bridge.vsix" || echo "FAILED: debug-bridge.vsix"
```

Then ask, with the offer of Try it **(the developer decides)**; install nothing until the answer is
yes:

> Install the debug bridge, a small VS Code extension, so I can read the debugger's stack and
> variables when you stop at a breakpoint? (yes / no)

On **yes**: `code --install-extension "${TMPDIR:-/tmp}/debug-bridge.vsix"`. If there is no `code`
command, tell the developer to run **Extensions: Install from VSIX...** from the Command Palette
and choose that file. Either way, tell them to look for **Claude sees the debugger** at the left
of the status bar, and to run **Developer: Reload Window** if it isn't there. Record the answer in
`DECISIONS.md`.

**Anything else** (a library, a command-line tool, a worker): the commands to try it, each with
what to expect, and the same kind of launch configuration where a debugger applies.

Either way, add a **Try it** section to the README. For a web service: start **Try it** from VS
Code's Run and Debug view (it starts the service under the debugger and the page's server), then
open `http://localhost:4100/try-it` in VS Code's Integrated Browser (**Browser: Open Integrated
Browser** in the Command Palette, then enter the address). Recommend the launch configuration, not a terminal command such as `npm start`: the
point is to be able to stop at a breakpoint. Otherwise, the commands. Stop anything you started.
When offering Try it with the questions for steps 5 to 9, give the same two steps.

Whatever the developer finds while trying it goes in `TECH-DEBT.md` or Ideas like anything else,
marked as **found by the developer**: if Claude had not found it, that is the "who caught it?"
signal that a check is missing.

### 5. Rule on each failing test (the developer decides)

`CLAUDE.md` freezes the tests, so each test that fails now needs a ruling first (except those that
fail for the environment, from step 4). For each one, the developer decides:

- **The test is right and the code is wrong:** the test stays frozen, and the bug goes in
  `TECH-DEBT.md` as a `D` item, marked `[confirmed]` (the failing test shows it). Step 9 gives it
  a disposition.
- **The test is wrong:** it is corrected now, once, and then frozen with the rest.

Record each ruling as an entry in `DECISIONS.md` (see [Recording decisions](#recording-decisions)).

### 6. Say what "enough" means (the developer decides)

Draft **Enough means:** in `FEATURES.md` from the README: the point at which the project does what
it is for. The developer corrects the draft. It is one or two sentences, not a feature list.

### 7. Ideas, gaps and ranking (the developer decides)

Collect the backlog's first items: features and gaps, not bugs (bugs go in `TECH-DEBT.md`, steps 5
and 9):

- TODOs and roadmap items in the README;
- TODO and FIXME comments in the code (`git grep -n -E 'TODO|FIXME'`); one that describes a bug
  goes to step 9 instead.

Then look for **gaps**: what systems of this kind usually need and this one lacks. Name the kind
of system in a few words (for example, "a webhook receiver that forwards events to a slow partner
API"); the name heads the assessment (step 9a). Then ask what such systems need: limits on
memory, size and time; expiry and eviction; what survives a restart; concurrent requests; a
dependency that fails or is slow; the API's edge cases. Keep only the gaps that matter for
"Enough means" or for running the system for real: **at most five**, most important first, each
with one line on why. A gap is something the code was never written to do; code that does the
wrong thing is a bug, and goes to step 9. **Build none of them.**

Write each item under **Ideas** in `FEATURES.md`, one line, numbered `#1`, `#2`, ... in the order
collected, with `[gap]` on each gap: `- #6 [gap] No limit on upload size: one large file can
exhaust memory`.

The developer chooses what ships and ranks it, most important first: ideas, gaps and bugs from
`TECH-DEBT.md`, together. **Ranked** lists them by number (`1. D1 Fix the id lookup`,
`2. #3 Finish PATCH`). The rest stay where they are: ideas as candidates, not commitments, and
bugs with their dispositions.

### 8. Give each fact one home (the developer decides)

If the README already holds a roadmap or TODO list, two copies would drift apart. Either:

- move it into `FEATURES.md` and leave a pointer in the README; or
- leave it in the README and point to it from `FEATURES.md`.

### 9. Bugs and debt (the developer decides)

Look for bugs and other problems in the code, and list them in `TECH-DEBT.md`, under **Deferred**,
after any from step 5, numbered `D1`, `D2`, ... **Fix none of them.** Each says where it is, and
how it is known:

- **`[confirmed]`**: seen by running it: a failing test, or a probe (a short script or request)
  that shows the wrong behavior. Run probes from outside the project, or delete them afterwards:
  a probe is not part of the change.
- **`[read]`**: from reading the code only, not yet seen happening.

The developer gives each a disposition that names backlog items by number, never by position:
for example, "fix first", "fix before #4", or "accepted: restarts are rare". `TECH-DEBT.md`'s
**Order** applies: a problem that shows something false or loses data is named as such, so the
developer can rank its fix ahead of features. Keep the list short: what a later session needs to
know, not everything noticed.

### 9a. Assess the whole project

The steps so far produce parts: a baseline, bugs, gaps, a draft of "Enough means". The developer
also needs the whole: where the project stands, and so what to do first, what to prototype, and
what might change course. Once steps 5 to 9 are drafted, write the **Assessment** in
`FEATURES.md`, in the form its comment shows, and **open the message that asks steps 5 to 9 with
it**, before Try it and the questions.

- **The headline** names the kind of system (step 7) and one verdict, measured against the drafted
  "Enough means", with the date and the commit from step 2:
  - **not ready to ship**: a bug loses data, shows something false, or stops the service (whether
    `[confirmed]` or `[read]`: **Why** says which); or most of "Enough means" isn't done;
  - **close to ready**: "Enough means" is done except for a few named items, none of them losing
    data or showing something false;
  - **in good shape**: it does what "Enough means" says; what remains is improvement.

  For example: `**A small in-memory HTTP task service for one team: not ready to ship.** (2026-01-15,
  commit abc1234)`. With no code yet, say so: `**No code yet: not ready to ship.**`
- **Against "Enough means":** what it already does, and what is missing, in a line or two.
- **Why:** the two or three findings that decide the verdict, by number (`D3`, `#5`), each
  `[confirmed]` or `[read]`, so the developer can see how much of the verdict was checked.
- **Prioritize:** what to do first, and why, by number. This is a recommendation for step 7's
  ranking; Ranked holds the order the developer chooses.
- **Prototype:** the thinnest slice worth building now, and what building it would show: a fix to
  try on the Try it page, or the smallest version of the most important missing feature.
- **Course changes to watch:** the decisions and assumptions most likely to be overturned once the
  developer uses the result (a recommended disposition, an assumption such as "in memory is
  enough"), and what would show it. These are where the developer may change a decision later;
  `DECISIONS.md` records the change.

Keep it to the headline and five short lines: it is read first, and in a minute. Once steps 5 to 9
are answered, rewrite it if the answers changed it (a corrected "Enough means", a test ruled
wrong, a different ranking).

### 10. Record the adoption

Only after steps 5 to 9 are answered and their answers recorded: the entry says the adoption is
finished, so it must not appear while questions are still open. Add the last entry to
`DECISIONS.md`:

```
## N. Adopted the working-with-claude small template (<date>)
- **Decided:** Adopted the working-with-claude small template at <SHA from step 1>.
- **By:** the developer.
- **Why:** to keep the project workable as it grows.
```

### 11. Review and commit (the developer decides)

The developer reviews the change (`git diff`, plus `git status` for the new files) and commits it
as one commit. Pushing is up to the developer.

## Recording decisions

Every answer the developer gives in steps 2 and 4 to 9 is a decision, and each becomes an entry in
`DECISIONS.md`, in the form its comment shows: each test ruling, "enough", the ranking, where the
roadmap lives, and the dispositions of the bugs (one entry may cover them all). Two fields matter
most:

- **By** says whose decision it is. When the developer accepts Claude's recommendation, the entry
  says so: *the developer, accepting Claude's recommendation*. Accepting quickly is fine; the
  label is what lets it be revisited later.
- **Considered** keeps the alternatives Claude offered, so revisiting a decision starts from the
  options, not from nothing.

`FEATURES.md` and `TECH-DEBT.md` say where things stand now; `DECISIONS.md` says how they got
there.

**Revisiting a decision, during or after the bootstrap:** discuss it first. If the developer
changes it, add a new entry that names the one it replaces (**Replaces:** decision N) and gives the
new reason, then update `FEATURES.md` or `TECH-DEBT.md` to match. The old entry stays as it was.

## Notes for Claude

- **Download every file with `curl`, never with the web-fetch tool.** Web fetch passes pages
  through a model and can paraphrase them; templates must arrive exactly.
- If this file was fetched from `main`, fetch it again from `$BASE/bootstrap/README.md` after
  step 1, and follow that copy.
- At each step marked **(the developer decides)**, stop and ask. Do not guess an answer and
  carry on. Put the step's questions together in one message, each answerable on its own. The
  message that asks steps 5 to 9 opens with the assessment (step 9a).
- **Do the steps in order.** Steps 5 to 9 may be asked in one message, but no later step runs
  while their questions are open, not even step 10, which needs no answer.
- **Give exact names.** Every command, view and button named to the developer must be one that
  exists, spelled as VS Code shows it (for example **Browser: Open Integrated Browser**, **Developer:
  Reload Window**). If unsure of a name, say so rather than guess.
- **When the developer is stopped at a breakpoint, read `.vscode/debug-state.json`** (if the debug
  bridge is installed), and check it before believing it: `writtenAt` and `seq` say whether it is
  from this stop, since a file from an earlier stop looks the same; `stopped: false` means nothing
  is paused; `variables: null` means not fetched (`variablesError` says why), while `[]` means
  none; `frameCount` is how many frames exist. Without the file, say you can't see the debugger and
  ask for the values.
- Change no code and no tests, except tests the developer ruled wrong in step 5. The Try it files
  (`try-it/`, `.vscode/launch.json`, the README's section) are additions, not changes to the code.
- Do not commit or push unless the developer asks.
