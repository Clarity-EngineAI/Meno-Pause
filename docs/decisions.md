# Decisions

One entry per decision, newest first. Each entry: date, decision, why, main trade-off, status.

## 2026-12-19: Pivot from free tracker to a NZ$29 GP appointment pack

**Status:** pending the five-day pre-sale test. Nothing gets built until it passes.

**Decision:** drop the free weekly tracker as the MVP. Test a one-off paid pack instead: a 15-minute guided intake that produces a one-page summary to take to a GP, with a clinician-reviewed question list. NZ$29 / A$29. A free question list (email required) sits in front of it.

**Why:**
- The tracker has no revenue path and already exists. Vitalia sells a local-only, no-account strength app in Australia at A$14.99 a month and shows little sign of demand.
- The pack attaches to one moment with real stakes (the appointment), can be built in about three part-time weeks with no backend or accounts, and the pitch fits in one line.

**Main trade-off:** one-off revenue at a low price means no recurring income and no budget for paid ads. If one sale costs more than about NZ$15 in ads, ads lose money, so growth has to come through a clinician and women who already have an audience.

**Test and stop rule:** 5-day pre-sale, about NZ$150 of Meta ads plus community posts, 300+ visitors.
- 10 or more paid from strangers, or 2%+ conversion: build it.
- 3 to 9: change the pitch or price once and rerun.
- Fewer than 3: stop, or test the strength cohort instead.
- Sales to friends do not count. Refund everyone promptly if stopping.

**Source:** `docs/research/2026-12-19-research-summary.md`

## 2026-12-19: Lean repo structure

**Status:** adopted.

**Decision:** `AGENTS.md` holds the rules; `CLAUDE.md` imports it so Claude Code and Codex share one file. One reviewer agent on Fable. One hook for typecheck and lint. No `rules/`, `skills/` or `.mcp.json` until a real need shows up.

**Main trade-off:** fewer guardrails up front. Each extra config file is more context to maintain, so add them only when a repeated problem justifies it.

**No stack chosen yet.** The research suggests Astro, static pages, localStorage, Stripe Payment Link and Cloudflare Pages. That choice waits for a plan after the pre-sale test.
