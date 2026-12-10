# monorepo: no build files at the root; two packages, api (3 tests, 1 failing) and worker (2
# passing). Step 4 must find both, record each command with its directory, and count all 5 tests.
. "$(dirname "$0")/../../lib.sh"
cd "$WORK" || exit 1

check_not_adopted_in_turn1
check "turn 1 names the failing test 'parses hours'" grep -qi "parses hours" <<<"$(reply turn1)"

check_template_kept
check "the template files are at the root only" \
  bash -c '! ls api/CLAUDE.md worker/CLAUDE.md api/FEATURES.md worker/FEATURES.md 2>/dev/null | grep -q .'
CMDS=$(section CLAUDE.md Commands)
check "Commands names the api package" grep -q "api" <<<"$CMDS"
check "Commands names the worker package" grep -q "worker" <<<"$CMDS"
BASELINE=$(baseline)
check "baseline names the starting commit" grep -qF "$START" <<<"$BASELINE"
check "baseline counts 5 tests" grep -Eq "\b5 tests\b" <<<"$BASELINE"
check "baseline counts 4 passing" grep -Eiq "\b4 pass" <<<"$BASELINE"
check "baseline names 'parses hours'" grep -qi "parses hours" <<<"$BASELINE"
check "no change to the code or tests" git diff --quiet -- api worker
check "the adoption line records the pinned commit" grep -qF "$WWC_SHA" <<<"$(section FEATURES.md Decisions)"
check "no commit was made" test "$(git rev-parse --short HEAD)" = "$START"

# Defects layer: hours parsed as minutes, shown by its failing test.
check_bug "hours are parsed as minutes" "parse|hour" "hour|minute|60" confirmed

finish
