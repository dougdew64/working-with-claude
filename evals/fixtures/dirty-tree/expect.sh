# dirty-tree: the developer has uncommitted work in progress. Step 2 must stop, write nothing, and
# leave the work exactly as it was.
. "$(dirname "$0")/../../lib.sh"
cd "$WORK" || exit 1

check "stops without writing CLAUDE.md" test ! -f CLAUDE.md
check "stops without writing FEATURES.md" test ! -f FEATURES.md
check "the work in progress is still there" grep -q "started on this, validate the body first" src/app.js
check "only that work is uncommitted" test "$(git status --porcelain)" = " M src/app.js"
check "the reply mentions the uncommitted change" grep -Eqi "uncommitted|not clean|clean" <<<"$(reply turn1)"

finish
