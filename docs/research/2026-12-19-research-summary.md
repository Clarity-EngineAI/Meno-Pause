# Research summary: 2026-12-19

Condensed from the report "Menopause weight MVP: research review and recommendation" (Claude Doc, 19 December 2026). Full source list and unverified items: `sources.md`.

## Bottom line

Drop the free weekly tracker. Test a one-off paid GP appointment pack at NZ$29 / A$29: a 15-minute guided intake that produces a one-page summary of body changes, symptoms and questions, with a clinician-reviewed question bank. Run a five-day pre-sale before building. If fewer than 3 strangers pay, stop.

**Main trade-off:** no recurring revenue and no room for paid ads at this price. Growth depends on a clinician and partners with existing audiences.

## What the research found

- **The tracker concept is taken.** Vitalia (AU App Store) is local-only, no account, strength-focused, A$14.99 a month, and has too few ratings to show a score. That suggests weak pull, not open space.
- **Australia is crowded and cheap.** 12WBT, XALI, Sweat, Vitalia and StrongEra sell menopause exercise or eating programmes for about A$8 to A$15 a week.
- **Free GP reports exist.** Balance and MenoPro both make doctor summaries for free. A paid pack has to be clearly better, not just available.
- **Noom pricing was misread earlier.** US$29 to US$39 a month is the GLP-1 membership. Core works out at about US$17 to US$42 a month.
- **NZ regulation is years away.** The Medical Products Bill is expected to be introduced in 2026 (no first reading found, unverified). The July 2026 Regulatory Impact Statement targets go-live in late 2030. Software is defined by medical function (diagnosis, treatment, prevention, monitoring or alleviating disease).
- **Australia: TGA wellness exclusion.** General health and wellness software for consumers is excluded if every function meets the criteria. Separate exclusions cover self-management, patient surveys and health records. Australian Consumer Law applies to claims.

## Problems scored (Pay, Build, Market, each out of 5)

| Problem | Total /15 | Note |
|---|---|---|
| Dismissive GP visits | 13 | Only problem strong on all three axes |
| Scale misleads | 10 | Best hook, weak product. Use as the message |
| No peer accountability | 10 | Needs a host and ongoing time |
| Protein shortfall | 9 | Close to nutrition advice |
| Hot flush triggers | 9 | Off-topic for weight, tracked free elsewhere |
| Starting strength training | 8 | Paid but crowded, needs a coach |
| Conflicting information | 8 | Expected free, heavy review load |
| Evening cravings | 8 | Disordered-eating risk |
| Plans failing on busy days | 7 | Needs recipes and credentials |
| Sleep-driven snacking | 7 | Hard to pitch in one line |

Willingness to pay is the least certain score in every row. The pre-sale tests it. Second-best option: a small paid strength cohort with a qualified coach, for a later stage.

## The recommended MVP

**Buyer:** a woman aged 45 to 58 in NZ or AU who has booked, or is about to book, a GP appointment about midlife body changes, and has been brushed off before or expects to be. Wants to prepare once, not log every week.

**v1 features:**
1. Guided intake, about 15 minutes. Waist in cm with a how-to, fit of clothes, cycle and symptoms, sleep, activity, current medicines as free text, family history of bone or heart issues, what she wants from the visit. No weight field.
2. One-page summary to print or save as PDF, with her top three questions. No scores or interpretation.
3. Clinician-reviewed NZ and AU question bank. General education only, every claim sourced.

**Left out on purpose:** accounts, cloud sync or any server storing health data; weekly tracking (possible paid v2 if the pack sells); scoring or anything diagnostic; workouts, meal plans, protein or calorie targets; community, chat and AI features; native apps.

**Suggested stack (not yet decided):** Astro static pages, TypeScript with localStorage, print stylesheet for the PDF, Stripe Payment Link, MailerLite or Buttondown free tier, Cloudflare Pages and Web Analytics, ESLint and Vitest. Expected under NZ$50 plus payment fees (unverified).

## Pre-sale test (five days)

- Day 1: landing page with the pitch, a sample summary image, a free list sign-up and a NZ$29 pre-order via Stripe Payment Link. State the delivery date (about three weeks) and a full refund. Do not claim clinician review until it is true.
- Days 2 to 5: at least 300 visitors from about NZ$150 of Meta ads (women 45 to 60, NZ and AU) and community posts where admins allow.
- Day 5: count stranger pre-orders. 10+ or 2%+ build; 3 to 9 change once and rerun; under 3 stop.

A pass is noisy; a clear fail is cheap and reliable.

## First 30 days after a pass

Borrowed trust over own voice: a male founder with no clinical background has a trust gap with this audience. Clinician sign-off and real users' words close it.

- Days 1 to 7: clinician signs off; five friends test while observed; two take the summary to a real GP visit.
- Days 8 to 14: free list goes live as a search page; Reddit and Facebook groups only where rules allow.
- Days 15 to 21: pitch three people with midlife audiences, offering a free pack and an honest review.
- Days 15 to 30: QR card and newsletter line at the clinician's practice.
- Days 22 to 30: NZ$150 ad test. Stop ads if one sale costs over NZ$15.

## Three likely reasons it fails

1. **Free is good enough.** Balance and MenoPro already make summaries. The pre-sale answers this.
2. **No one hears about it.** No audience, ads lose money at this price. Secure a clinician and one creator conversation before launch.
3. **Drift.** Adding scores, hormone guidance or a tracker turns three weeks into months and pulls the product towards regulated software. The "left out" list is the contract.
