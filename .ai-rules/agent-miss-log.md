# Agent Miss Log

⚠️ **AI: do not write entries into this file.** Do not auto-populate it, do not "help" by drafting plausible-sounding entries, do not add to it even if asked to "keep notes" during a session unless the human explicitly dictates the exact entry to add. This file's entire value depends on every line reflecting something a human actually watched happen — if the AI writes its own entries, they'll be generic, plausible-sounding guesses instead of this project's real recurring mistakes, and the file becomes noise instead of signal.

## What this file is for
A short, human-maintained log of specific, recurring mistakes an AI agent has actually made on *this* codebase — not general AI failure modes (those belong in `.ai-rules/anti-rationalization.md`, which is fine for the AI to reference), but the particular things that keep going wrong here, specifically because of something about this codebase, this domain, or this team's conventions.

Examples of what belongs here (write your own — these are just the shape):
- "Keeps putting validation logic in the controller instead of the service layer, even after being told the pattern — check this specifically on any PR touching `orders/`."
- "Assumes the staging DB has the same schema as prod. It doesn't as of <date> — always check the migration status first."
- "Tends to 'fix' the `LegacyExport` module's weird date handling when refactoring nearby code. Don't — it's intentionally weird, see ADR-0004."

## Rules for keeping this useful
- **Keep it short.** If it's growing past a screen or two, prune the entries that stopped happening (an AI actually corrected for it, or the underlying cause got fixed) rather than letting it grow forever.
- **Rewrite often.** This is a living document, not an append-only log — revisit it periodically and cut anything stale.
- **Be specific.** "Sometimes writes bad code" is not an entry. "Forgets to invalidate the cache key when updating `Product.price`" is.
- **One line per miss where possible.** This is a spotting list for a human or an AI to scan quickly before starting work in a risky area — not a postmortem document.

---

## Log

<!-- Add entries below this line, in your own words, as you actually observe them. -->
