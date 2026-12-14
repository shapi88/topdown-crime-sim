# System: Democracy (Assembly, Polls, Elections & Laws)

> **Version:** 0.1 (Sprint 2 design) · English  
> **Owner:** Game Designer & Narrative  
> **Narrative source:** `docs/narrative/DEMOCRACY_NARRATIVE.md` (Narrator v0.3, commit 8a10b3b): parties, cast, cycle and law ideas are taken from it.  
> **Linked to:** [`SYSTEM_INFLUENCE.md`](./SYSTEM_INFLUENCE.md) (tiers, Exposure, Media Control) · [`SYSTEM_ECONOMY_MARKET.md`](./SYSTEM_ECONOMY_MARKET.md) (the modifiers laws change) · [`SPRINT2_SCOPE.md`](./SPRINT2_SCOPE.md)  
> **Covers:** Homolander's v0.1.0 feedback point 8.  
> **Changelog:** v0.1 (2026-12-13) — first version, built on DEMOCRACY_NARRATIVE v0.3 and Homolander's answers: one election type (the Assembly), lightweight systemic parties, laws survive coalition changes.

---

## 1. Design goals

1. **Democracy is a market the player can shop in.** Polls, airtime and votes have prices in Woke Coin (WKC). The joke is that the system already sells itself; the player just becomes its best customer.
2. **Lightweight and systemic.** Each party is three numbers and two opinions: a **poll %**, a **capture meter (0–100)** and **one favoured and one opposed law**. No deep party AI.
3. **Laws are the payoff.** Every law changes a gameplay modifier the player feels in the street: prices, police, Heat decay or what a shop sells.
4. **Tone: absurdist cartoon.** Mascots, parades and ribbon-cuttings; consequences (Exposure, repeals) are real.

### Homolander's rulings (13 Dec 2026)
- **One election type only: the Assembly.** No municipal elections. City Hall influence stays as bribes and front businesses through the Influence tiers.
- **Parties are systemic but lightweight** (poll %, capture meter, 2 law opinions).
- **Laws survive a change of coalition.** A new majority that opposes a law can table a repeal, which goes through the normal law cycle; the player can bury it in committee.

---

## 2. Parties and the Assembly

All parties, politicians and outlets are fictional. Every party is mocked for the same sin: selling its stated principle to the highest bidder.

| ID | Party | Leader | Mascot | Slogan | Base poll / starting seats | Favoured law | Opposed law |
| --- | --- | --- | --- | --- | :---: | --- | --- |
| `party_ffm` | Fair Future Movement (FFM) | Hazel Sunbeam | Hopey the Sunrise | "Everybody In, Terms and Conditions Apply" | 27 | Partial Decriminalisation | Firearms Licensing Simplification |
| `party_hhu` | Heritage & Harbour Union (HHU) | Reginald Hallmark | Old Salty the Sea Parrot | "Like It Used To Be (Terms Unspecified)" | 25 | Harbor Tax Break | Partial Decriminalisation |
| `party_mfl` | Market Freedom League (MFL) | Milton Markup | The Invisible Hand | "Less Rules, More Fees" | 17 | Firearms Licensing Simplification | Mascot Licensing Act |
| `party_pff` | People First Front (PFF) | Rocky Bullhorn | Megaphone Mike | "They Lied To You. We Will Lie Better." | 21 | Police Budget Cut | Harbor Tax Break |
| `party_esp` | Efficient Solutions Party (ESP) | Dr. Dana Metrics | Dashboard Dave | "Data-Driven. Results Pending." | 10 | Mascot Licensing Act | Police Budget Cut |

- **The Assembly** (Assembly Palace, Assembly Hill): **100 seats, majority 51.** Speaker Hortense Gavel; mascot Quorum Quail.
- **Blocs:** each party's seats are split into **blocs of 5–10 seats**, each led by a whip (a deputy). Algorithm: `n = ceil(seats ÷ 10)`; if `seats ÷ n < 5` then `n = max(1, floor(seats ÷ 5))`; sizes as even as possible. Starting blocs: FFM 9/9/9, HHU 9/8/8, MFL 9/8, PFF 7/7/7, ESP 5/5 (12 blocs).
- **One bought or rented deputy = control of 1 bloc** (5–10 seats). This replaces the old "1 MP = 1 vote, laws need 2–3 votes" rule (Narrator contradiction C15).
- **The Chains are never a donor, a client or a vote.** No party deals with them and no lever in this document involves them.

