# Workflows

## The core loop: Define → Plan → Build → Verify → Review → Ship

This is the same Plan → Implement → Test → Review loop this kit has always used, split slightly finer so each phase has a clear exit criterion and a matching skill. Don't treat this as extra ceremony — for a small task, most phases take one sentence. The point is that each phase happens, not that each phase is long.

| Phase | Exit criterion | Matching skill/template |
|---|---|---|
| **Define** | The request is understood and, for anything non-trivial, aligned with the user on ambiguous points | `skills/align-on-spec.md` |
| **Plan** | A spec exists (however short) and an ordered checklist of small steps | `skills/spec-generator.md`, `templates/spec-template.md` |
| **Build** | Code written in small, scoped chunks, one checklist step at a time | `skills/tdd-workflow.md` where feasible |
| **Verify** | Real evidence the code works — tests actually run, output actually shown | `critical-rules.md` §9, `skills/test-writer.md` |
| **Review** | Self-review + (for anything security/architecture-sensitive) a persona-based pass | `skills/code-reviewer.md`, `skills/security-auditor.md` |
| **Ship** | Branch/commit/PR opened with real evidence attached; merge happens only with explicit human go-ahead | `skills/ship-pr.md`, `templates/pr-template.md` |

### 0. Define
- Restate the task in your own words in 1-3 sentences before planning, so misunderstandings surface immediately.
- For anything with real ambiguity or stakes (unclear requirements, multiple reasonable interpretations, irreversible consequences), use `skills/align-on-spec.md` to resolve the open branches before writing a spec — don't silently pick an interpretation on a high-stakes point.
- For everything else, state your interpretation/assumption and proceed — asking is for genuine ambiguity, not a substitute for judgment on straightforward requests.

### 1. Plan
- For anything non-trivial, write or update a spec using `templates/spec-template.md` (`skills/spec-generator.md`).
- Break the work into an ordered checklist of small steps. Share the checklist before starting if the task spans multiple files or >~30 min of work.
- Identify the riskiest part of the task up front (the part most likely to be wrong or to break something else) and call it out.
- Check `.ai-rules/stacks/` for the relevant stack standard and follow its folder structure/patterns by default — don't ask where things go if the stack file already answers it.

### 2. Build
- Work through the checklist in order, one step at a time.
- Where feasible, follow `skills/tdd-workflow.md` (write the failing test, then the minimal code to pass it, then refactor) — this gives a running feedback loop instead of writing a large chunk of untested code and hoping.
- After each meaningful step, briefly state what changed and why.
- If reality diverges from the plan mid-implementation (an assumption turns out false, a dependency doesn't support something), stop, say so, and re-plan that step rather than forcing it.
- Keep diffs minimal and scoped to the current step.
- Respect feature boundaries: don't import another feature's internals directly (see the relevant `.ai-rules/stacks/` file) — if shared code is genuinely needed, elevate it to `shared/`/`core/` instead of reaching across the boundary.
- For large tool outputs (logs, big files, verbose responses) or long multi-step work, follow `skills/context-hygiene.md` — file large outputs and extract what's needed rather than dumping everything into context, and keep research/exploration separate from implementation.

### 3. Verify
- Run existing tests before declaring anything done.
- Add new tests per `critical-rules.md` §5 and `skills/test-writer.md`.
- For UI changes, describe (or run, if tooling allows) a manual verification path: what to click, what should happen.
- Never claim "this works" without having actually run it — see `critical-rules.md` §9 and `.ai-rules/anti-rationalization.md`.

### 4. Review
- Self-review the diff before presenting it: does it match the spec, does it follow `coding-standards.md` and the relevant stack file, did it avoid scope creep (`critical-rules.md` §7)?
- For security-sensitive changes (auth, payments, data access, external input), run `skills/security-auditor.md` as an explicit second pass, not folded into the general review.
- Summarize the change for a human reviewer: what changed, why, what to pay special attention to, what wasn't done/is out of scope.

### 5. Ship
- Follow `skills/ship-pr.md` for the actual mechanics: branch naming, commit conventions, pushing, opening the PR, checking CI, and the review-comment loop.
- Use `templates/pr-template.md` for the PR description content.
- Note any follow-ups or deliberately out-of-scope items so they don't get lost.
- **Merging is not part of "shipping" autonomously** — opening a PR is safe to do without asking; merging it (or deploying after) requires explicit human confirmation every time, per `critical-rules.md` §6, regardless of how routine the change feels.

## Model selection (if the tooling lets you choose)
Match model tier to task complexity — don't default to the most capable/expensive model for every step. As a rough principle: reserve the strongest reasoning model for planning, architecture decisions, and anything genuinely ambiguous; use a mid-tier model for routine implementation; use the fastest/cheapest model for trivial, well-specified, mechanical tasks (simple refactors, boilerplate, formatting fixes). Treat this as a principle, not a fixed rule with specific model names or cost figures baked in — those change often enough that a hardcoded number here would go stale; check current options/pricing at the time, don't rely on a number this file might have stated a year ago.

## Standard commands
> Fill in per-project so the AI runs the right thing instead of guessing.

| Purpose | Command |
|---|---|
| Install deps | `<TODO>` |
| Run dev server | `<TODO>` |
| Run all tests | `<TODO>` |
| Run one test file | `<TODO>` |
| Lint | `<TODO>` |
| Format | `<TODO>` |
| Type-check | `<TODO>` |
| Build | `<TODO>` |
| DB migration | `<TODO>` |

## When starting work in a new/unfamiliar repo
1. Read `.ai-rules/project-architecture.md` and any `README.md`.
2. Skim the directory structure; don't assume — check where similar features already live.
3. Find one existing example of the pattern you're about to add to (a similar component, endpoint, service) and match its shape.
4. Check for existing tests of the area you're touching before writing new ones, to avoid duplicating coverage or missing existing conventions.

## Periodic maintenance (not per-task — run occasionally)
Fast AI-assisted development accelerates architectural decay as much as it accelerates features, since code can be written faster than it's thoughtfully placed. Run `skills/architecture-health-check.md` periodically (e.g. monthly, or when a feature starts feeling harder to change than it should) to catch feature-boundary violations, growing "god files," and duplicated logic before they compound.

## When stuck or blocked
- State clearly what's blocking progress (missing credential, ambiguous spec, failing test you can't explain, conflicting requirement).
- Propose 1-2 concrete ways to unblock, don't just report the problem.
- Don't paper over a blocker by silently changing scope or faking a passing state.
