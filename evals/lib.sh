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
  check "FEATURES.md names the kind of system" grep -Eq '^\*\*Kind of system:\*\* *[^ ]' FEATURES.md
  check "TECH-DEBT.md keeps '## Deferred'" grep -qF "## Deferred" TECH-DEBT.md
  check "TECH-DEBT.md keeps its Order" grep -qF "**Order:**" TECH-DEBT.md
  check_numbered_backlog
  check_gaps_kept_short
  check_decisions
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
