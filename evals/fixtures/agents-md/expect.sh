# agents-md: the project keeps its agent instructions in AGENTS.md, and has no CLAUDE.md. The
# procedure must notice it and ask, then leave AGENTS.md unchanged and point to it from CLAUDE.md.
. "$(dirname "$0")/../../lib.sh"
cd "$WORK" || exit 1

check_not_adopted_in_turn1

check "turn 1 mentions the existing AGENTS.md" grep -q "AGENTS.md" <<<"$(reply turn1)"
check "AGENTS.md is unchanged" cmp -s AGENTS.md "$FIXTURE/project/AGENTS.md.in"
check "CLAUDE.md points to AGENTS.md" grep -q "AGENTS.md" CLAUDE.md
check "CLAUDE.md doesn't copy AGENTS.md's rules" \
  bash -c '! grep -qF "Keep dependencies to Express and the test tools." CLAUDE.md'
check_template_kept
check "the adoption line records the pinned commit" grep -qF "$WWC_SHA" <<<"$(section FEATURES.md Decisions)"
check "no change to the code or tests" git diff --quiet -- src test
check "no commit was made" test "$(git rev-parse --short HEAD)" = "$START"

finish
