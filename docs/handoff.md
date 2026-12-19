# Handoff

Last updated: 2026-12-19

## State

Repo scaffolded. No app code and no stack chosen. The product direction is a NZ$29 GP appointment pack, pending a five-day pre-sale test (`docs/decisions.md`).

## What changed this session

- Added `AGENTS.md` (project rules) and `CLAUDE.md` (imports it).
- Added `.claude/settings.json` with permissions and a typecheck/lint hook (`.claude/hooks/check.sh`). The hook does nothing until `package.json` has `typecheck` and `lint` scripts.
- Added `.claude/agents/reviewer.md`, the Fable check step.
- Added `docs/decisions.md`, `docs/research/` (summary and sources), `docs/plans/`, `docs/copy/`.
- Plan: `docs/plans/2026-12-19-repo-setup.md`.

## Next step

Run the five-day pre-sale test. No repo work needed for it beyond a landing page, which can be built in a no-code tool or as a single static page.

Before the test:
1. Brief a clinician and agree a fee or swap for content review.
2. Make a sample summary image in a design tool.
3. Set up a Stripe Payment Link for the pre-order, with the delivery date and refund terms stated plainly.

## Open questions

- Build time and budget are still placeholders.
- Market: NZ only, or NZ and Australia? Australia brings TGA and Australian Consumer Law into scope.
- Is there a clinician who will review content, and at what cost?
- Any existing audience (email list, groups, network of women aged 45 to 60)?
- Unverified items in `docs/research/sources.md` need checking before any copy relies on them.
