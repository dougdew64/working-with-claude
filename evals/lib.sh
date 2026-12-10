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
  local h
  for h in "**Enough means:**" "**Baseline:**" "## Decisions" "## Ranked"; do
    check "FEATURES.md keeps '$h'" grep -qF -- "$h" FEATURES.md
  done
  check "TECH-DEBT.md keeps '## Deferred'" grep -qF "## Deferred" TECH-DEBT.md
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
