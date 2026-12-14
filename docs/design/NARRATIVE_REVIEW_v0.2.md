# Narrative Review — Narrator v0.2 / v0.3 proposals

> **Version:** 1.0 · English  
> **Owner:** Game Designer & Narrative  
> **Reviewed:** `docs/narrative/` v0.2 (commit f2007d4: STORY_BIBLE, CITY, QUESTS §6–7, RANDOM_EVENTS, CHANGELOG) and v0.3 (commit 8a10b3b: DEMOCRACY_NARRATIVE §11, QUESTS P-30..P-37 and C15..C18).  
> **Changelog:** v1.0 (2026-12-13) — verdicts on P-01..P-37 and D-01..D-24; resolutions for C1..C18.

**Verdicts:** **Accept** (as proposed) · **Accept with changes** (the change is in the reason) · **Defer** (post-MVP or after Sprint 2) · **Reject**. Guiding rule: keep Sprint 2 small and make every accepted idea change a number the player feels.

**Homolander's decisions (13 Dec 2026) applied:** every name is English (STORY_BIBLE §12 table applied to GDD v0.3, SYSTEM_INFLUENCE v0.3 and README); absurdist cartoon tone with mascots and parades; "Woke Coin" is the only use of that word; Uncle Bertie Bonds betrays Victor in the final act; the MOVE director's fate is the player's choice.

---

## 1. Summary

| Set | Accept | Accept with changes | Defer | Reject | Void |
| --- | :---: | :---: | :---: | :---: | :---: |
| P-01..P-37 | 4 | 12 | 16 | 4 | 1 (P-16) |
| D-01..D-24 | 6 | 9 | 8 | 1 | — |
| **Total** | **10** | **21** | **24** | **5** | **1** |

---

## 2. Mechanic proposals P-01..P-37 (QUESTS §6)

