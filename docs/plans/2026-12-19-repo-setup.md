# Plan: repo setup

Date: 2026-12-19
Status: done, pending Fable review

## Goal

Give the empty repo a lean structure so Claude Code and Codex read the same rules, quality checks run automatically, and research and decisions have one home each. No app code, no stack choice.

## Files touched

- `AGENTS.md`: project rules, the single source for both Claude Code and Codex
- `CLAUDE.md`: one line, `@AGENTS.md`
- `.claude/settings.json`: permissions and a PostToolUse hook
- `.claude/hooks/check.sh`: runs `typecheck` and `lint` npm scripts if they exist, otherwise exits quietly
- `.claude/agents/reviewer.md`: Fable reviewer for the check step
- `.gitignore`
- `README.md`
- `docs/handoff.md`, `docs/decisions.md`
- `docs/research/2026-12-19-research-summary.md`, `docs/research/sources.md`
- `docs/plans/` (this file), `docs/copy/` (placeholder)

## Acceptance criteria

1. `CLAUDE.md` imports `AGENTS.md` and holds nothing else.
2. `AGENTS.md` covers every rule in the project instructions: language, model workflow, files, build process, definition of done, health claims, design, reporting.
3. `.claude/settings.json` is valid JSON. The hook exits 0 on a repo with no `package.json`, and exits 2 with the error output when a check fails.
4. `.gitignore` covers `.env*`, `CLAUDE.local.md`, `.claude/settings.local.json`, `.claude/worktrees/`, `node_modules/`.
5. `docs/decisions.md` records the pivot to the NZ$29 GP appointment pack as pending the pre-sale test.
6. `docs/research/sources.md` lists every source from the research report and every unverified item.
7. No app code, no dependencies, no secrets.

## Risks

- The empty repo has no `main` branch, so a PR needs a base. Fix: a single empty root commit on `main`, then this branch on top.
- `model: fable` in the reviewer only works in Claude Code. Codex users run the review by hand against the same checklist.
- The hook does nothing until a stack adds `typecheck` and `lint` scripts. That is intended.

## Deviations

None.
