#!/usr/bin/env bash
# Because CLAUDE.md / AGENTS.md / .cursor/rules / copilot-instructions.md are
# thin *pointers* into .ai-rules/ (not copies), there's nothing to "merge" —
# but this script guards against silent drift: it fingerprints .ai-rules/ and
# warns if the bridge files haven't been touched since a meaningful rules change.
# Usage: ./scripts/sync-rules.sh [--update]
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
HASH_FILE="$ROOT/.ai-rules/.rules.sha256"
UPDATE=false
[ "${1:-}" == "--update" ] && UPDATE=true

CURRENT_HASH=$(cat "$ROOT"/.ai-rules/*.md 2>/dev/null | sha256sum | cut -d' ' -f1)

if [ "$UPDATE" == true ]; then
  echo "$CURRENT_HASH" > "$HASH_FILE"
  echo "Updated fingerprint: $CURRENT_HASH"
  exit 0
fi

if [ ! -f "$HASH_FILE" ]; then
  echo "No fingerprint on record yet. Run: ./scripts/sync-rules.sh --update"
  exit 1
fi

STORED_HASH=$(cat "$HASH_FILE")

if [ "$CURRENT_HASH" != "$STORED_HASH" ]; then
  echo "NOTICE: .ai-rules/ content has changed since the last recorded sync."
  echo "  - Re-read CLAUDE.md / AGENTS.md / .cursor/rules / .github/copilot-instructions.md"
  echo "    to confirm they still point at the right sections (they shouldn't need edits"
  echo "    unless you renamed/removed a .ai-rules file, but double-check)."
  echo "  - Then run: ./scripts/sync-rules.sh --update"
  exit 1
else
  echo "OK: .ai-rules/ matches last recorded sync."
fi