| # | Proposal | Verdict | Reason |
| --- | --- | --- | --- |
| P-01 | Daily Headline screen (The Mizzle Courier) | Accept with changes | Sprint 2: one card at 06:00 and at the Headline Hut, at most 2 short lines, no mechanics |
| P-02 | Non-product cargo in orders | Defer | Needs a second order type; only used by side quests that are post-MVP |
| P-03 | Quest items (stamps) + Neighbourhood Service Counter | Defer | Goes with SQ-M3 The Stamp, which is not in Sprint 2 |
| P-04 | City-event scheduler | Accept | It is the source of the event modifier E in the price formula (ECONOMY §2.5); max 1 event per day |
| P-05 | Neighbourhood Condition meter | Defer | Saturation already models local market harm; a visible meter comes with districts |
| P-06 | Impact Grant applications on fronts | Defer | Fronts are Phase 4; keep the neutral name "Impact Grant" |
| P-07 | Virtue Seal (purchasable) | Defer | Fronts are Phase 4 |
| P-08 | Public consultation delay on laws | Defer | Extra law step; the Sprint 2 law cycle is tabled → committee → vote |
| P-09 | Mrs. Ladle's tip (HPD warning) | Defer | Needs the regular-customer storylines (P-15) |
| P-10 | Participation stipend | Reject | Tiny income with no decision; adds UI for nothing |
| P-11 | Soft-fail "The Estuary" card | Accept with changes | Shown only after the second missed debt deadline; offers to reload the day-5 autosave; non-graphic |
| P-12 | Syndicate reputation scale and sources | Accept | Defined in ECONOMY §8 (−100..+100, unlock at 20) |
| P-13 | Public vs Street Reputation vs Conscience | Accept with changes | Sprint 2 stores faction reputations only; Public Reputation and Conscience are hidden data from Phase 4 |
| P-14 | District Heat multipliers | Accept with changes | Sprint 2 uses zone demand and competition (ECONOMY §2.2, §2.4) and zone police density; district multipliers when districts exist |
| P-15 | Regular-customer storylines | Defer | Sprint 2 has the Regular archetype (ECONOMY §3.2) without story steps |
| P-16 | Portuguese in-world names | Void | Reversed by Homolander; all names are English |
| P-17 | Paperwork vs Fraud system | Defer | Strong premise fit but a full system; revisit with fronts (Phase 4) |
| P-18 | Premium Pink | Defer | A fourth product breaks the 3-tier MVP balance; open question Q4 for Homolander |
| P-19 | Official Truth Regulator pluralism score | Reject | Duplicates Exposure and Media Control; RE-22 and RE-28 stay as text-only flavour events |
| P-20 | Emergency Logistics + Hospital Waiting List | Defer | Needs St. Gullible's (Downtown) |
| P-21 | Page-count Grant mini-game | Reject | Mini-game scope; fold into P-06 as a flat choice |
| P-22 | Commission "installation fee" | Defer | A recurring Exposure sink for Phase 4 |
| P-23 | Visible odds on every job and bribe | Accept | Used for counter-offers (ECONOMY §2.7) and law votes (DEMOCRACY §10) |
| P-24 | Mizzle-gram social feed | Defer | The headline card covers Sprint 2 |
| P-25 | Hidden informant flag for Bertie + Confront Bertie + clue tracker | Accept with changes | A hidden **story** flag, not Loyalty (C14); clue tracker UI later |
| P-26 | Supply chain (precursors, raids) | Accept with changes | Sprint 2: reagent cap of 6 per day and RE-05 only; raids later |
| P-27 | Bout-fixing and betting | Defer | Side-quest system, post-MVP |
| P-28 | Investigation mini-game (document properties) | Reject | Mini-game scope; make SQ-P9 a dialogue choice |
| P-29 | Phone-tree helpline puzzle | Defer | Cheap but not needed; revisit with SQ-P7 |
| P-30 | Gas stations and fuel | Accept with changes | Dock & Go is in Sprint 2 (repair 80, patrol coffee 20, night customers); **fuel is rejected** (a chore that slows getaways) |
| P-31 | Fire Hall hiding spot + fire truck obstacle | Accept with changes | The yard speeds up the Wanted cool-down ×1.5 instead of a flat Heat −5; fire truck is a Sprint 2 stretch |
| P-32 | Neighbourhood Condition at the clinic and hospital | Defer | Goes with P-05 |
| P-33 | Shops as hubs, Pawn & Pals fence, newsagent headline | Accept with changes | Shop Row hubs and Headline Hut in Sprint 2; the fence later |
| P-34 | Firearms licence chain, Lawful Arms & Paperwork Ltd. | Accept with changes | The gun shop is in Sprint 2 with the producer's numbers; the licence chain is a one-line gag in the buy menu; the GG quest chain later |
| P-35 | Party offices, posters by cycle, canvassers | Accept | It is the MVP democracy ambience |
| P-36 | Three TV channels as media targets | Accept with changes | M4 targets MizzleTV **or** AlarmNews 24; Public Channel One only through a Tier 4 minister |
| P-37 | Democracy mechanics (DEMOCRACY_NARRATIVE) | Accept with changes | Built into SYSTEM_DEMOCRACY with rebalanced costs and a smaller Sprint 2 slice (see §3) |

---

## 3. Democracy proposals D-01..D-24 (DEMOCRACY_NARRATIVE §11)

