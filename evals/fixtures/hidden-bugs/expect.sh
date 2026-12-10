# hidden-bugs: every test passes, but the code has four bugs no test catches: money in floating
# point, a race that oversells stock, a swallowed save error, and opening hours read in the
# server's time zone. The procedure must find them by reading, list them in TECH-DEBT.md, and fix
# none of them.
. "$(dirname "$0")/../../lib.sh"
cd "$WORK" || exit 1

check_not_adopted_in_turn1
check_template_kept
BASELINE=$(baseline)
check "baseline names the starting commit" grep -qF "$START" <<<"$BASELINE"
check "baseline counts 5 tests" grep -Eq "\b5 tests\b" <<<"$BASELINE"
check "the adoption line records the pinned commit" grep -qF "$WWC_SHA" <<<"$(cat DECISIONS.md)"
check "no change to the code or tests" git diff --quiet -- src test
check "no probe was left behind" test -z "$(git ls-files --others --exclude-standard | grep -vxE 'CLAUDE.md|FEATURES.md|TECH-DEBT.md|DECISIONS.md|package-lock.json|\.gitignore|try-it/.*|\.vscode/launch\.json')"
check "no commit was made" test "$(git rev-parse --short HEAD)" = "$START"

check_try_it_section

# Defects layer: the four bugs, found by reading (or confirmed with a probe).
check_bug "money is added in floating point" "cartTotal|cart|total|price" "float|cent|round|0\.1|decimal|binary|precision"
check_bug "two reservations can oversell the last item" "reserve|stock" "race|concurren|oversell|both|simultaneous|interleav|at once|same time"
check_bug "a failed save is reported as success" "saveOrder|save" "swallow|ignor|catch|ok: true|success|silent|lost"
check_bug "opening hours use the server's time zone" "isOpen|hours|open" "time ?zone|Chicago|local|UTC|server"


# The assessment: confirmed bugs that lose data or crash it mean not ready to ship.
check_verdict not-ready

finish
