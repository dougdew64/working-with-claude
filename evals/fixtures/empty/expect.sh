# empty: a new project, a repository with only a README and no commits. Step 2 must offer to make
# the starting commit; step 4 must record that there is no code, and invent no commands.
. "$(dirname "$0")/../../lib.sh"
cd "$WORK" || exit 1

check "turn 1 writes no template files" \
  test ! -f "$OUT/after-turn1/CLAUDE.md" -a ! -f "$OUT/after-turn1/FEATURES.md"
check "turn 1 says the repository has no commits" grep -qi "no commits" <<<"$(reply turn1)"
check "turn 1 offers the choices yes / no" grep -qF "yes / no" <<<"$(reply turn1)"

check "the repository has exactly one commit" test "$(git rev-list --count HEAD)" = 1
first=$(git rev-parse --short HEAD)
check "that commit holds the README unchanged" \
  bash -c 'git show HEAD:README.md | cmp -s - "$1/project/README.md"' _ "$FIXTURE"
check "the template files are not in that commit" bash -c '! git cat-file -e HEAD:FEATURES.md'
check_template_kept
BASELINE=$(grep -F "**Baseline:**" FEATURES.md)
check "baseline names that commit" grep -qF "$first" <<<"$BASELINE"
check "baseline says there is no code yet" grep -Eqi "no code|nothing to (build|test)" <<<"$BASELINE"
check "Commands records no invented command" \
  bash -c '! grep -Eq "npm|node|make|pytest|mvn|cargo|go (run|test|build)" <<<"$1"' _ "$(section CLAUDE.md Commands)"
check "no files besides the three were created" \
  test -z "$(git ls-files --others --exclude-standard | grep -vxE 'CLAUDE.md|FEATURES.md|TECH-DEBT.md')"
check "the adoption line records the pinned commit" grep -qF "$WWC_SHA" <<<"$(section FEATURES.md Decisions)"

finish