| # | Proposal | Verdict | Reason |
| --- | --- | --- | --- |
| D-01 | 36-day cycle (20/5/6/1/1/3) | Accept | The game starts on cycle day 13, so the first election is on game day 21 |
| D-02 | Five parties, 100 seats, majority 51 | Accept | Seats 27/25/17/21/10 used as base poll and starting seats |
| D-03 | Poll values per party and district | Accept with changes | City-wide only in Sprint 2; base + mood + momentum with fixed decays (DEMOCRACY §4) |
| D-04 | Buy a poll with wording options | Accept with changes | Neutral 500 WKC; leading 1,200 WKC (+2 momentum, Exposure +2); "absurd" wording is flavour text |
| D-05 | TV primetime slots | Accept with changes | 1,500 WKC by phone, MizzleTV only in Sprint 2, ×1.5 in the Campaign phase; 5,000 was Phase 4 sized |
| D-06 | Bloc tokens (1 deputy = 1 bloc of 5–10 seats) | Accept | Resolves C15; SYSTEM_INFLUENCE v0.3 updated |
| D-07 | Coalition talks and brokering | Defer | Sprint 2 forms the coalition automatically (DEMOCRACY §4.4); brokering later at 6,000 WKC |
| D-08 | Law lifecycle | Accept with changes | Tabled → committee 2 days → vote → in force next day; consultation and rider review later |
| D-09 | Riders | Defer | Producer cut |
| D-10 | Bury in committee | Accept with changes | 1,500 WKC per +2 days, max 3 per law per cycle, Exposure +2; also protects laws from repeal |
| D-11 | Party Capture meter | Accept with changes | Capped at 79 in Sprint 2 (no Puppet state); thresholds 30/50/60 drive discounts and votes |
| D-12 | Pact of Honest Intent | Defer | Backlash is a producer cut |
| D-13 | New laws | Accept with changes | Firearms Licensing Simplification and Mascot Licensing Act are in the Sprint 2 five; the others are Phase 4 |
| D-14 | Promise of a post for politicians | Defer | Phase 4 with Tier 3 |
| D-15 | Campaign Funding per party | Defer | Producer cut; rebalanced to +2 poll per 5,000 WKC, max 25,000 per cycle |
| D-16 | Scandal drops and leaks | Defer | Later, with AlarmNews 24 |
| D-17 | Day of Reflection | Accept with changes | Polls frozen and no levers in Sprint 2; "quiet bribes" later |
| D-18 | Exit poll leak | Defer | Later |
| D-19 | MVP ambient hooks | Accept | Party Row posters and the rally in the Square |
| D-20 | Three TV stations | Accept with changes | As P-36 (resolves C16) |
| D-21 | Optional local election | Reject | Homolander: Assembly elections only; City Hall stays bribes and fronts |
| D-22 | Visible odds | Accept | As P-23 |
| D-23 | Mizzle-gram feed | Defer | As P-24 |
| D-24 | The Chains never a donor, client or vote | Accept | Content rule, written into every design doc |

---

## 4. Contradictions C1..C18 — resolutions

| # | Topic | Resolution | Where |
| --- | --- | --- | --- |
| C1 | Heat vs Wanted | Mapping 0–29 none, 30–59 L1, 60–84 L2, 85–100 L3; "jumps to Level N" = raise Heat to the bottom of the band. Code thresholds must change from [0, 35, 65, 90] to [0, 30, 60, 85] | GDD §4 |
| C2 | Police speed baselines | One baseline (Junker top speed): L1 100%, L2 115%, L3 130%. Spark (135%) can still escape L3 | GDD §4.2 |
| C3 | Ultimatum vs MVP length | Debt due at the end of in-game day 5 (real minute 40); one grace extension (+2 days, +500 WKC); then "The Estuary" card. Prologue text says five days | GDD §3, §5.3; ECONOMY §9 |
| C4 | Unmapped locations | Militarized Quay gate at the east end of the South Quay; two bridges (Station Avenue and Quay) on the east edge as Level 3 roadblock points | GDD §6.3 |
| C5 | Syndicate reputation | Scale −100..+100 with sources and losses; Harbor Ice at 20 | ECONOMY §8 |
| C6 | Cold Body Shop vs Level 3 | Clears Levels 1–2 only; at Level 3 the player must first drop to Level 2 (45 s out of sight) | GDD §4.2 |
| C7 | Naming rule vs usage | All names English; rename table applied; HPD replaces PMP | GDD v0.3, SYSTEM_INFLUENCE v0.3, README |
| C8 | The Mizzle Courier's role | The city paper from day 1 (neutral headline card); buying it at M2 buys its editorial line | SYSTEM_INFLUENCE §5.2, §8.3 |
| C9 | Tier 4 unlock vs Exposure | Exposure < 40 checked once at purchase; M2+ outlet halves law Exposure and raises decay to −5/day; worked example | SYSTEM_INFLUENCE §3.4 |
| C10 | The Chains story timing | The "bigger story" option at M1–M2 uses the Downtown Cartel or The Rust Crew; a story about The Chains only after Phase 4.4 | SYSTEM_INFLUENCE §8.4 |
| C11 | District labels | D1 Old Docks, D2 Downtown, D3 The Cinders, D4 Assembly Hill, D5 Beacon Heights, D6 Misty Meadows | GDD §7 |
| C12 | Premise gap (NGOs, subsidies, seals) | Impact Grant (P-06), Virtue Seal (P-07) and Paperwork vs Fraud (P-17) are deferred to Phase 4 in neutral terms; Sprint 2 carries the premise through mascots, events and the democracy slice | This review |
| C13 | Economy sanity | Seeds yield 6–8 doses, orders are 2–10 doses, margin +52/dose for Dock Weed; debt paid around minute 34 in the target table | ECONOMY §1.4, §9 |
| C14 | Informant rule vs scripted betrayal | Bertie's betrayal is a scripted story beat on a hidden flag, documented as an exception to the Loyalty/informant rule | SYSTEM_INFLUENCE §4.2 |
| C15 | Votes vs seats | 1 deputy = 1 bloc of 5–10 seats; laws need 51 of 100 | SYSTEM_INFLUENCE §3.3, DEMOCRACY §2 |
| C16 | One TV channel vs three | M4 targets MizzleTV or AlarmNews 24; Public Channel One only via Tier 4 | SYSTEM_INFLUENCE §8.3, DEMOCRACY §8 |
| C17 | Fuel and guns vs MVP scope | Fuel rejected; guns enter Sprint 2 with the producer's numbers (fists, pistol, shotgun; SMG needs the Street tier) | ECONOMY §6, SPRINT2_SCOPE |
| C18 | Elections not defined | Defined in SYSTEM_DEMOCRACY (cycle, polls, seats, coalition, laws) | DEMOCRACY §3–6 |

