# Skill: Context Hygiene

**Use when:** working with large tool outputs (logs, terminal dumps, big files, verbose API responses), or when a task naturally spans multiple distinct phases (research → plan → implement) that don't all need to see each other's full raw history.

## Why this exists
Context is not free, and it's not just a cost problem — a window full of stale exploration, half-relevant terminal output, and abandoned dead-ends actively degrades output quality, not just token spend. The fix isn't "remember less," it's "keep the signal, discard the noise, deliberately."

## 1. Don't dump large outputs into the working context — file it, then extract
If a command, log, API response, or search result is large:
- Write the raw output to a file rather than pasting/echoing all of it into the conversation/context.
- Extract only the specific lines/fields actually needed (`grep`, a targeted `view` line range, a small parsing script) rather than reading the whole file back in.
- If you don't yet know what you're looking for, do a first narrow pass (grep for an error string, a status code, a specific key) before considering reading the full file — reading everything "just in case" defeats the purpose.

This applies whether "context" means an LLM's context window or a human teammate's attention in a PR description — the same discipline (signal over noise) serves both.

## 2. Isolate phases — don't drag research/exploration into implementation
- Research/exploration (reading unfamiliar code, trying approaches, dead ends) belongs in its own working session. Its *output* is a clean artifact — a spec (`templates/spec-template.md`), a decision (`templates/adr-template.md`), or a short checklist — not the raw transcript of how you got there.
- When starting `Build` (per `workflows.md`), prefer starting from that clean artifact in a fresh context rather than continuing in a window still full of exploration and abandoned approaches. A fresh window that reads a good spec produces more focused output than a long window that has to mentally discard its own dead ends.
- This is why `skills/spec-generator.md` and `templates/spec-template.md` exist as a formal handoff point — treat the spec as the interface between "figuring out what to build" and "building it," the same way `.ai-rules/stacks/*.md` treat a feature's public export as the interface between features.

## 3. Compress long-running work into a curated summary, not an ever-growing log
For tasks that span many steps (a long debugging session, a multi-stage agent pipeline run per `stacks/ai-agent-system.md`), periodically stop and compress:
- Summarize what's been learned/decided so far into a short, curated block (what's confirmed true, what's ruled out, what's still open).
- Let the detailed raw step-by-step history be dropped from active working context once it's been distilled — the summary is what carries forward, not the full log.
- Don't let this compression step silently lose a decision that hasn't been captured anywhere else — if something material was learned, it goes in the summary before the raw detail is dropped, not after.

## What NOT to do
- Don't compress or discard context that contains an unresolved decision or an open risk — compress the resolved parts, keep the open parts visible until they're actually resolved.
- Don't treat this skill as license to skip showing evidence (`critical-rules.md` §9) — extracting the relevant 5 lines from a 2,000-line test run is good hygiene; silently not running the test because "the output would be too long" is not.