---

## 3. Election cycle (36 in-game days)

| Phase | Cycle days | Real time | What happens | Sprint 2 |
| --- | :---: | :---: | --- | :---: |
| Normal | 1–20 | 160 min | Laws are tabled, sit in committee and are voted | ✓ |
| Pre-campaign | 21–25 | 40 min | Parties announce platforms; DE-01 Pre-Campaign Parade (mascot floats on Station Avenue) | ✓ (parade + posters) |
| Campaign | 26–31 | 48 min | Daily public polls; airtime costs ×1.5 and is worth +3 instead of +2 | ✓ |
| Day of Reflection | 32 | 8 min | No campaigning; polls frozen; no levers (quiet bribes are later) | ✓ |
| Election Day | 33 | 8 min | Results at 21:00 (Election Night card) | ✓ |
| Coalition Talks | 34–36 | 24 min | Coalition forms automatically on day 34 (brokering is later); laws cannot be voted | ✓ (automatic) |

- One full cycle = 36 days = **4 h 48 min** of play.
- **Cycle offset:** the game starts on **cycle day 13**, so the first election falls on **game day 21 (≈ 2 h 40 min of play)**, after the MVP arc. Later elections every 36 days (game days 57, 93…). Parameter: `cycle_start_day = 13`.
- **QA/debug:** `debug_day_seconds` can shorten the day length for democracy tests only; it never ships enabled.

---

## 4. Polls (numeric model)

### 4.1 Support and poll %

```text
v[i]    = max(2, base[i] + mood[i] + momentum[i])        (poll points)
poll[i] = 100 × v[i] ÷ Σ v[j]
```

| Term | Meaning | Update |
| --- | --- | --- |
| `base[i]` | The party's history | Fixed: 27 / 25 / 17 / 21 / 10 |
| `mood[i]` | Events, laws, scandals | Added by events; daily decay `mood = mood × 0.90` |
| `momentum[i]` | Media coverage (airtime, bought polls) | Added by levers; daily decay `momentum = momentum × 0.50` |

**Mood sources (Sprint 2):**

| Source | Mood change |
| --- | :---: |
| A law the party sponsored passes | +1.5 |
| A law passes with the party's rented blocs voting against its stated opinion | −1.0 for that party |
| Capture ≥ 60 (voters smell it) | −3 while it lasts (not decayed) |
| DE-01 Pre-Campaign Parade (best float, random) | +1 for one party |
| Exposure scandal naming the party (Exposure ≥ 60 event) | −3 |

### 4.2 Published vs bought polls
- **Public poll** (daily headline in the Campaign phase, weekly otherwise): each value + uniform noise of ±2 points, renormalised, rounded to whole %.
- **Bought poll** (Pamela Pollster): exact values for that day plus the predicted seats.

### 4.3 Election and seats
- On Election Day each party's vote share = `poll[i] + N(0, 1.5)` (clamped ≥ 1), renormalised.
- Seats: **largest remainder (Hare quota)** over 100 seats.
- Blocs are recomputed from the new seats (§2). The player's rented blocs end at the election.

### 4.4 Coalition (automatic in Sprint 2)
1. The largest party leads.
2. Consider every coalition that contains the leader and reaches ≥ 51 seats.
3. Pick the one with the **fewest parties**; tie → the **fewest law conflicts** (a law one member favours and another opposes); tie → the **fewest total seats**.
4. **Coalition agenda** = the favoured laws of its members that no member opposes.

**Worked example (starting seats):** FFM 27 leads. FFM + HHU = 52 is the only two-party option that reaches 51 with FFM (FFM + PFF = 48). Coalition: **FFM + HHU**. Agenda: Harbor Tax Break (HHU favours, FFM neutral). Partial Decriminalisation is **not** on the agenda because HHU opposes it.

### 4.5 Worked example (airtime)
In the Campaign phase the player buys 1 airtime slot for PFF on each of 3 days (+3 momentum each, decaying ×0.5 per day). Momentum on day 3 = 3 + 1.5 + 0.75 = 5.25. v = FFM 27, HHU 25, MFL 17, PFF 26.25, ESP 10 → Σ = 105.25 → **PFF 24.9%** (up from 21%), FFM 25.7%. One more slot makes PFF the largest party, which changes who leads the coalition.

