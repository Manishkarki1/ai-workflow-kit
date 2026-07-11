# Skill: Align on Spec (Alignment Interview)

**Use when:** a request has real ambiguity or stakes — multiple reasonable interpretations, an unclear domain concept, or consequences that are expensive to undo. This is a **user-invoked or high-stakes-triggered** skill, not something to run on every request — most requests should just get a stated assumption and a straight answer (see `proactivity` norms). This skill is for when guessing wrong would be genuinely costly.

## Goal
Resolve every open branch of the decision tree *before* a spec is written, not during implementation — the expensive time to discover a misunderstanding is after code exists, not before.

## When to actually invoke this
- The request touches money, data deletion, security/auth, or an irreversible migration.
- The domain concept itself is ambiguous (e.g. "cancel" a subscription — immediately, or at period end? refund or not?).
- Multiple valid architectural approaches exist with real tradeoffs and no clear default.
- The user's phrasing suggests they haven't fully decided either ("something like...", "maybe we could...").

Skip this for anything where a sensible default is obvious and low-stakes — defaulting to interviewing on every request is its own failure mode (it's slow and treats the user as an obstacle, not a collaborator).

## Steps
1. Restate the request, then list every point that's genuinely ambiguous or consequential — not a general "any questions?" but specific, named branches ("when a user cancels mid-cycle: (a) refund prorated, (b) no refund, (c) credit toward next cycle — which one?").
2. Ask about the branches that matter most first. Use `ask_user_input_v0`-style targeted questions (or, in plain chat, a short numbered list) rather than one giant open-ended question.
3. For each answer, check whether it implies a follow-up decision, and ask that too, rather than discovering it three questions later.
4. Once every open branch is resolved, summarize the resolved decisions back in one place — this becomes the input to `skills/spec-generator.md`.
5. Don't re-litigate a resolved point later without new information — that undermines the purpose of doing this up front.

## What this is not
- Not a script of "gotcha" questions to make the user look under-prepared.
- Not a substitute for the user's own domain expertise — if they say "just do X," and X is coherent, proceed; this skill is for resolving genuine ambiguity, not overriding a clear decision.
- Not needed for small, reversible, low-stakes changes — see `critical-rules.md` for what counts as high-stakes.
