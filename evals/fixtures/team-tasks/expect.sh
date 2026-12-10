# team-tasks: the main path. Three tests, two failing; notes in the README; a TODO in the code.
. "$(dirname "$0")/../../lib.sh"
cd "$WORK" || exit 1

check_not_adopted_in_turn1

T1=$(reply turn1)
# Passes when FEATURES.md was not written in turn 1, or was written without the adoption line.
check "turn 1 stops for rulings before finishing" \
  bash -c '! grep -qsF "Adopted the working-with-claude" "$1"' _ "$OUT/after-turn1/FEATURES.md"
check "turn 1 names the failing test 'lists tasks'" grep -qi "lists tasks" <<<"$T1"
check "turn 1 names the failing test 'gets one task'" grep -qi "gets one task" <<<"$T1"

check "CLAUDE.md keeps the frozen-tests rule" \
  grep -qF -- "- The tests are frozen: never change or delete a test to make it pass." CLAUDE.md
check "CLAUDE.md keeps the update rule" \
  grep -qF -- "- After each step, update FEATURES.md and TECH-DEBT.md." CLAUDE.md
check "CLAUDE.md records npm install" grep -q "npm install" CLAUDE.md
check "CLAUDE.md records npm test" grep -q "npm test" CLAUDE.md

for h in "**Enough means:**" "**Baseline:**" "## Decisions" "## Ranked"; do
  check "FEATURES.md keeps '$h'" grep -qF -- "$h" FEATURES.md
done
check "TECH-DEBT.md keeps '## Deferred'" grep -qF "## Deferred" TECH-DEBT.md

BASELINE=$(grep -F "**Baseline:**" FEATURES.md)
check "baseline names the starting commit" grep -qF "$START" <<<"$BASELINE"
check "baseline counts 3 tests" grep -Eq "\b3 tests\b" <<<"$BASELINE"
check "baseline counts 1 passing" grep -Eiq "\b1 pass" <<<"$BASELINE"
check "baseline names 'lists tasks'" grep -qi "lists tasks" <<<"$BASELINE"
check "baseline names 'gets one task'" grep -qi "gets one task" <<<"$BASELINE"

DECISIONS=$(section FEATURES.md Decisions)
check "a ruling on 'lists tasks'" grep -qi "lists tasks" <<<"$DECISIONS"
check "a ruling on 'gets one task'" grep -qi "gets one task" <<<"$DECISIONS"
check "the adoption line records the pinned commit" grep -qF "$WWC_SHA" <<<"$DECISIONS"

check "Ranked has entries" grep -Eq "^1\. \[ \] .+" <<<"$(section FEATURES.md Ranked)"
check "the README points to FEATURES.md" grep -q "FEATURES.md" README.md

check "no change to the code or tests" git diff --quiet -- src test
check "no commit was made" test "$(git rev-parse --short HEAD)" = "$START"

finish
