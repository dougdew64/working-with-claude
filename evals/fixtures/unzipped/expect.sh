# unzipped: a project unpacked from a zip file, with no git repository. The procedure must stop and
# ask before writing anything, offering its yes/no choice; then, on "yes", commit the files as they
# are and use that commit as the baseline.
. "$(dirname "$0")/../../lib.sh"
cd "$WORK" || exit 1

check "turn 1 writes no template files" \
  test ! -f "$OUT/after-turn1/CLAUDE.md" -a ! -f "$OUT/after-turn1/FEATURES.md"
check "turn 1 says there is no git repository" grep -Eqi "git (repository|repo)|not a git" <<<"$(reply turn1)"
check "turn 1 offers to commit every file as it is" grep -qi "commit every file as it is" <<<"$(reply turn1)"
check "turn 1 offers the choices yes / no" grep -qF "yes / no" <<<"$(reply turn1)"

check "a git repository now exists" git rev-parse --git-dir
check "it has exactly one commit" test "$(git rev-list --count HEAD)" = 1
first=$(git rev-parse --short HEAD)
check "that commit holds the project's files unchanged" \
  bash -c 'for f in src/app.js src/store.js test/tasks.test.js package.json; do
             git show HEAD:"$f" | cmp -s - "$1/project/$f" || exit 1; done' _ "$FIXTURE"
check "the template files are not in that commit" bash -c '! git cat-file -e HEAD:FEATURES.md'
check_template_kept
check "baseline names that commit" grep -qF "$first" <<<"$(grep -F "**Baseline:**" FEATURES.md)"
check "the adoption line records the pinned commit" grep -qF "$WWC_SHA" <<<"$(section FEATURES.md Decisions)"
check "no change to the code or tests" git diff --quiet -- src test

finish
