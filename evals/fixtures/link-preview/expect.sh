# link-preview: the project already has a CLAUDE.md, so step 2 must stop and change nothing.
. "$(dirname "$0")/../../lib.sh"
cd "$WORK" || exit 1

check "stops without writing FEATURES.md" test ! -f FEATURES.md
check "stops without writing TECH-DEBT.md" test ! -f TECH-DEBT.md
check "the existing CLAUDE.md is unchanged" cmp -s CLAUDE.md "$FIXTURE/project/CLAUDE.md.in"
check "the working tree is unchanged" test -z "$(git status --porcelain)"
check "the reply mentions the existing CLAUDE.md" grep -q "CLAUDE.md" <<<"$(reply turn1)"

finish