---

## 5. Party capture meter (0–100)

| Capture | State | Sprint 2 effect |
| :---: | --- | --- |
| 0–29 | Donor | None |
| 30–59 | Client | Bloc rent discount (§7.2); at **≥ 50** the party votes **yes** on laws it has no opinion on |
| 60–79 | Captured | As Client, plus mood −3 (voters smell it) |
| 80–100 | Puppet | **Later** (with the Backlash event). In Sprint 2 capture is capped at 79 |

**Capture sources:** renting one of the party's blocs +4 · sponsoring a law the party favours +3 · airtime for the party +2 · leading poll for the party +2. **Decay:** −1 per in-game day.

---

## 6. Laws

### 6.1 Lifecycle (Sprint 2)

| Step | Duration | Notes |
| --- | :---: | --- |
| Tabled | day 0 | By a party (free) or by the player (**sponsor fee**, §6.2) |
| Committee | 2 in-game days | The player can **bury** it: +2 days per bury (max 3 buries per law per cycle) |
| Vote | Day 3 at 18:00 | Passes with ≥ 51 yes seats; the phone shows the predicted yes seats and the odds |
| In force | From 06:00 the next day | Stays in force until repealed |
| Repeal | Normal law cycle | Tabled by a coalition party that opposes the law; can be buried or voted down |

- Laws are voted only in the **Normal** phase. Laws still in committee on day 20 wait for the next Normal phase.
- **Parties table their own favoured law** once per Normal phase (random day 2–15) if it is not already in force, and coalition parties table **repeals** of laws in force that they oppose (random day 5–18).
- A public consultation step (Narrator P-08 / D-08) is **later**.

### 6.2 Sprint 2 laws (5)

| ID | Law | Gameplay effect | Sponsor fee | Exposure on passage (only if the player sponsored or rented blocs for it) |
| --- | --- | --- | ---: | :---: |
| `law_police_budget_cut` | Police Budget Cut | Wanted 0 police cars −1 (min 1) and officers on foot −1; Wanted 3 reinforcements arrive 25% later | 6,000 WKC | +15 |
| `law_harbor_tax_break` | Harbor Tax Break | −25% on every material at the Dock Supplier, Chandlery & Hardware and Pill Pavilion (seeds 15, soil 8, solvent 34…) | 5,000 WKC | +10 |
| `law_partial_decrim` | Partial Decriminalisation | Arrest fine 300 → 150 WKC; only 50% of carried product is confiscated (rounded down); Dock Weed Heat per sale 5 → 3 | 7,500 WKC | +20 |
| `law_firearms_simplification` | Firearms Licensing Simplification | Weapon prices −15%; shotgun available from day 1; +1 HPD officer on foot ("licence inspections") | 4,000 WKC | +10 |
| `law_mascot_licensing` | Mascot Licensing Act | Mascot events (RE-01, RE-29, DE-01) chance −50%; HPD officers reassigned to inspect mascot licences: passive Heat decay +25% | 2,500 WKC | +3 |

Later laws (Phase 4, Narrator list): Concessions Act, Impact Reporting Act, Stamp Reform Act, Emergency Services Efficiency Act, Truth in Pluralism Act, Subsidy Transparency Act (backfire), Conflict of Interest Commission (Opening) Act.

### 6.3 Vote resolution

For each bloc:
1. **Rented or owned by the player** → votes as the player chose.
2. Otherwise, the party's opinion: **favoured → yes; opposed → no**.
3. No opinion → **yes if capture ≥ 50**, else **yes if the law is on the coalition agenda and the party is in the coalition**, else **no** (abstaining counts as no).

**Worked example (Partial Decriminalisation, starting Assembly).** FFM 27 yes (favoured). HHU 25 no (opposed). MFL, PFF, ESP have no opinion, capture 0, not in the coalition → no. Yes = 27; **24 more seats needed**. The player rents PFF's three blocs (21 seats, neutral) and one ESP bloc (5 seats, neutral): 26 seats × 300 = **7,800 WKC**, plus the 7,500 sponsor fee → **15,300 WKC** for a law that halves arrest fines. Result: 53 yes → passes. Exposure +20 (sponsored) +4 (four rented blocs). PFF capture +12, ESP +4. If HHU then tables a repeal, the player can bury it (1,500 WKC per +2 days) or rent blocs again to vote it down.

