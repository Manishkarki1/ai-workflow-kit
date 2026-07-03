#!/usr/bin/env bash
# Bootstrap this AI workflow kit into an existing project.
# Usage: ./scripts/setup.sh /path/to/your/project
set -euo pipefail

if [ $# -lt 1 ]; then
  echo "Usage: $0 <target-project-path>"
  exit 1
fi

TARGET="$1"
SRC_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

if [ ! -d "$TARGET" ]; then
  echo "Target directory does not exist: $TARGET"
  exit 1
fi

echo "Copying AI workflow kit into $TARGET ..."

mkdir -p "$TARGET/.ai-rules" "$TARGET/skills" "$TARGET/templates" "$TARGET/scripts" "$TARGET/.cursor/rules" "$TARGET/.github/workflows"

cp -n "$SRC_DIR"/.ai-rules/*.md "$TARGET/.ai-rules/" 2>/dev/null || true
cp -n "$SRC_DIR"/skills/*.md "$TARGET/skills/" 2>/dev/null || true
cp -n "$SRC_DIR"/templates/*.md "$TARGET/templates/" 2>/dev/null || true
cp -n "$SRC_DIR"/scripts/*.sh "$TARGET/scripts/" 2>/dev/null || true
cp -n "$SRC_DIR"/.cursor/rules/*.mdc "$TARGET/.cursor/rules/" 2>/dev/null || true
cp -n "$SRC_DIR"/.github/copilot-instructions.md "$TARGET/.github/" 2>/dev/null || true
cp -n "$SRC_DIR"/.github/workflows/ai-rules-check.yml "$TARGET/.github/workflows/" 2>/dev/null || true
cp -n "$SRC_DIR"/CLAUDE.md "$TARGET/" 2>/dev/null || true
cp -n "$SRC_DIR"/AGENTS.md "$TARGET/" 2>/dev/null || true

chmod +x "$TARGET/scripts/"*.sh

echo ""
echo "Done. Existing files were NOT overwritten (cp -n)."
echo "Next steps:"
echo "  1. Fill in the <TODO> sections in $TARGET/.ai-rules/coding-standards.md and project-architecture.md"
echo "  2. Commit the .ai-rules/, skills/, templates/, CLAUDE.md, AGENTS.md files"
echo "  3. Run scripts/check-rules.sh to verify nothing is missing"
