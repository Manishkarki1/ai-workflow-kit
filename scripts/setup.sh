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

mkdir -p "$TARGET/.ai-rules/stacks" "$TARGET/skills" "$TARGET/templates" "$TARGET/scripts" "$TARGET/.cursor/rules" "$TARGET/.github/workflows" "$TARGET/docs"

cp -n "$SRC_DIR"/docs/*.md "$TARGET/docs/" 2>/dev/null || true
cp -n "$SRC_DIR"/.ai-rules/*.md "$TARGET/.ai-rules/" 2>/dev/null || true
cp -n "$SRC_DIR"/.ai-rules/stacks/*.md "$TARGET/.ai-rules/stacks/" 2>/dev/null || true
cp -n "$SRC_DIR"/skills/*.md "$TARGET/skills/" 2>/dev/null || true
cp -n "$SRC_DIR"/templates/*.md "$TARGET/templates/" 2>/dev/null || true
cp -n "$SRC_DIR"/scripts/*.sh "$TARGET/scripts/" 2>/dev/null || true
cp -n "$SRC_DIR"/.cursor/rules/*.mdc "$TARGET/.cursor/rules/" 2>/dev/null || true
cp -n "$SRC_DIR"/.github/copilot-instructions.md "$TARGET/.github/" 2>/dev/null || true
cp -n "$SRC_DIR"/.github/workflows/ai-rules-check.yml "$TARGET/.github/workflows/" 2>/dev/null || true
cp -n "$SRC_DIR"/CLAUDE.md "$TARGET/" 2>/dev/null || true
cp -n "$SRC_DIR"/AGENTS.md "$TARGET/" 2>/dev/null || true
cp -n "$SRC_DIR"/templates/context-template.md "$TARGET/CONTEXT.md" 2>/dev/null || true

chmod +x "$TARGET/scripts/"*.sh

echo ""
echo "Done. Existing files were NOT overwritten (cp -n)."
echo "Next steps:"
echo "  1. In coding-standards.md, point at the matching file(s) in .ai-rules/stacks/ (flutter/react/nextjs/nodejs/ai-agent-system)"
echo "     — those come pre-filled with proven architecture standards, so most <TODO>s in coding-standards.md"
echo "     itself are now just project-specific overrides, not the whole standard."
echo "  2. Fill in the remaining <TODO> sections in project-architecture.md"
echo "  3. Fill in CONTEXT.md (at the project root) as domain terms come up — it doesn't need to be complete on day one"
echo "  4. Commit .ai-rules/, skills/, templates/, CLAUDE.md, AGENTS.md, CONTEXT.md"
echo "  5. Run scripts/check-rules.sh to verify nothing is missing"