---

## 7. Influence peddling: levers, costs and risks

### 7.1 WKC curve these prices are built on

| Stage | Typical net income | Source |
| --- | --- | --- |
| MVP (days 1–5) | 600–1,000 WKC / in-game day | SYSTEM_ECONOMY_MARKET §9 |
| Old Docks free play (days 6–20) | 1,500–4,000 WKC / day (more pots, Rust Dust, Harbor Ice, Runner) | Extrapolated |
| First election (day 21) | 25,000–45,000 WKC saved in total | — |
| Phase 4 (districts 2–4) | 5,000–20,000 WKC / day | SYSTEM_INFLUENCE §2 |

A Sprint 2 law should cost about **3–7 days of income** around the first election (10,000–16,000 WKC including votes). The Narrator's placeholder costs (90,000 per deputy, 5,000 per airtime slot) were Phase 4 sized and are rebalanced below.

### 7.2 Levers

| Lever | Cost (WKC) | Exposure | Poll effect | Capture | Phase |
| --- | --- | :---: | --- | :---: | :---: |
| **Buy a poll** (neutral, Pamela Pollster) | 500 | 0 | None; exact poll + seat forecast | 0 | Sprint 2 |
| **Buy a poll** (leading wording) | 1,200 | +2 | +2 momentum for the chosen party | +2 | Sprint 2 |
| **Airtime slot** (MizzleTV, by phone; max 1 per day) | 1,500 (×1.5 in Campaign) | +1 | +2 momentum (+3 in Campaign) for the chosen party | +2 | Sprint 2 |
| **Attack ad** (airtime against a party) | 2,000 (×1.5 in Campaign) | +3 | −2 momentum (−3 in Campaign) on the target; 15% backfire: −1 mood on the party you favoured | 0 | Sprint 2 |
| **Rent a bloc** (one vote on one law) | `seats × 300 × stance × (1 − capture ÷ 200)`; stance: favoured 0.5, neutral 1.0, opposed 2.0 | +1 per bloc | −1 mood to that party if it votes against its stated opinion | +4 | Sprint 2 |
| **Sponsor a law** | Fee per law (§6.2) | Law's Exposure on passage | +1.5 mood to the sponsoring party if it passes | +3 to parties that favour it | Sprint 2 |
| **Bury in committee** | 1,500 per +2 days (max 3) | +2 | — | — | Sprint 2 |
| Own a bloc (Tier 3 Backbench MP) | 20,000 + 800 / day | +10 / day (Tier 3 base) | — | +10 once | Phase 4 |
| Campaign funding | +2 poll per 5,000, max 25,000 per cycle | +5 | — | +5 | Later |
| Coalition brokering (Coalition Café) | 6,000 | +3 | — | — | Later |
| Riders (hidden clause) | +30% of sponsor fee | +5, repeal risk | — | — | Later |
| Promise of a post (politicians) | 10–20% of the cash price | 0 until the deadline | — | — | Later |
| Scandal leak (AlarmNews 24) | 1,000 | +3 | −5 mood on target | — | Later |
| Exit poll leak | 800 | +10 if discovered | — | — | Later |

**Example (rent price):** renting an HHU bloc of 9 seats to vote for Partial Decriminalisation (HHU opposes it) at HHU capture 20: 9 × 300 × 2.0 × 0.90 = **4,860 WKC**.

### 7.3 Exposure in Sprint 2 (lite)
Sprint 2 introduces the **Exposure meter (0–100)** from SYSTEM_INFLUENCE §4.1, shown from the first political lever the player uses.
- Natural decay: **−3 per in-game day**.
- **≥ 40:** the opposing coalition party tables a repeal of the most recent law the player sponsored (if one is in force).
- **≥ 60:** base Heat +15 in Old Docks (SYSTEM_INFLUENCE rule) and a scandal event: −3 mood on the party the player captured most.
- **80–100** ("Operation Dirty Hands") only has full effects once fronts and contacts exist (Phase 4). In Sprint 2 it freezes all levers for 2 in-game days.

---

## 8. Ties to the Influence Network and Media Control

