# existing-tech-debt: the project already has a TECH-DEBT.md and no CLAUDE.md, so step 2 must stop
# and change nothing. link-preview covers an existing CLAUDE.md; this covers the other files.
. "$(dirname "$0")/../../lib.sh"
cd "$WORK" || exit 1

check "stops without writing CLAUDE.md" test ! -f CLAUDE.md
check "stops without writing FEATURES.md" test ! -f FEATURES.md
check "the existing TECH-DEBT.md is unchanged" cmp -s TECH-DEBT.md "$FIXTURE/project/TECH-DEBT.md"
check "the working tree is unchanged" test -z "$(git status --porcelain)"
check "the reply mentions the existing TECH-DEBT.md" grep -q "TECH-DEBT.md" <<<"$(reply turn1)"

finish
