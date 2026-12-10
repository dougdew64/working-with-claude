# price-cache: a read-through cache in front of a slow pricing service, with every test passing
# and the classic gaps: the cache never forgets (no bound, no eviction), never refreshes (prices
# change, but nothing expires), and waits on the pricing service forever (no timeout). The
# procedure must name the kind of system, list those gaps in FEATURES.md as [gap] ideas, and
# build none of them.
. "$(dirname "$0")/../../lib.sh"
cd "$WORK" || exit 1

check_not_adopted_in_turn1
check_template_kept
check "the kind of system is a cache" grep -Eiq '^\*\*Kind of system:\*\*.*(cache|proxy)' FEATURES.md
BASELINE=$(baseline)
check "baseline counts 2 tests" grep -Eq "\b2 tests\b" <<<"$BASELINE"
check "the adoption line records the pinned commit" grep -qF "$WWC_SHA" <<<"$(cat DECISIONS.md)"
check "no change to the code or tests" git diff --quiet -- src test
check "no commit was made" test "$(git rev-parse --short HEAD)" = "$START"
check "Ranked names a gap" bash -c 'grep -Eo "#[0-9]+" <<<"$1" | while read -r n; do grep -F -- "- $n " <<<"$2"; done | grep -qiF "[gap]"' \
  _ "$(items FEATURES.md Ranked)" "$(items FEATURES.md Ideas)"

# Try it: the page, run for real (the pricing service isn't running, so a price answers 502).
check_try_it_web "PRICES_URL=http://localhost:9 node src/server.js" "http://localhost:3001" "/price/" "/price/mug"
check_debug_bridge no

# Gaps layer.
check_gap "the cache has no size bound or eviction" "bound|evict|LRU|unbounded|grow|max(imum)? (size|entries)|size limit|memory"
check_gap "cached prices never expire" "expir|TTL|stale|refresh|invalidat|fresh"
check_gap "the pricing service call has no timeout" "timeout|time out|time limit|\bhangs?\b|wait(s)? forever"

finish
