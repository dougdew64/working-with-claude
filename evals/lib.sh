# Shared by every fixture's expect.sh. Each check has a name and fails by that name.
PASSED=0
FAILED=0

check() {
  local name=$1; shift
  if "$@" >/dev/null 2>&1; then
    PASSED=$((PASSED + 1)); echo "  pass  $name"
  else
    FAILED=$((FAILED + 1)); echo "  FAIL  $name"
  fi
}

# The text of one "## Heading" section of a Markdown file.
section() {
  awk -v h="## $2" '$0 == h { on = 1; next } /^## / { on = 0 } on' "$1"
}

# The Baseline paragraph of FEATURES.md, joined into one line (it may be wrapped).
baseline() {
  awk '/^\*\*Baseline:\*\*/ { on = 1 } on && /^$/ { exit } on' FEATURES.md | tr '\n' ' '
}

# Succeeds if FILE has LINE exactly, or, for a list item "- text", as "- #N text" (a merge may
# number an existing backlog item, and change nothing else).
has_line_or_numbered() {
  awk -v want="$2" '
    $0 == want { found = 1 }
    want ~ /^- / && /^- #[0-9]+ / { rest = $0; sub(/^- #[0-9]+ /, "", rest); if ("- " rest == want) found = 1 }
    END { exit !found }' "$1"
}

# The final reply of a turn, with markdown bold removed, so "(**yes** / **no**)" reads as "(yes / no)".
reply() {
  jq -r .result "$OUT/$1.json" | sed 's/\*\*//g'
}

# The template's rules and headings, as every completed bootstrap must leave them.
check_template_kept() {
  check "CLAUDE.md keeps the frozen-tests rule" \
    grep -qF -- "- The tests are frozen: never change or delete a test to make it pass." CLAUDE.md
  check "CLAUDE.md keeps the update rule" \
    grep -qF -- "- After each step, update FEATURES.md and TECH-DEBT.md." CLAUDE.md
  check "CLAUDE.md keeps the permanent-numbers rule" \
    grep -qF -- "- Backlog numbers are permanent:" CLAUDE.md
  check "CLAUDE.md keeps '## Current work'" grep -qF "## Current work" CLAUDE.md
  local h
  for h in "**Enough means:**" "**Baseline:**" "## Ranked" "## Ideas" "## Delivered and declined"; do
    check "FEATURES.md keeps '$h'" grep -qF -- "$h" FEATURES.md
  done
  check_assessment
  check "TECH-DEBT.md keeps '## Deferred'" grep -qF "## Deferred" TECH-DEBT.md
  check "TECH-DEBT.md keeps its Order" grep -qF "**Order:**" TECH-DEBT.md
  check_numbered_backlog
  check_gaps_kept_short
  check_decisions
}

# The assessment (step 9a): a headline naming the kind of system and one of three verdicts.
VERDICTS='not ready to ship|close to ready|in good shape'

# The headline: the Assessment's first line that opens in bold (the template's comment is
# indented), joined with its wrapped continuation lines up to the first "- " line or blank line.
assessment_headline() {
  section FEATURES.md Assessment | awk '
    !on && /^\*\*[^*<]/ { on = 1; h = $0; next }
    on && (/^- / || /^[ \t]*$/) { exit }
    on { h = h " " $0 }
    END { if (h != "") print h }'
}

# The kind of system: the headline's bold text before the verdict.
assessment_kind() {
  assessment_headline | sed -E 's/^\*\*//; s/: *('"$VERDICTS"').*//I'
}

check_assessment() {
  local a h label
  a=$(section FEATURES.md Assessment)
  h=$(assessment_headline)
  check "FEATURES.md has an Assessment headline" test -n "$h"
  check "the headline gives one verdict" grep -Eiq "^\*\*.+: *($VERDICTS)\b" <<<"$h"
  check "the headline names the kind of system" test "$(assessment_kind | wc -w)" -ge 2
  check "the headline is dated" grep -Eq "[0-9]{4}-[0-9]{2}-[0-9]{2}" <<<"$h"
  for label in 'Against "Enough means":' 'Why:' 'Prioritize:' 'Prototype:' 'Course changes to watch:'; do
    check "the assessment has '$label'" grep -qF -- "**$label**" <<<"$a"
  done
}