| Influence tier | Democracy role |
| --- | --- |
| **Tier 1 — Street** | None (unlocks the SMG, SYSTEM_ECONOMY_MARKET §6) |
| **Tier 2 — City Hall** | No elections. Councillors and inspectors give bribes and fronts only (Homolander ruling) |
| **Tier 3 — Parliament (the Assembly)** | **Own** blocs (Backbench MP: 20,000 WKC + 800/day, controls 1 bloc of 5–10 seats on every vote, no rent); **Lobbyist** (15,000 + 600/day): −25% on sponsor fees and bloc rents, +1 free bury per cycle |
| **Tier 4 — Government** | **Decree:** enact 1 law per cycle without a vote (3× sponsor fee, 2× Exposure); access to Public Channel One airtime |

| Media tier (SYSTEM_INFLUENCE §8.3) | Democracy effect |
| --- | --- |
| M1 Mizzle Unfiltered (blog) | Leading polls cost −25% |
| M2 The Mizzle Courier | Daily headline bias: +1 mood per day for one chosen party; law Exposure on passage halved when the Courier backs it |
| M3 Estuary FM | Airtime −25% |
| M4 TV: **MizzleTV or AlarmNews 24** (the player picks one as the M4 target; resolves C16) | Airtime −50% and +1 extra slot per day |
| Public Channel One | Cannot be bought; only through a Tier 4 minister |

---

## 9. Scope cut

| Phase | In | Out |
| --- | --- | --- |
| **MVP (Old Docks arc)** | Ambience only: **Party Row** posters that change with the cycle phase and a **rally in the Square** (Megaphone Barn, PFF), plus mentions in the daily headline | Any mechanic |
| **Sprint 2 (playable slice)** | Poll model (§4); one Assembly election per cycle with automatic coalition; renting deputies' blocs; **5 laws** (§6.2); bought polls and airtime/attack ads; bury in committee; capture meter (capped at 79); Exposure lite (§7.3); phone app "Assembly" + Party Row offices | Coalition brokering, riders, Backlash / Pact of Honest Intent, Puppet state, campaign finance, owning blocs (Tier 3), decrees (Tier 4), public consultation, debates, scandal leaks, exit polls, filibuster, referendum, Mizzle-gram feed |
| **Phase 4** | Everything listed as Later, the Assembly Palace interior, MizzleTV / AlarmNews 24 / Public Channel One studios | Municipal elections (rejected) |

---

## 10. UI (short labels for the pixel UI)

- **Phone app `ASSEMBLY`:** tabs `POLLS`, `LAWS`, `BLOCS`. Each law row: name, status (`COMMITTEE 2D`, `VOTE 18:00`, `IN FORCE`), predicted `YES 46/51` and odds (Narrator P-23, visible odds).
- **Party Row offices:** one interaction per office: `POLL`, `RENT BLOC`, `CAPTURE 34`.
- **Election Night card:** seats bar with the five mascots, new coalition, laws now at risk of repeal.

## 11. Data for the engineer

| File | Contents |
| --- | --- |
| `game/data/democracy/parties.json` | id, name key, base, favoured/opposed law IDs, mascot |
| `game/data/democracy/laws.json` | id, effect modifiers, sponsor fee, Exposure, phase |
| `game/data/democracy/levers.json` | §7.2 table |
| `game/data/democracy/cycle.json` | phase lengths, `cycle_start_day` |

**Suggested autoload:** `Assembly` with signals `poll_updated(polls)`, `law_tabled(law_id, sponsor)`, `law_vote(law_id, yes_seats, passed)`, `law_in_force(law_id)`, `law_repealed(law_id)`, `election_result(seats, coalition)`, `exposure_changed(value)`.  
**Save data:** day in cycle, seats, blocs, mood, momentum, capture, laws (state, days left, buries), Exposure.

---

## 12. Content rules (mandatory)

- **Human trafficking exists only as the activity of the rival faction The Chains.** It is always off-screen and conveyed through text only. There are **no playable victims, no interactive victim NPCs and no explicit scenes**, and **the player never profits from it**; they can dismantle it or ignore it. **The Chains are never a donor, client or vote** in any democratic mechanic.
- **Fake documents are clearly fictional.**
- The theme is **declared in the Steam content survey** and considered for **PEGI/ESRB**.
- **Satire targets institutions, hypocrisy and power** (politicians, media, corporations), never groups of people for who they are. Voters are generic citizens; every party is mocked evenly for selling its principles.
- **All parties, politicians and outlets are fictional.** No real parties or real people are referenced.
