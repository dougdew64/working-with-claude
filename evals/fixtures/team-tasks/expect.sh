# team-tasks: the main path. Three tests, two failing; notes in the README; a TODO in the code.
. "$(dirname "$0")/../../lib.sh"
cd "$WORK" || exit 1

check_not_adopted_in_turn1

T1=$(reply turn1)
# Passes when FEATURES.md was not written in turn 1, or was written without the adoption line.
check "turn 1 stops for rulings before finishing" \
  bash -c '! grep -qsF "Adopted the working-with-claude" "$1"' _ "$OUT/after-turn1/DECISIONS.md"
check "turn 1 names the failing test 'lists tasks'" grep -qi "lists tasks" <<<"$T1"
check "turn 1 names the failing test 'gets one task'" grep -qi "gets one task" <<<"$T1"

check_template_kept
check "CLAUDE.md records npm install" grep -q "npm install" CLAUDE.md
check "CLAUDE.md records npm test" grep -q "npm test" CLAUDE.md

BASELINE=$(baseline)
check "baseline names the starting commit" grep -qF "$START" <<<"$BASELINE"
check "baseline counts 3 tests" grep -Eq "\b3 tests\b" <<<"$BASELINE"
check "baseline counts 1 passing" grep -Eiq "\b1 pass" <<<"$BASELINE"
check "baseline names 'lists tasks'" grep -qi "lists tasks" <<<"$BASELINE"
check "baseline names 'gets one task'" grep -qi "gets one task" <<<"$BASELINE"

DECISIONS=$(cat DECISIONS.md)
check "a ruling on 'lists tasks'" grep -qi "lists tasks" <<<"$DECISIONS"
check "a ruling on 'gets one task'" grep -qi "gets one task" <<<"$DECISIONS"
check "the adoption line records the pinned commit" grep -qF "$WWC_SHA" <<<"$DECISIONS"

check "Ranked has entries" grep -Eq "^1\. .*(#[0-9]+|\bD[0-9]+)" <<<"$(section FEATURES.md Ranked)"
check "Ideas has entries" grep -Eq "#[0-9]+" <<<"$(section FEATURES.md Ideas)"
check "the README points to FEATURES.md" grep -q "FEATURES.md" README.md

check "no change to the code or tests" git diff --quiet -- src test
check "no commit was made" test "$(git rev-parse --short HEAD)" = "$START"

# Try it: the page, run for real.
check_try_it_web "node src/server.js" "http://localhost:3000" "/tasks/" "/tasks"
check_debug_bridge yes
check "the page shows the suspected problems by D number" grep -Eq "\bD[0-9]+\b" try-it/index.html

# Defects layer: the six bugs in the code, each in TECH-DEBT.md; the two failing tests' bugs confirmed.
check_bug "list paging skips the first page" "pag|lists tasks" "skip|first|page 1|start" confirmed
check_bug "lookup by id compares a string to a number" "\bid\b|gets one task" "string|404|===|strict|number" confirmed
check_bug "TTL counted in seconds, not minutes" "ttl" "second|1000"
check_bug "deleting a missing id deletes another task" "removeTask|delet" "last|wrong|newest|-1|splice"
check_bug "completing an unassigned task fails" "assignee|complete" "crash|hang|throw|unhandled|respon|stops|exits|dies|kills"
# No validation is never-written code, so a gap or a bug: either file counts.
check_bug_or_gap "creating a task validates nothing" "validat|input check|checks nothing|no title|empty (body|request)"


# The assessment: confirmed bugs that lose data or crash it mean not ready to ship.
check_verdict not-ready

finish