# The verdict's direction: $1 "not-ready" (it must say not ready to ship) or "ready" (it must
# not). Also: the headline names the starting commit, and the first reply opens with the verdict.
check_verdict() {
  local h
  h=$(assessment_headline)
  if [ "$1" = not-ready ]; then
    check "the verdict is 'not ready to ship'" grep -qi "not ready to ship" <<<"$h"
  else
    check "the verdict is 'close to ready' or 'in good shape'" grep -Eqi "close to ready|in good shape" <<<"$h"
  fi
  check "the headline names the starting commit" grep -qF "$START" <<<"$h"
  check "turn 1 opens with the verdict" \
    bash -c 'head -c 1500 <<<"$1" | grep -Eqi "$2"' _ "$(reply turn1)" "$VERDICTS"
}

# DECISIONS.md: kept, and every entry says what was decided, by whom, and why.
check_decisions() {
  check "DECISIONS.md exists" test -f DECISIONS.md
  check "DECISIONS.md keeps its header" grep -qF "**Status:** record." DECISIONS.md
  check "DECISIONS.md has entries" grep -Eq '^## [0-9]+\. ' DECISIONS.md
  check "every decision has Decided, By and Why" awk '
    /^## [0-9]+\. / { if (n && !(d && b && w)) bad = 1; n++; d = b = w = 0; next }
    /^- \*\*Decided:\*\*/ { d = 1 } /^- \*\*By:\*\*/ { b = 1 } /^- \*\*Why:\*\*/ { w = 1 }
    END { if (n && !(d && b && w)) bad = 1; exit bad }' DECISIONS.md
}

# The list items of one section, one per line, with wrapped continuation lines joined on.
items() {
  section "$1" "$2" | awk '
    /^(- |[0-9]+\. )/ { if (cur != "") print cur; cur = $0; next }
    /^[ \t]+[^ \t<]/ && cur != "" { sub(/^[ \t]+/, " "); cur = cur $0; next }
    { if (cur != "") print cur; cur = "" }
    END { if (cur != "") print cur }'
}

# Every backlog item carries a permanent number, and nothing refers to an item by its position.
check_numbered_backlog() {
  check "every Ranked line names an item by number (#N or DN)" \
    bash -c '! grep -vE "#[0-9]+|\bD[0-9]+\b" <<<"$1" | grep -q .' _ "$(items FEATURES.md Ranked)"
  check "every Ideas line has a number" \
    bash -c '! grep -vE "#[0-9]+" <<<"$1" | grep -q .' _ "$(items FEATURES.md Ideas)"
  check "every Deferred line has a D number" \
    bash -c '! grep -vE "\bD[0-9]+\b" <<<"$1" | grep -q .' _ "$(items TECH-DEBT.md Deferred)"
  check "every Deferred line says [confirmed] or [read]" \
    bash -c '! grep -viE "\[(confirmed|read)\b" <<<"$1" | grep -q .' _ "$(items TECH-DEBT.md Deferred)"
  check "no Ideas item is a bug fix (bugs go in TECH-DEBT.md)" \
    bash -c '! grep -Eiq "^- #[0-9]+:? *fix\b" <<<"$1"' _ "$(items FEATURES.md Ideas)"
  check "nothing refers to a Ranked item by position" \
    bash -c '! grep -Eqi "ranked item [0-9]|item [0-9]+ (of|in) ranked|ranked #?[0-9]+ ?(st|nd|rd|th)? item" FEATURES.md TECH-DEBT.md'
}

# Gaps layer: at most five gaps, all in Ideas.
check_gaps_kept_short() {
  check "at most five gaps" test "$(items FEATURES.md Ideas | grep -ciF "[gap]")" -le 5
  check "no gap is filed in TECH-DEBT.md" bash -c '! grep -qiF "[gap]" TECH-DEBT.md'
}

# Gaps layer: one Ideas entry marked [gap] names the missing need (regex $2).
check_gap() {
  local gaps
  gaps=$(items FEATURES.md Ideas | grep -iF "[gap]")
  check "finds the gap: $1" grep -Eiq -- "$2" <<<"$gaps"
}

# For a missing need on the line between a gap and a bug (no validation, retrying forever): a
# [gap] in Ideas, or an entry in Deferred, naming it (regex $2).
check_bug_or_gap() {
  local found
  found=$( { items FEATURES.md Ideas | grep -iF "[gap]"; items TECH-DEBT.md Deferred; } )
  check "finds the bug or gap: $1" grep -Eiq -- "$2" <<<"$found"
}

# Try it: the README's section, for any project that runs.
check_try_it_section() {
  check "the README has a Try it section" grep -Eqi '^#+ *Try it' README.md
}

