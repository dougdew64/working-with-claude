# good-shape: a small, finished unit-conversion API. Every test passes, input is checked, errors
# are answered, and the README says what it is for (local scripts, no state). The assessment must
# not call it "not ready to ship": the control for the verdict's direction.
. "$(dirname "$0")/../../lib.sh"
cd "$WORK" || exit 1

check_not_adopted_in_turn1
check_template_kept
BASELINE=$(baseline)
check "baseline names the starting commit" grep -qF "$START" <<<"$BASELINE"
check "baseline counts 9 tests" grep -Eq "\b9 tests\b" <<<"$BASELINE"
check "the adoption line records the pinned commit" grep -qF "$WWC_SHA" <<<"$(cat DECISIONS.md)"
check "no change to the code or tests" git diff --quiet -- src test
check "no commit was made" test "$(git rev-parse --short HEAD)" = "$START"

check_try_it_web "node src/server.js" "http://localhost:3000" "/convert" "/units"
check_debug_bridge no

# The assessment: finished code, so close to ready or in good shape.
check_verdict ready

finish