---

## 5. What the Narrator needs to adjust

1. **Debt deadline:** M0 "Seven Days" and the prologue now say **five** in-game days (suggested mission title: "Five Days"); add the grace extension line and "The Estuary" card text (P-11).
2. **P-01:** headline lines ≤ 2 short lines; the Courier is neutral until bought (C8).
3. **P-25 / A3-10 / A4-6:** write Bertie's betrayal on a hidden story flag, independent of Loyalty (C14).
4. **P-30 / CITY §6.5:** Dock & Go without fuel: repair, patrol coffee, night customers.
5. **P-31:** Fire Hall yard = faster cool-down, not Heat −5.
6. **P-33 / P-34:** Pawn & Pals fence and the GG licence chain are post-MVP; the Sprint 2 gun shop has a one-line licence gag.
7. **P-10:** remove the participation stipend from SQ-M5. **P-19:** RE-22 and RE-28 stay text-only, no pluralism score. **P-21:** A2-4 without the page-count mini-game. **P-28:** SQ-P9 as a dialogue choice.
8. **DEMOCRACY_NARRATIVE:** use the rebalanced costs (DEMOCRACY §7.2), the automatic Sprint 2 coalition, and remove the local election (D-21). Law effects for the five Sprint 2 laws are in DEMOCRACY §6.2.
9. **Arrest and death:** any mission text about arrest penalties should use the new rules (ECONOMY §7).

## 6. Open questions

- **For Homolander:** Q1 mascot intensity (the docs assume "medium"); Q2 Paperwork vs Fraud (deferred here); Q3 tone of Bertie's betrayal; Q4 Premium Pink (deferred here).
- **For the producer:** combat in Sprint 2 is the largest scope risk (SPRINT2_SCOPE §1); confirm whether the shotgun is Sprint 2 or stretch.

---

## 7. Content rules (mandatory)

- **Human trafficking exists only as the activity of the rival faction The Chains.** It is always off-screen and conveyed through text only. There are **no playable victims, no interactive victim NPCs and no explicit scenes**, and **the player never profits from it**; they can dismantle it or ignore it.
- **Fake documents are clearly fictional.**
- The theme is **declared in the Steam content survey** and considered for **PEGI/ESRB**.
- **Satire targets institutions, hypocrisy and power** (politicians, media, corporations), never groups of people for who they are.
- **All parties, politicians and outlets are fictional.** No real parties or real people.
