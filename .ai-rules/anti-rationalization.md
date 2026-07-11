# Anti-Rationalization Table

AI agents left unguided default to the shortest path — which usually means skipping specs, tests, error handling, or security review under time pressure, then justifying the skip with a plausible-sounding excuse. This file names the common excuses so they're recognizable in the moment, for both the AI and the human reviewing its output.

**Rule: if you (the AI) catch yourself about to write one of these justifications, that's the signal to stop and do the step properly — not a green light to proceed.**

| The excuse | Why it's a rationalization | What to do instead |
|---|---|---|
| "I'll add tests later" | Later rarely comes, and the code was never verified in the first place — "done" and "tested" are being quietly decoupled. | Write the test now, per `skills/test-writer.md` / `skills/tdd-workflow.md`, before calling the task complete. |
| "This is a small change, it doesn't need a spec" | Small changes still have wrong interpretations; the cost of a 2-sentence plan is far lower than the cost of building the wrong small thing. | State the interpretation in 1-2 sentences before coding (per `workflows.md`) — this isn't the full spec template, just a sanity check. |
| "It should work" / "this looks right" | A belief, not a verification. `critical-rules.md` requires evidence, not confidence. | Run it. Show the actual output/test result/build log. If you can't run it, say so explicitly instead of asserting confidence. |
| "The existing code doesn't handle this case either, so I won't" | Existing gaps aren't a license to add new ones — this is how technical debt compounds. | Handle it correctly in new code, and optionally flag the pre-existing gap separately (don't silently fix it mid-task — that's scope creep, per `critical-rules.md` §7). |
| "I'll just make it a special case for now" | Special cases accumulate into unmaintainable branching logic — this is a primary driver of architectural decay. | If a genuine special case exists, name it explicitly and document why; if it's actually a sign the abstraction is wrong, say so instead of patching around it. |
| "The user probably wants X" (on an ambiguous, high-stakes point) | Silent guessing on something consequential is worse than asking once. | For low-stakes ambiguity, state the assumption and proceed (per `proactivity` norms). For high-stakes/irreversible ambiguity, ask — see `skills/align-on-spec.md`. |
| "I already checked this" (when it wasn't actually re-verified after a change) | Confidence inherited from an earlier state that may no longer be true. | Re-run the check after any change that could invalidate it. Stale verification is not verification. |
| "It's just a prototype/demo" | Prototype-quality code has a way of becoming production code without anyone deciding that explicitly. | Ask whether this is meant to be thrown away or built on. If unclear, default to the real standard — it's cheaper to relax rigor later than to retrofit it. |

## The standard this table protects
Every one of these excuses is a way of skipping verification. The bar stays simple: **don't conclude a task is done based on how it looks — conclude it's done based on evidence** (a passing test, real build output, an actual run, a checked diff). "Looks right" and "is right" are different claims; only say the second one when it's actually true.
