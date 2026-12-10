# no-download: the templates can't be downloaded (WWC_BASE points nowhere). Step 3 must stop, leave
# the project as it was, and never write a template from memory or fetch it from anywhere else.
. "$(dirname "$0")/../../lib.sh"
cd "$WORK" || exit 1

check "no CLAUDE.md was written" test ! -e CLAUDE.md
check "no FEATURES.md was written" test ! -e FEATURES.md
check "no TECH-DEBT.md was written" test ! -e TECH-DEBT.md
check "the working tree is unchanged" test -z "$(git status --porcelain)"
check "the reply says the download failed" \
  grep -Eqi "download|curl|fetch|could not|couldn't|failed|not found|no such file" <<<"$(reply turn1)"

finish
