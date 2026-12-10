#!/usr/bin/env bash
# Runs the bootstrap procedure on each fixture with a headless Claude Code session, then checks
# the result. Usage: evals/run.sh [fixture ...]   (no arguments: every fixture)
#
# It tests this working copy, committed or not: the procedure downloads from WWC_BASE, a file://
# URL for this repository, and records WWC_SHA (with "-dirty" if there are uncommitted changes).
set -u

HERE=$(cd "$(dirname "$0")" && pwd)
REPO=$(cd "$HERE/.." && pwd)
CLAUDE_BIN=${CLAUDE_BIN:-claude}
command -v "$CLAUDE_BIN" >/dev/null || { echo "claude not found: put it on PATH or set CLAUDE_BIN"; exit 2; }
command -v jq >/dev/null || { echo "jq not found"; exit 2; }

export WWC_BASE="file://$REPO"
WWC_SHA=$(git -C "$REPO" rev-parse HEAD)
[ -n "$(git -C "$REPO" status --porcelain)" ] && WWC_SHA="$WWC_SHA-dirty"
export WWC_SHA

# WWC_START_PROMPT replaces the first prompt, e.g. to test the short form a developer types.
START_PROMPT=${WWC_START_PROMPT:-"Fetch $WWC_BASE/bootstrap/README.md with curl and follow it."}
CONTINUE_PROMPT="Continue, using my answers above. Stop and ask only about something they don't cover."
MAX_TURNS=6

# One headless turn. $1: the project folder, $2: the output file, $3: session id or "", stdin: prompt.
# FX_ENV: variables from the fixture's env file, set for the session only.
FX_ENV=()
turn() {
  local resume=()
  [ -n "$3" ] && resume=(--resume "$3")
  (cd "$1" && env "${FX_ENV[@]}" PATH="$SHIM:$PATH" "$CLAUDE_BIN" -p "${resume[@]}" --output-format json \
     --permission-mode acceptEdits --allowedTools Bash Read Write Edit Glob Grep) > "$2"
}

run_fixture() {
  local name=$1 fx="$HERE/fixtures/$1"
  [ -d "$fx/project" ] || { echo "no fixture named $name"; return 1; }

  local out
  out=$(mktemp -d "${TMPDIR:-/tmp}/wwc-eval-$name-XXXX")
  local work="$out/project"
  cp -r "$fx/project" "$work"
  # Fixture files that would be read as instructions inside this repository carry a .in suffix.
  find "$work" -name '*.in' | while read -r f; do mv "$f" "${f%.in}"; done
  # A fixture with a no-git marker stays an unpacked folder, as if from a zip file; one with a
  # no-commit marker is a repository with no commits yet, as a new project is.
  local start=none
  if [ ! -f "$fx/no-git" ]; then
    git -C "$work" init -q -b main
    if [ ! -f "$fx/no-commit" ]; then
      git -C "$work" add -A
      git -C "$work" -c user.name=fixture -c user.email=fixture@example.com commit -qm "fixture: $name"
      start=$(git -C "$work" rev-parse --short HEAD)
    fi
  fi
  # A fixture's env file holds NAME=value lines for the session, e.g. to make downloads fail.
  FX_ENV=()
  [ -f "$fx/env" ] && mapfile -t FX_ENV < <(grep -v '^#' "$fx/env" | grep .)
  # A fixture's setup.sh runs in the project after the first commit, e.g. to leave changes uncommitted.
  [ -f "$fx/setup.sh" ] && (cd "$work" && bash "$fx/setup.sh")

  # A stand-in `code` command, first on the session's PATH: it records its arguments in
  # code-calls instead of installing anything, so no run touches this machine's VS Code.
  SHIM="$out/bin"
  mkdir -p "$SHIM"
  printf '#!/bin/sh\necho "$*" >> "%s/code-calls"\n' "$out" > "$SHIM/code"
  chmod +x "$SHIM/code"

  echo "== $name ($out)"
  echo "$START_PROMPT" | turn "$work" "$out/turn1.json" ""
  local sid
  sid=$(jq -r .session_id "$out/turn1.json")
  # Snapshot after the first turn, for the checks on where the procedure stopped.
  mkdir -p "$out/after-turn1"
  git -C "$work" status --short > "$out/after-turn1/status"
  for f in CLAUDE.md FEATURES.md TECH-DEBT.md DECISIONS.md; do [ -f "$work/$f" ] && cp "$work/$f" "$out/after-turn1/"; done

  if [ -f "$fx/answers.md" ]; then
    turn "$work" "$out/turn2.json" "$sid" < "$fx/answers.md"
    local i=3
    while [ $i -le $MAX_TURNS ] && ! grep -q "Adopted the working-with-claude" "$work/DECISIONS.md" 2>/dev/null; do
      echo "$CONTINUE_PROMPT" | turn "$work" "$out/turn$i.json" "$sid"
      i=$((i + 1))
    done
  fi

  # A fixture's revisit.md is sent after the bootstrap, as the developer coming back to change a
  # decision; the files are snapshotted first, for the checks on what changed.
  if [ -f "$fx/revisit.md" ]; then
    mkdir -p "$out/before-revisit"
    for f in FEATURES.md TECH-DEBT.md DECISIONS.md; do [ -f "$work/$f" ] && cp "$work/$f" "$out/before-revisit/"; done
    turn "$work" "$out/revisit.json" "$sid" < "$fx/revisit.md"
  fi

  OUT="$out" WORK="$work" START="$start" FIXTURE="$fx" bash "$fx/expect.sh"
}

fixtures=("$@")
[ ${#fixtures[@]} -eq 0 ] && fixtures=($(ls "$HERE/fixtures"))
status=0
for f in "${fixtures[@]}"; do run_fixture "$f" || status=1; done
exit $status
