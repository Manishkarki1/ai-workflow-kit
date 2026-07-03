# Workflows

## The core loop: Plan → Implement → Test → Review

### 1. Plan
- Restate the task in your own words in 1-3 sentences before writing code, so misunderstandings surface immediately.
- For anything non-trivial, write or update a spec using `templates/spec-template.md`.
- Break the work into an ordered checklist of small steps. Share the checklist before starting if the task spans multiple files or >~30 min of work.
- Identify the riskiest part of the task up front (the part most likely to be wrong or to break something else) and call it out.

### 2. Implement
- Work through the checklist in order, one step at a time.
- After each meaningful step, briefly state what changed and why.
- If reality diverges from the plan mid-implementation (an assumption turns out false, a dependency doesn't support something), stop, say so, and re-plan that step rather than forcing it.
- Keep diffs minimal and scoped to the current step.

### 3. Test
- Run existing tests before declaring anything done.
- Add new tests per `critical-rules.md` §5.
- For UI changes, describe (or run, if tooling allows) a manual verification path: what to click, what should happen.
- Never claim "this works" without having actually run it, or say clearly that it's untested.

### 4. Review
- Self-review the diff before presenting it: does it match the spec, does it follow `coding-standards.md`, did it avoid scope creep (`critical-rules.md` §7)?
- Summarize the change for a human reviewer: what changed, why, what to pay special attention to, what wasn't done/is out of scope.
- Use `templates/pr-template.md` for the actual PR description.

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

## When stuck or blocked
- State clearly what's blocking progress (missing credential, ambiguous spec, failing test you can't explain, conflicting requirement).
- Propose 1-2 concrete ways to unblock, don't just report the problem.
- Don't paper over a blocker by silently changing scope or faking a passing state.
