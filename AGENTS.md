# AGENTS.md

Rules for every AI agent working in this repo (Claude Code, Codex, Cursor and others). `CLAUDE.md` imports this file, so there is one copy of the rules.

## Project

Menopause weight MVP for Clarity Engine. Solo founder, non-expert developer, side project. Small scope always wins.

Current direction: a NZ$29 one-off GP appointment pack, pending a five-day pre-sale test. See `docs/decisions.md`. Do not build app code until the test passes and a plan exists in `docs/plans/`.

## Before you start

1. Read `docs/handoff.md` and the plan for the task in `docs/plans/`.
2. If there is no plan, write one first (see Model workflow).
3. State your plan in one paragraph before changing files.

## Language

- NZ English spelling, metric units.
- No em dashes. No emojis.
- Voice: "Clarity Engine" or "we" for the business, "I" (Brad) for the person.
- All front-facing copy gets a /human pass: specific, plain, never corporate or AI-sounding.

## Model workflow

- **Plan:** Fable writes a short plan in `docs/plans/YYYY-MM-DD-<slug>.md` before any build work. Sections: goal, files touched, acceptance criteria, risks, deviations.
- **Execute:** Sonnet by default. Opus only for hard logic or debugging. Follow the plan. Any deviation is written into the plan's Deviations section with the reason.
- **Check:** the `reviewer` agent (`.claude/agents/reviewer.md`, Fable) reviews the diff against the plan's acceptance criteria before anything is called done. In Codex, run the same checklist by hand.

Keep plans and reviews short. Fable costs the most per token; Sonnet does the bulk of the writing.

## Files

- Update `docs/handoff.md` at the end of every work session: state, what changed, next step, open questions.
- kebab-case file names. Date-stamp recurring outputs (YYYY-MM-DD).
- Never overwrite or delete a file without stating what and why. Deletions need Brad's explicit yes.
- One source of truth per topic:
  - research: `docs/research/`
  - sources for every health claim: `docs/research/sources.md`
  - decisions: `docs/decisions.md`
  - copy: `docs/copy/`
  - plans: `docs/plans/`

## Secrets

- No secrets in the repo. `.env`, `CLAUDE.local.md`, `.claude/settings.local.json` and `.claude/worktrees/` stay gitignored.
- If you find a credential anywhere, flag it immediately and do not copy it into any output.

## Build process

- Work on a branch, small commits, one PR per feature. Never commit to `main` directly.
- Add no dependency without stating why and the lighter alternative considered.

## Definition of done

All of these are required before reporting success:

1. Typecheck and lint pass.
2. Tests for any logic pass.
3. The app is run and the change is seen working (screenshot for UI).
4. Mobile width checked.
5. Accessibility basics checked: contrast, labels, keyboard.
6. Reviewer (Fable) passed against the plan's acceptance criteria.

If any step was skipped or failed, say so plainly with the output. Never report "done" on untested work.

## Health and claims (non-negotiable)

- General education and self-tracking only.
- No personalised treatment advice, dosing, hormone test interpretation, diagnosis, calorie targets or weight field.
- No supplement or prescriber affiliate links.
- Every health claim in copy needs a cited source in `docs/research/sources.md`. Mark anything unverified.
- Claims must meet the NZ Fair Trading Act (and Australian Consumer Law for any AU sales).
- No scores, symptom assessments or anything that suggests a diagnosis. This is where TGA (AU) and future Medsafe (NZ) software rules start to apply.

## Design

- High-end, restrained, typographic.
- No card soup, generic gradients, glassmorphism or template look.
- Icons only where they add meaning.

## Reporting

End each task with 3 to 5 lines: what was done, files changed, what needs Brad's review. Every recommendation names its main trade-off.
