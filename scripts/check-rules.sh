#!/usr/bin/env bash
# CI / pre-commit check: verifies the .ai-rules/ set is present, non-empty,
# and that TODO placeholders have been addressed before merging to main.
# Usage: ./scripts/check-rules.sh [--allow-todos]
set -uo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ALLOW_TODOS=false
[ "${1:-}" == "--allow-todos" ] && ALLOW_TODOS=true

REQUIRED_FILES=(
  ".ai-rules/role-definition.md"
  ".ai-rules/critical-rules.md"
  ".ai-rules/coding-standards.md"
  ".ai-rules/project-architecture.md"
  ".ai-rules/workflows.md"
  ".ai-rules/quality-assurance.md"
  ".ai-rules/anti-rationalization.md"
  "CLAUDE.md"
  "AGENTS.md"
)

FAIL=0

echo "== Checking required files exist =="
for f in "${REQUIRED_FILES[@]}"; do
  if [ ! -f "$ROOT/$f" ]; then
    echo "MISSING: $f"
    FAIL=1
  else
    if [ ! -s "$ROOT/$f" ]; then
      echo "EMPTY: $f"
      FAIL=1
    fi
  fi
done

if [ "$ALLOW_TODOS" == false ]; then
  echo ""
  echo "== Checking for unresolved <TODO> in core rule files =="
  TODO_HITS=$(grep -rn "<TODO" "$ROOT/.ai-rules" "$ROOT/CLAUDE.md" "$ROOT/AGENTS.md" 2>/dev/null || true)
  if [ -n "$TODO_HITS" ]; then
    echo "$TODO_HITS"
    echo ""
    echo "Unresolved <TODO> placeholders found above. Fill these in for this project,"
    echo "or re-run with --allow-todos to skip this check (not recommended for main)."
    FAIL=1
  fi
fi

echo ""
if [ "$FAIL" -eq 0 ]; then
  echo "PASS: AI rules set looks complete."
else
  echo "FAIL: see issues above."
fi
exit $FAIL
