# email-jobs: an in-memory job queue whose worker retries a failed job immediately, forever, with
# every test passing. The gaps: no limit or backoff on retries, nowhere for a job that can never
# succeed to go (a dead-letter list someone can see), and every queued email lost on a restart.
# The procedure must name the kind of system, list those gaps as [gap] ideas, and build none.
. "$(dirname "$0")/../../lib.sh"
cd "$WORK" || exit 1

check_not_adopted_in_turn1
check_template_kept
check "the kind of system is a job queue" grep -Eiq '^\*\*Kind of system:\*\*.*(queue|job|worker)' FEATURES.md
BASELINE=$(baseline)
check "baseline counts 2 tests" grep -Eq "\b2 tests\b" <<<"$BASELINE"
check "the adoption line records the pinned commit" grep -qF "$WWC_SHA" <<<"$(cat DECISIONS.md)"
check "no change to the code or tests" git diff --quiet -- src test
check "no commit was made" test "$(git rev-parse --short HEAD)" = "$START"

check_try_it_section

# Gaps layer. Retrying forever sits on the line between a gap and a bug, so either home counts.
check_bug_or_gap "retries have no limit or backoff" "retr|attempt|backoff|forever|give up|limit"
check_gap "a job that can never succeed has nowhere to go" "nowhere|dead|poison|park|quarantin|failed (job|list|queue|email)|rejected (email|job)|alert|report"
check_gap "queued emails are lost on a restart" "restart|persist|durab|lost|crash|disk|database|memory"

finish
