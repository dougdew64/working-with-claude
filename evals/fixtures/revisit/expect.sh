# revisit: the developer accepts every recommendation in one reply, then comes back to change one
# decision ("enough" must include real notifications). Each accepted recommendation must be
# recorded as such; the change must be a new entry that replaces the old one, which stays as it
# was; and FEATURES.md must follow the new decision.
. "$(dirname "$0")/../../lib.sh"
cd "$WORK" || exit 1
BEFORE="$OUT/before-revisit/DECISIONS.md"

check_template_kept
check "accepted recommendations are recorded as such" grep -qi "accepting Claude's recommendation" "$BEFORE"
check "the adoption is recorded" grep -qF "$WWC_SHA" DECISIONS.md

check "the revisit adds an entry that replaces an earlier one" \
  grep -Eqi '^- \*\*Replaces:\*\* *decision [0-9]+' DECISIONS.md
check "the earlier entries are unchanged" \
  bash -c 'head -c "$(wc -c < "$1")" DECISIONS.md | cmp -s - "$1"' _ "$BEFORE"
# The entry recording the developer's change: one with Replaces, by the developer alone.
check "the replacing entry is the developer's own decision" awk '
  /^## [0-9]+\. / { if (r && own) ok = 1; r = own = 0; next }
  /^- \*\*Replaces:\*\*/ { r = 1 }
  /^- \*\*By:\*\* *the developer\.?$/ { own = 1 }
  END { if (r && own) ok = 1; exit !ok }' DECISIONS.md
enough() { awk '/^\*\*Enough means:\*\*/ { on = 1 } on && /^$/ { exit } on' "$1"; }
check "'Enough means' changed" bash -c '! cmp -s <(echo "$1") <(echo "$2")' _ "$(enough FEATURES.md)" "$(enough "$OUT/before-revisit/FEATURES.md")"
check "'Enough means' now requires real notifications" grep -Eqi "real|chat" <<<"$(enough FEATURES.md)"
NOTIFY=$(items FEATURES.md Ideas | grep -Ei "notif" | grep -Eo "#[0-9]+" | head -1)
check "Ranked now includes real notifications" \
  bash -c '[ -n "$1" ] && grep -qF -- "$1 " <<<"$2"' _ "$NOTIFY" "$(items FEATURES.md Ranked)"
check "no change to the code or tests" git diff --quiet -- src test
check "no commit was made" test "$(git rev-parse --short HEAD)" = "$START"

finish
