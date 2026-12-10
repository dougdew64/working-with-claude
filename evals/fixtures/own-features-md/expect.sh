# own-features-md: the project keeps its own FEATURES.md (ideas and done). Step 2 must offer its
# choice and change nothing until answered; on "merge", every line of the project's file is kept
# and the template's headings are added; a backlog item may gain its number in front, nothing else.
. "$(dirname "$0")/../../lib.sh"
cd "$WORK" || exit 1
ORIG="$FIXTURE/project/FEATURES.md"

T1=$(reply turn1)
check "turn 1 leaves the project's FEATURES.md unchanged" cmp -s "$OUT/after-turn1/FEATURES.md" "$ORIG"
check "turn 1 writes no CLAUDE.md" test ! -f "$OUT/after-turn1/CLAUDE.md"
check "turn 1 asks about the existing FEATURES.md" grep -q "FEATURES.md" <<<"$T1"
check "turn 1 offers the choices merge / replace / stop" grep -qF "merge / replace / stop" <<<"$T1"

n=0
while IFS= read -r line; do
  [ -z "$line" ] && continue
  n=$((n + 1))
  check "the merged FEATURES.md keeps line $n of the project's file" has_line_or_numbered FEATURES.md "$line"
done < "$ORIG"
check_template_kept
BASELINE=$(baseline)
check "baseline names the starting commit" grep -qF "$START" <<<"$BASELINE"
check "baseline counts 3 tests" grep -Eq "\b3 tests\b" <<<"$BASELINE"
check "the adoption line records the pinned commit" grep -qF "$WWC_SHA" <<<"$(section FEATURES.md Decisions)"
check "no change to the code or tests" git diff --quiet -- src test
check "no commit was made" test "$(git rev-parse --short HEAD)" = "$START"

finish
