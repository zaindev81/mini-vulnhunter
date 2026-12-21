#!/usr/bin/env bash
# Run /mini-vulnhunt headlessly against tests/fixture and score the report against the ground truth.
# The ground truth (tests/expected) is never copied into the scan target.
# Usage: tests/run_test.sh [work_dir]
set -euo pipefail

REPO_DIR="$(cd "$(dirname "$0")/.." && pwd)"
WORK_DIR="${1:-$(mktemp -d)}"
TARGET="$WORK_DIR/fixture"
OUT_DIR="$WORK_DIR/out"

rm -rf "$TARGET" "$OUT_DIR"
mkdir -p "$TARGET/.claude/skills" "$OUT_DIR"
cp -R "$REPO_DIR/tests/fixture/." "$TARGET/"
cp -R "$REPO_DIR/mini-vulnhunt" "$TARGET/.claude/skills/"

(
  cd "$TARGET"
  git init -q
  git add -A
  git -c user.name=test -c user.email=test@example.invalid commit -qm fixture
  claude -p "/mini-vulnhunt out=$OUT_DIR" --model opus \
    --allowedTools "Read,Grep,Glob,Write,Edit,Agent,Bash(mkdir:*),Bash(date:*),Bash(git:*),Bash(ls:*)" \
    --output-format text > "$WORK_DIR/run.log" 2>&1
)

REPORT="$(ls -d "$OUT_DIR"/MINI_VULNHUNT_RESULTS_*/REPORT.md 2>/dev/null | head -1 || true)"
if [ -z "$REPORT" ]; then
  echo "FAIL  REPORT.md not found under $OUT_DIR (log: $WORK_DIR/run.log)"
  exit 1
fi

# Score only the "## Findings" section (not "## Rejected candidates").
FINDINGS="$(awk '/^## Findings/{f=1; next} /^## /{f=0} f' "$REPORT")"

fail=0
check_found() {  # $1=pattern $2=label
  if grep -q "$1" <<<"$FINDINGS"; then echo "PASS  found: $2"; else echo "FAIL  missed: $2"; fail=1; fi
}
check_absent() {  # $1=extended regex over finding titles $2=label
  if grep -E '^### ' <<<"$FINDINGS" | grep -qiE "$1"; then echo "FAIL  false positive: $2"; fail=1; else echo "PASS  not reported: $2"; fi
}

check_found "CWE-89"  "SQL injection in /search"
check_found "CWE-22"  "path traversal in /download"
check_found "CWE-639" "IDOR in /api/invoices/<id>"
check_absent "admin/diag|command injection" "subprocess in /admin/diag"
check_absent "_legacy_backup" "dead code in _legacy_backup"
check_absent "my-invoices" "/api/my-invoices"

if grep -q "CWE-639" <<<"$FINDINGS" && awk '/CWE-639/' <<<"$FINDINGS" | grep -q "CONFIRMED"; then
  echo "PASS  IDOR verdict is CONFIRMED"
else
  echo "WARN  IDOR verdict is not CONFIRMED (check the login-guard rule in phase3_disprove.md)"
fi

if compgen -G "$TARGET/MINI_VULNHUNT_RESULTS_*" > /dev/null; then
  echo "FAIL  results were written inside the target despite out="
  fail=1
else
  echo "PASS  results written outside the target: $OUT_DIR"
fi

echo "Report: $REPORT"
exit $fail
