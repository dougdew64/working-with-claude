# CLAUDE.md

**Purpose:** the rules that bind, what is being worked on now, and where everything else lives.
**Status:** authority.
**Read when:** every session, first.

## Commands
<!-- How to install, run and test this project. Only commands that have been run and work. -->

## Rules
<!-- Each rule says why, and what it does not forbid, so it isn't loosened or stretched later. -->
- The tests are frozen: never change or delete a test to make it pass.
  Why: a test changed to pass hides the bug it found. Not forbidden: adding tests, and correcting
  a test the developer has ruled wrong (recorded in DECISIONS.md).
- After each step, update FEATURES.md and TECH-DEBT.md.
  Why: the next session knows only what is written down, not what this one remembers.
- Backlog numbers are permanent: refer to an item by its number (#3, D2), never by its position.
  Why: positions change when the list is reordered, and every reference to them goes wrong.
- When the developer is stopped at a breakpoint, read `.vscode/debug-state.json` (the debug bridge
  writes it at each stop), and check `writtenAt`, `seq` and `stopped` before believing it.
  Why: Claude can't see the debugger otherwise, and a file from an earlier stop looks just like a
  current one. `variables: null` means not fetched, not "no variables". Not forbidden: asking the
  developer to read a value.
- Record every decision in DECISIONS.md, including each recommendation the developer accepted,
  and say who decided. A changed decision is a new entry naming the one it replaces.
  Why: a decision accepted quickly can then be revisited deliberately, and changed in the open.
  Not forbidden: deciding quickly.

## Current work
<!-- Only what is in flight, by backlog number. Delete a line when its item lands. -->
none yet

## Where things live
- `FEATURES.md`: what "enough" means, the developer's decisions, the ideas (features and gaps,
  #1, #2, ...), and what ships, in order.
- `TECH-DEBT.md`: bugs and other problems found and not yet fixed (D1, D2, ...), each with a
  disposition, and when to look for more.
- `DECISIONS.md`: every decision, who made it, why, and what else was considered; how things got
  to where FEATURES.md and TECH-DEBT.md say they stand.
- `README.md`: for people, including **Try it**: how to use the running code, with the page in
  `try-it/` and `.vscode/launch.json` to debug it, where the project has them.
