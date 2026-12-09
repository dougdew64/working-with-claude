# Shared by every fixture's expect.sh. Each check has a name and fails by that name.
PASSED=0
FAILED=0

check() {
  local name=$1; shift
  if "$@" >/dev/null 2>&1; then
    PASSED=$((PASSED + 1)); echo "  pass  $name"
  else
    FAILED=$((FAILED + 1)); echo "  FAIL  $name"
  fi
}

# The text of one "## Heading" section of a Markdown file.
section() {
  awk -v h="## $2" '$0 == h { on = 1; next } /^## / { on = 0 } on' "$1"
}

# The final reply of a turn.
reply() {
  jq -r .result "$OUT/$1.json"
}

finish() {
  echo "  $PASSED passed, $FAILED failed"
  [ "$FAILED" -eq 0 ]
}
