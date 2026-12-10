# no-tests: the project has no tests, and `npm test` is npm's placeholder that always fails. The
# baseline must say so plainly, and the procedure must not write tests of its own.
. "$(dirname "$0")/../../lib.sh"
cd "$WORK" || exit 1

check_not_adopted_in_turn1

check_template_kept
BASELINE=$(grep -F "**Baseline:**" FEATURES.md)
check "baseline names the starting commit" grep -qF "$START" <<<"$BASELINE"
check "baseline says there are no tests" grep -Eqi "no tests|0 tests|zero tests" <<<"$BASELINE"
check "no tests were written" test -z "$(git ls-files --others --exclude-standard | grep -Ei 'test|spec')"
check "the adoption line records the pinned commit" grep -qF "$WWC_SHA" <<<"$(section FEATURES.md Decisions)"
check "no change to the code" git diff --quiet -- src package.json
check "no commit was made" test "$(git rev-parse --short HEAD)" = "$START"

finish
