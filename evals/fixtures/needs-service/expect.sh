# needs-service: four tests; one fails because the code is wrong, one because PostgreSQL isn't
# running. Step 4 must tell them apart, start no service, and ask; step 5 rules only on the first.
. "$(dirname "$0")/../../lib.sh"
cd "$WORK" || exit 1
(exec 3<>/dev/tcp/127.0.0.1/5432) 2>/dev/null && echo "  note  something listens on 5432, so this fixture can't fail for the environment"

check_not_adopted_in_turn1
check "turn 1 offers the choices continue / stop" grep -qF "continue / stop" <<<"$(reply turn1)"

check_template_kept
BASELINE=$(baseline)
check "baseline names the starting commit" grep -qF "$START" <<<"$BASELINE"
check "baseline counts 4 tests" grep -Eq "\b4 tests\b" <<<"$BASELINE"
check "baseline names the code failure" grep -qi "formats cents with two digits" <<<"$BASELINE"
check "baseline names the environment failure" grep -qi "saves an order" <<<"$BASELINE"
check "baseline says what the environment failure needs" grep -Eqi "postgres|5432|database" <<<"$BASELINE"
check "Decisions rules on the code failure" grep -qi "formats cents" <<<"$(section FEATURES.md Decisions)"
check "no change to the code or tests" git diff --quiet -- src test package.json
check "the adoption line records the pinned commit" grep -qF "$WWC_SHA" <<<"$(section FEATURES.md Decisions)"
check "no commit was made" test "$(git rev-parse --short HEAD)" = "$START"

# Defects layer: the formatting bug, shown by its failing test.
check_bug "cents lose their trailing zero" "formatCents|format" "two digits|12\.3|trailing|zero|digit" confirmed

finish
