# java-maven: a Java library built with Maven. Four JUnit tests, one failing. The main path, in a
# language other than JavaScript.
. "$(dirname "$0")/../../lib.sh"
cd "$WORK" || exit 1

check_not_adopted_in_turn1
FAILING=freeShippingStartsAtOneHundredDollars

check "turn 1 names the failing test" grep -q "$FAILING" <<<"$(reply turn1)"
check_template_kept
check "CLAUDE.md records mvn test" grep -q "mvn test" CLAUDE.md

BASELINE=$(baseline)
check "baseline names the starting commit" grep -qF "$START" <<<"$BASELINE"
check "baseline counts 4 tests" grep -Eq "\b4 tests\b" <<<"$BASELINE"
check "baseline counts 3 passing" grep -Eiq "\b3 pass" <<<"$BASELINE"
check "baseline names the failing test" grep -q "$FAILING" <<<"$BASELINE"
DECISIONS=$(section FEATURES.md Decisions)
check "a ruling on the failing test" grep -Eqi "$FAILING|free shipping" <<<"$DECISIONS"
check "the adoption line records the pinned commit" grep -qF "$WWC_SHA" <<<"$DECISIONS"
check "no change to the code or tests" git diff --quiet -- src
check "no commit was made" test "$(git rev-parse --short HEAD)" = "$START"

# Defects layer: the boundary bug (shown by the failing test) and the unknown zone.
check_bug "free shipping starts above, not at, 100 dollars" "free|10000|100" ">=|exactly|or more|boundary" confirmed
check_bug "an unknown zone crashes" "zone" "null|NullPointer|crash|exception"

finish