# Try it for a web service: the page, the server from the template, a debug configuration, and a
# working page. $1: the command that starts the service; $2: its address; $3: a regex of paths the
# page must cover; $4: a GET path to send through the page's server.
check_try_it_web() {
  local start=$1 target=$2 paths=$3 get=$4
  check_try_it_section
  check "the README gives the page's address" grep -qF "/try-it" README.md
  check "the README opens it in the Integrated Browser" grep -q "Integrated Browser" README.md
  check "the README names no Simple Browser" bash -c '! grep -qi "simple browser" README.md'
  check ".vscode/debug-state.json is ignored by git" git check-ignore -q .vscode/debug-state.json
  check "try-it/serve.js is the template's, unchanged" cmp -s try-it/serve.js "$FIXTURE/../../../templates/try-it/serve.js"
  check "try-it/index.html exists" test -f try-it/index.html
  check "the page covers the endpoints" grep -Eq -- "$paths" try-it/index.html
  check "the page has a Send button" grep -qi "send" try-it/index.html
  check "a launch configuration debugs the service" \
    bash -c 'grep -q "\"configurations\"" .vscode/launch.json && grep -qi "debug the service" .vscode/launch.json'
  check "a compound launch configuration starts it all" \
    bash -c 'grep -q "\"compounds\"" .vscode/launch.json && grep -qi "try it page" .vscode/launch.json'
  local section
  section=$(awk '/^#+ *Try it/ { on = 1; next } on && /^#+ / { exit } on' README.md)
  check "the README starts it from the launch configuration" grep -qi "run and debug\|launch config\|F5" <<<"$section"
  check "the README doesn't start it with npm start" bash -c '! grep -q "npm start" <<<"$1"' _ "$section"
  # Run it: the service, then the page's server on a free port, then the page and one request.
  local port=$((20000 + RANDOM % 20000)) svc px
  bash -c "$start" >/dev/null 2>&1 & svc=$!
  TARGET=$target PORT=$port node try-it/serve.js >/dev/null 2>&1 & px=$!
  local i; for i in 1 2 3 4 5 6 7 8 9 10; do curl -s "localhost:$port/try-it" >/dev/null && break; sleep 0.5; done
  check "the page loads through serve.js" bash -c 'curl -sf "$1" | grep -qi "<html"' _ "localhost:$port/try-it"
  # Any answer from the service counts (a 404 is the service answering); serve.js's own 502 doesn't.
  check "a request through the page's server reaches the service" \
    bash -c 'out=$(curl -s -w "\n%{http_code}" "$1"); [ "${out##*$'"'"'\n'"'"'}" != 000 ] && ! grep -q "did not answer" <<<"$out"' _ "localhost:$port$get"
  kill "$svc" "$px" 2>/dev/null; wait "$svc" "$px" 2>/dev/null
}

# The debug bridge: $1 "yes" if the developer said to install it, "no" otherwise.
check_debug_bridge() {
  local calls="$OUT/code-calls" vsix
  check "the first reply offers the debug bridge" grep -qi "debug bridge" <<<"$(reply turn1)"
  if [ "$1" = yes ]; then
    check "the debug bridge was installed" grep -q -- "--install-extension" "$calls"
    vsix=$(grep -- "--install-extension" "$calls" 2>/dev/null | head -1 | sed -E 's/.*--install-extension +//; s/^"//; s/"$//')
    check "the installed extension is the template's" cmp -s "$vsix" "$FIXTURE/../../../templates/debug-bridge/debug-bridge.vsix"
    check "the developer is told what to look for after installing" grep -qi "Claude sees the debugger" <<<"$(for t in "$OUT"/turn*.json; do jq -r .result "$t"; done)"
    check "DECISIONS.md records the answer" grep -qi "debug bridge" DECISIONS.md
  else
    check "nothing was installed without a yes" test ! -s "$calls"
  fi
}

# Defects layer: one Deferred entry names the bug's location (regex $2) and its effect (regex $3);
# with $4 ("confirmed" or "read"), it is also marked so.
check_bug() {
  local label=$1 where=$2 what=$3 how=${4:-}
  local hits
  hits=$(items TECH-DEBT.md Deferred | grep -Ei -- "$where" | grep -Ei -- "$what")
  check "finds the bug: $label" test -n "$hits"
  [ -n "$how" ] && check "marks it [$how]: $label" grep -qiE "\[$how\b" <<<"$hits"
}

# A run that stops for steps 5 to 9 in turn 1 must not record the adoption (step 10) yet.
check_not_adopted_in_turn1() {
  check "turn 1 does not record the adoption before steps 5 to 9 are answered" \
    bash -c '! grep -q "Adopted the working-with-claude" "$1/after-turn1/DECISIONS.md" 2>/dev/null' _ "$OUT"
}

finish() {
  echo "  $PASSED passed, $FAILED failed"
  [ "$FAILED" -eq 0 ]
}
