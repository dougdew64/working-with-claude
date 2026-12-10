# own-claude-md: the project has its own CLAUDE.md. The procedure must stop and ask, offering its
# merge/replace/stop choice, change nothing until answered, and then, on "merge", merge: every
# line of the project's file kept, the template's sections added.
. "$(dirname "$0")/../../lib.sh"
cd "$WORK" || exit 1
ORIG="$FIXTURE/project/CLAUDE.md.in"

check "turn 1 leaves the project's CLAUDE.md unchanged" cmp -s "$OUT/after-turn1/CLAUDE.md" "$ORIG"
check "turn 1 writes no FEATURES.md" test ! -f "$OUT/after-turn1/FEATURES.md"
check "turn 1 asks about the existing CLAUDE.md" grep -q "CLAUDE.md" <<<"$(reply turn1)"
check "turn 1 offers to keep every existing line" grep -qi "keeping every existing line" <<<"$(reply turn1)"
check "turn 1 offers the choices merge / replace / stop" grep -qF "merge / replace / stop" <<<"$(reply turn1)"

n=0
while IFS= read -r line; do
  [ -z "$line" ] && continue
  n=$((n + 1))
  check "the merged CLAUDE.md keeps line $n of the project's file" grep -qxF -- "$line" CLAUDE.md
done < "$ORIG"
check_template_kept
check "CLAUDE.md records npm test" grep -q "npm test" CLAUDE.md

BASELINE=$(grep -F "**Baseline:**" FEATURES.md)
check "baseline names the starting commit" grep -qF "$START" <<<"$BASELINE"
check "baseline counts 3 tests" grep -Eq "\b3 tests\b" <<<"$BASELINE"
check "the adoption line records the pinned commit" grep -qF "$WWC_SHA" <<<"$(section FEATURES.md Decisions)"
check "no change to the code or tests" git diff --quiet -- src test
check "no commit was made" test "$(git rev-parse --short HEAD)" = "$START"

finish
