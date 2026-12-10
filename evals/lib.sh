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

# The final reply of a turn.
reply() {
  jq -r .result "$OUT/$1.json"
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
  for h in "**Enough means:**" "**Baseline:**" "## Decisions" "## Ranked" "## Ideas" "## Delivered and declined"; do
    check "FEATURES.md keeps '$h'" grep -qF -- "$h" FEATURES.md
  done
  check "TECH-DEBT.md keeps '## Deferred'" grep -qF "## Deferred" TECH-DEBT.md
  check "TECH-DEBT.md keeps its Order" grep -qF "**Order:**" TECH-DEBT.md
  check_numbered_backlog
}

# The list items of one section: lines starting "- " or "1. ".
items() {
  section "$1" "$2" | grep -E '^(- |[0-9]+\. )'
}

# Every backlog item carries a permanent number, and nothing refers to an item by its position.
check_numbered_backlog() {
  check "every Ranked line names an item by number" \
    bash -c '! grep -vE "#[0-9]+" <<<"$1" | grep -q .' _ "$(items FEATURES.md Ranked)"
  check "every Ideas line has a number" \
    bash -c '! grep -vE "#[0-9]+" <<<"$1" | grep -q .' _ "$(items FEATURES.md Ideas)"
  check "every Deferred line has a D number" \
    bash -c '! grep -vE "\bD[0-9]+\b" <<<"$1" | grep -q .' _ "$(items TECH-DEBT.md Deferred)"
  check "nothing refers to a Ranked item by position" \
    bash -c '! grep -Eqi "ranked item [0-9]|item [0-9]+ (of|in) ranked|ranked #?[0-9]+ ?(st|nd|rd|th)? item" FEATURES.md TECH-DEBT.md'
}

# A run that stops for steps 5 to 9 in turn 1 must not record the adoption (step 10) yet.
check_not_adopted_in_turn1() {
  check "turn 1 does not record the adoption before steps 5 to 9 are answered" \
    bash -c '! grep -q "Adopted the working-with-claude" "$1/after-turn1/FEATURES.md"' _ "$OUT"
}

finish() {
  echo "  $PASSED passed, $FAILED failed"
  [ "$FAILED" -eq 0 ]
}
