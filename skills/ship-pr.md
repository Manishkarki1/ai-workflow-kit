# Skill: Ship — Branch, Commit, PR, and Review Loop

**Use when:** a task is verified and reviewed (per `workflows.md` phases 3-4) and it's time to actually get it into the shared repo — not just write a PR description, but do the git/PR mechanics themselves where the environment allows running commands.

## Before anything in this skill
Confirm phases 0-4 of `workflows.md` are actually done: spec/plan exists, code is built, tests were run with real evidence (`critical-rules.md` §9), and a self/persona review happened. Shipping isn't a phase that compensates for skipping the earlier ones.

## What's safe to do without asking vs. what needs explicit confirmation
This distinction matters and is easy to blur once "shipping" starts feeling automatic:

| Action | Confirmation needed? |
|---|---|
| Creating a new branch | No — reversible, low-risk |
| Committing to that branch | No |
| Pushing that branch to remote | No, as long as it's a new feature branch, not an existing shared branch being force-pushed |
| Opening a PR | No — a PR is a proposal, not a change to shared state |
| Responding to review comments with new commits | No |
| **Merging the PR** | **Yes** — see `critical-rules.md` §6. Merging changes the shared branch (often `main`) that others build on. |
| **Force-pushing an existing shared branch, rewriting history** | **Yes** — always, regardless of how minor the rewrite seems |
| **Deploying after merge** | **Yes**, unless the project has an explicit auto-deploy pipeline the human has already approved as the standing process |

If the tooling in use doesn't distinguish "propose" from "land," ask before doing anything that would leave `main` (or whatever the trunk branch is called) in a different state than a human explicitly approved.

## Steps

1. **Branch.** Create a new branch following `coding-standards.md`'s branch naming convention (fill that in per-project; a common default is `feature/<ticket-or-slug>`, `fix/<ticket-or-slug>`). Don't commit directly to the trunk branch.

2. **Commit.** Follow `coding-standards.md`'s commit convention (commonly Conventional Commits: `feat:`, `fix:`, `chore:`, `refactor:`, `test:`, `docs:`). One logical change per commit — don't mix an unrelated formatting pass into a logic commit. Write the commit message to explain *why*, not just *what*, when the "why" isn't obvious from the diff alone.

3. **Push.** Push the branch to the remote.

4. **Open the PR.** Use `templates/pr-template.md` to write the description — What/Why/How/How to test/Checklist/Out of scope. If a CLI is available (e.g. `gh pr create --title "..." --body-file ...`), use it directly rather than describing what the person should type. Link the spec (`templates/spec-template.md` output) and any relevant ADR (`templates/adr-template.md`) instead of re-explaining decisions already documented there.

5. **Let CI run, and actually check it** — don't claim the PR is ready before confirming CI status (e.g. `gh pr checks`), per `critical-rules.md` §9 (evidence, not assumption). If CI fails, treat that as new information: diagnose and fix, don't just re-push and hope.

6. **Review-comment loop.** When a human reviewer leaves comments:
   - Address each one with a real change or a stated reason for not changing it — don't silently ignore a comment or mark it resolved without either fixing it or explaining the disagreement.
   - Push follow-up commits rather than force-pushing/rewriting history on a branch others may have already pulled or commented against specific commits on, unless the team's convention is explicitly to squash-and-force-push during review (state that convention in `coding-standards.md` if so).
   - Re-verify after addressing feedback — a fix for a review comment still needs the same evidence standard as the original change (`critical-rules.md` §9). Don't assume a one-line fix is correct without re-running the relevant check.

7. **Merge — with explicit human go-ahead.** State clearly that the PR is ready to merge and what merge strategy applies (squash/rebase/merge-commit, per `coding-standards.md`), then wait for confirmation before merging, per `critical-rules.md` §6. This applies even if every earlier step in this skill was done autonomously — the merge itself is the irreversible-relative-to-shared-state action.

8. **Post-merge cleanup.** Delete the merged branch (local and remote) if that's the project's convention. Note any follow-ups from the "out of scope" section of the PR as new tracked items rather than letting them evaporate.

## Common anti-patterns to avoid
- Treating "I opened a PR" as equivalent to "the task is done" — it's proposed, not landed, and not yet reviewed.
- Squashing/force-pushing a branch a reviewer has already left commit-specific comments on, silently invalidating their review context.
- Merging because CI passed, without confirming a human actually wants this merged now (CI passing is a necessary condition, not the same as approval).
- Writing a PR description that just restates the diff instead of explaining what a reviewer actually needs: why, how to test, what to scrutinize.
