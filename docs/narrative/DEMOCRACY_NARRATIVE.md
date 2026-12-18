# Democracy — Narrative Side and Mechanic Proposals

> **Status:** v0.3 draft — pending Homolander review  
> **Owner:** Narrator (narrative) · **Date:** 2026-12-13  
> **Read with:** [STORY_BIBLE.md](./STORY_BIBLE.md) §6.6–6.8 · [QUESTS.md](./QUESTS.md) · [SYSTEM_INFLUENCE.md](../design/SYSTEM_INFLUENCE.md) · the Game Designer's **docs/design/SYSTEM_DEMOCRACY.md** (in progress; this file does not write in docs/design/)  
> **Language rule:** English only; all names are English. The currency stays Woke Coin (WKC).  
> **Scope:** the narrative side of democracy plus **mechanic proposals**. Everything mechanical below is **PROPOSAL — needs Game Designer approval**, all numbers are placeholders. MVP (Old Docks) has no democracy gameplay; only ambient posters, canvassers and rally events.

---

## 1. Why democracy in Port Mizzle

Port Mizzle is a theme park of virtue, and the **Assembly** is its main stage. Parties, polls, parades and promises are the city's weather. The player is the **vector**: Victor does not just buy individual politicians (SYSTEM_INFLUENCE Tiers 1–4); by Act 3 he starts renting the *machinery* of democracy — polls, TV time, coalitions and laws. The story question is: **can you corrupt a system that already sells itself?** (Answer: you can't corrupt it; you can only become its best customer.)

**Tone B:** mascots, parades and ribbon-cuttings decorate every step. **Consequences are real:** Exposure, scandals, repeals, whistleblowers and the Public Hearing. Voters are generic "citizens"; no group is mocked; every party is mocked for the same sin: **selling its stated principle to the highest bidder**.

## 2. Cast and structure (summary; see STORY_BIBLE §6.6–6.8)

| Party | Leader | Mascot | Slogan | Seats (placeholder) |
| --- | --- | --- | --- | :-: |
| Fair Future Movement (FFM) | Hazel Sunbeam | Hopey the Sunrise | "Everybody In, Terms and Conditions Apply" | 27 |
| Heritage & Harbour Union (HHU) | Reginald Hallmark | Old Salty the Sea Parrot | "Like It Used To Be (Terms Unspecified)" | 25 |
| Market Freedom League (MFL) | Milton Markup | The Invisible Hand | "Less Rules, More Fees" | 17 |
| People First Front (PFF) | Rocky Bullhorn | Megaphone Mike | "They Lied To You. We Will Lie Better." | 21 |
| Efficient Solutions Party (ESP) | Dr. Dana Metrics | Dashboard Dave | "Data-Driven. Results Pending." | 10 |

- **The Assembly** (Assembly Palace): 100 seats; majority 51; **Speaker Hortense Gavel**; mascot Quorum Quail; real deals struck in the **Coalition Café**.
- **TV stations:** MizzleTV (Beacon Group), AlarmNews 24 (Clickbait Media), Public Channel One (the Government). **Pollster:** Pamela Pollster.
- **No party** ever deals with The Chains; the faction is not a donor, a client or a vote. The player never profits from trafficking in any democratic mechanic.

## 3. Election cycle (PROPOSAL)

**Placeholder:** 36 in-game days (≈ 4.8 real hours at 8 min/day). A full run (8–12 h to Tier 4) sees **2–3 elections**. Only Assembly elections exist; City Hall roles remain appointed (a local election is an optional extension).

| Phase | Days | What happens | Player levers |
| --- | :-: | --- | --- |
| Normal | 1–20 | Laws are drafted, sponsored and voted (§6) | Lobby, bribe, publish stories |
| Pre-campaign | 21–25 | Parties announce platforms; parade | Fund a party, buy a poll, leak a rival's notes |
| Campaign | 26–31 | Rallies, debates, scandal drops, endorsements, daily polls | TV slots, canvassers, scandals, bribes |
| Day of Reflection | 32 | No campaigning; polls frozen (DE-06) | Quiet bribes (riskier) |
| Election Day | 33 | Results by district; exit poll leak option | Leak, bury, buy |
| Coalition Talks | 34–36 | Party leaders trade ministries and laws | Broker in the Coalition Café; flip a partner |

**MVP hooks (no mechanics):** posters on Party Row change by cycle; canvassers appear in the Workers' Quarter (RE-32); the Megaphone Barn hosts a rally in the Square; the daily headline screen (P-01) reflects the campaign.

## 4. Polling (PROPOSAL)

- **Poll value** per party (%, sums to 100) per district and city-wide. The Assembly's seats follow the city-wide value ± district noise.
- **Poll drivers:** (a) **Base** (fixed by the party's history), (b) **Mood** (events, scandals, laws, headlines), (c) **Momentum** (media coverage).
- **Poll sources for the player:** buy a poll from **Pamela Pollster** (question wording: neutral, leading or absurd), watch the **Mizzle-gram feed** (P-24), or rely on TV segments.
- **Visible odds (design trend A):** every bribe and law shows its success chance; polls feed those odds.
- **Placeholder shifts per action:** TV primetime slot ±2 poll points per day (see §7); canvassing +4 in one district; scandal drop −5; funded debate answer +3; bribe-based endorsements ±1.
- **Polling consequences:** a poll that is too good to be true gets an **OTR smiley-face headline** (RE-22, text-only flavour, no effect on systems; review P-19). Any Exposure comes only from the lever itself (§7.1).

## 5. Seats, blocs and coalitions (PROPOSAL; resolves SYSTEM_INFLUENCE contradiction C15)

**Problem:** SYSTEM_INFLUENCE §3.3 says each bought MP gives "1 vote" and laws need 2–3 votes. With a 100-seat Assembly that mapping breaks.

**Proposal: bloc tokens.** Each party is split into **blocs of ~5–10 seats** led by a whip (a "Backbench MP" in the Influence Network). A bought MP = **control of 1 bloc**. A law needs **majority of seats (≥ 51)** in the final vote. The previous "2–3 votes" are the **bloc tokens the player holds**; the rest come from the party line and coalition.

**Coalition formation (post-election):**
1. The largest party proposes a coalition. Each partner asks a **price** (a ministry slot, a law, a post, WKC).
2. The player can **broker** in the Coalition Café: pay the price for a preferred partner, or raise a rival's price.
3. A coalition with ≥ 51 seats governs for the cycle; its **agenda** unlocks new law proposals.
4. If no coalition forms in 3 days, **"The Interim Mascot Government"** forms: Quorum Quail chairs for 3 days (a comedic event; no laws pass).

## 6. Laws: proposal → vote → effect (PROPOSAL)

### 6.1 Lifecycle
| Step | Time (placeholder) | Notes | Player levers |
| --- | :-: | --- | --- |
| **Proposal** | 1 day | A party proposes, or the player sponsors through a Lobbyist (cost = SYSTEM_INFLUENCE passage cost) | Pick the sponsor party |
| **Committee** | 2 days | The **Committee of Committees**; may be buried (+2 days) or fast-tracked (fee) | Bribe a chair; bury in committee |
| **Public consultation** | +1 day (RE-14) | "The decision is already taken" | Pay fast-track fee (10% of cost) |
| **Vote** | 1 day | Majority of seats (§5); show success odds | Bribe MPs, whip blocs, filibuster (DE-10) |
| **Effect** | next day | Effect starts; rider text applies | Add a **rider** (a hidden clause) for extra effect/Exposure |
| **Review / repeal** | each cycle | At Exposure ≥ 60 a law can be repealed (existing SYSTEM_INFLUENCE rule) | Defend with media |

### 6.2 Law list (existing + new; all effects are placeholders)
| Law | Source | Likely sponsors | Effect (placeholder) | Exposure on passage | Narrative consequence |
| --- | --- | --- | --- | :-: | --- |
| *Police Budget Cut* | SYSTEM_INFLUENCE | MFL, PFF | −20% patrols; Level 3 25% later | +15 | Courier: "Patrols Down, Break-ins Up" |
| *Partial Decriminalisation* | SYSTEM_INFLUENCE | FFM, MFL | Fine 20%→10%; confiscation −50% | +20 | Neighbourhood Condition worsens |
| *Harbor Tax Break* | SYSTEM_INFLUENCE | HHU, MFL | −25% raw materials | +10 | Port Cooperative cuts maintenance; crane fails later |
| *Concessions Act* | SYSTEM_INFLUENCE | MFL, ESP | Fronts launder +50% | +18 | New licence-plate gags |
| **Impact Reporting Act** | new | FFM, ESP | Impact Grants pay +25% per page | +8 | A tower of reports on a float |
| **Stamp Reform Act ("Right to a Fast Queue")** | new | MFL | Legalises the coffee shortcut; stamp costs rise for honest citizens | +6 | Paperwork vs Fraud tilts to fraud |
| **Mascot Licensing Act** | new | HHU, ESP | Mascots must be licensed; Beacon Group collects fees | +3 | Mascot disputes in the street |
| **Emergency Services Efficiency Act** | new | HHU, ESP | Ambulances may use any road; Emergency Logistics route cheaper | +10 | Hospital Waiting List rises |
| **Firearms Licensing Simplification Act** | new | MFL, HHU | Shorter waiting period; a grounded bureaucratic change; Lawful Arms inspections stricter | +10 | Headline; FFM protests (post-MVP combat only) |
| **Truth in Pluralism Act** | new | FFM, PFF | The OTR gets a bigger glass office and a second smiley face (cosmetic; no pluralism score, review P-19) | +6 | Media fights (headlines only) |
| **Subsidy Transparency Act** (backfire) | new | ESP (by accident) | Grants must publish recipients; grant payouts −40% | +0 (hurts) | Iris Steadfast's finest hour |
| **Conflict of Interest Commission (Opening) Act** | new | All five (unanimously, then amended) | The Commission opens; the installation fee disappears; real investigations begin | −5 | The sign "Opening Soon" is replaced by "Opened (Phase 11 of 11)" |

## 7. Influence peddling: levers and consequences (PROPOSAL)

### 7.1 Levers
| Lever | Moves | Cost (placeholder) | Exposure | Risk / consequence |
| --- | --- | --- | :-: | --- |
| **Buy an MP/bloc** (Tier 3, SYSTEM_INFLUENCE) | Votes | 90,000 WKC + 6,000/day | +10/day | Loyalty rules; informant risk |
| **Campaign Funding** (existing) | A party's poll +2 per 25,000 WKC | 50,000–200,000 WKC | +5 | Exposure on audit |
| **Donation through a benefactor front** (existing) | Public Reputation | 10,000 WKC | −5 | A gala headline |
| **Promise a post** (existing media rule extended to politicians) | Cheap flip | 10–20% of cash cost | 0 until deadline | Whistleblower if missed |
| **TV primetime slot** | A party's poll ±2/day | 5,000 WKC per slot | +2 | OTR complaint headline (RE-28, flavour); rival counter-programming |
| **Buy a poll** | The player's odds and the narrative | 5,000 WKC | +2 | Leaked wording |
| **Scandal leak (AlarmNews 24)** | −5 poll on a rival | 3,000 WKC | +3 | Counter-leak |
| **Bury in committee** | Delays a law by +2 days | 10,000 WKC | +2 | Committee chair Loyalty −5 |
| **Blackmail** (existing SYSTEM_INFLUENCE) | +20 Loyalty immediately | free | +5 | −2/day permanent; Conscience −10 |
| **Coalition brokerage** | A coalition partner | 20,000 WKC | +3 | Whoever loses the price turns hostile |

### 7.2 Party Capture meter (0–100 per party)
Each lever adds **Capture** to a party. Thresholds (placeholders):
| Capture | State | Effect |
| --- | --- | --- |
| 0–29 | **Donor** | Party gives small favours; no vote guarantee |
| 30–59 | **Client** | Party votes with the player 50% of the time on its own agenda laws |
| 60–79 | **Captured** | Party votes with the player 75% on all laws; poll trust −5 (voters smell it) |
| 80–100 | **Puppet** | Party always votes with the player; its mascot is visibly "managed"; **Backlash event** (+25 Exposure) if two parties are Puppets |

**Backlash story beat ("The Pact of Honest Intent"):** if two or more parties are Captured, the remaining parties form an anti-corruption pact; Iris Steadfast covers it; Exposure +10/day for 3 days.

### 7.3 Interaction with existing systems
- **Heat / Exposure:** election laws and polls add Exposure (SYSTEM_INFLUENCE §4.1). "Daily Heat" formula unchanged.
- **Influence Network:** Tiers 1–2 unlock the pre-conditions (City Hall for permits); Tier 3 unlocks blocs, laws, coalitions; Tier 4 unlocks cabinet slots and PC1 influence.
- **Media Control:** M-tiers determine how many TV slots and which stations. **PROPOSAL:** M4 can target *MizzleTV* or *AlarmNews 24*; *Public Channel One* is influenced only through the minister (Tier 4).
- **WKC:** laundered money required for Tier 3/4 purchases (existing rule); campaign funding must be clean.
- **Conscience / Public Reputation:** captured parties and rigged laws lower Conscience; benefactor fronts raise Public Reputation.
- **Endings:** "I Am the State" requires Tier 4 with Exposure < 40 (existing); this document adds "three captured parties" as a story flag; "Dirty Hands" may be triggered by the Backlash event.

## 8. Consequences (Exposure, scandals, story beats)

| Trigger | Consequence |
| --- | --- |
| Bought MP votes against party line | **Scandal** (+10–25 Exposure); the MP's Loyalty drops; Iris Steadfast writes a profile |
| Law passed with a rider | If discovered, repeal at Exposure ≥ 60; the Conflict of Interest Commission "opens" in the story |
| Two captured parties | The Pact of Honest Intent (see §7.2) |
| Election result rigged by media | Operation Dirty Hands risk if Exposure ≥ 80 (existing) |
| Emergency Logistics law (Emergency Services Efficiency Act) | Hospital Waiting List rises; the Courier blames the player |
| Subsidy Transparency Act passes by accident | Grants shrink; the Virtue Industry reacts with a new mascot |

**Story beats per election:** (1) **The Pilot Election** (Act 3): Victor funds a campaign for the first time and learns that the parties will take any money in a nice envelope; (2) **The Mid-Term** (Act 3–4): the Pact of Honest Intent and Iris's investigation; (3) **The Final Election** (Act 4): Bertie's betrayal and the Public Hearing (STORY_BIBLE §7.5).

## 9. Democracy events (PROPOSAL; all numbers placeholders)

| ID | Name | When | What happens | Effect |
| --- | --- | --- | --- | --- |
| DE-01 | Pre-Campaign Parade | Pre-campaign day 1 | Each party sends a float (Hopey the Sunrise, Old Salty, The Invisible Hand, Megaphone Mike, Dashboard Dave) down Station Avenue. Floats block roads. | Placeholder: patrols −20% for 1 day; orders +10%; no Exposure. |
| DE-02 | Televised Debate | Campaign day 3 | Five podiums, one microphone; the host asks "What would you do with an unspecified budget?" The player may fund a party's answer or leak a rival's notes. | Placeholder: ±3 poll for the chosen party; leak: Exposure +5. |
| DE-03 | Promise Parade | Campaign day 5 | Parties announce programmes with a Parade of Pilots. Each promise becomes a "pending law" that can later be sponsored. | Creates 1–2 law proposals per party. |
| DE-04 | Door-to-Door | Campaign day 4–6 | Canvassers hand out mascot pins and leaflets in a district; the player can canvass (PO-2) or pay canvassers. | Placeholder: +4 poll in district; Exposure +2 per paid canvasser team. |
| DE-05 | Tuesday Surprise (Scandal Drop) | Campaign day 8, random | A party's scandal drops (a forgotten receipt, a leaked memo). AlarmNews 24 amplifies it. | Placeholder: −5 poll for the target; the player can bury (M-tier) or amplify (publish); Exposure +3 for amplifying. |
| DE-06 | Day of Reflection | Day before Election Day | A mandatory day of reflection: no campaigning, so everyone campaigns quietly. Polls frozen. | No new polls; bribes are +50% costlier (higher risk). |
| DE-07 | Election Night | Election Day | Results come in district by district, announced by Mandy Teleprompt and Siren Sally. The player can leak an exit poll (PO-3). | Seats assigned; Exposure +10 if the leak is discovered. |
| DE-08 | Coalition Café | Talks days | Party leaders meet in the café. Each demands a price (see §5). The player may broker. | Brokerage fee placeholder 20,000 WKC; Exposure +3. |
| DE-09 | Backbench Revolt | Random during vote | An MP defects because a rider was missing. The vote fails by one. | Placeholder: Loyalty −10 for that MP; the player can pay to restore. |
| DE-10 | The Filibuster Hour | Random during vote | A hostile MP reads the Order Paper aloud for 14 hours; the vote slips by 1 day. | Placeholder: +1 day; the player can pay a "time allocation" fee. |
| DE-11 | Audit of the Lobbyist | Random after Tier 3 | The Anti-Corruption Unit publishes a list of lobbyist meetings; the player's Dr. Roderick Lobb is on it. | Placeholder: Exposure +8; Loyalty −5. |
| DE-12 | The Referendum on Everything | Rare, post-election | A cartoon referendum with eleven questions, one of which is about the referendum. | Placeholder: random law passes or repeals; Exposure ±5. |

## 10. Content rules (mandatory)
- No real parties, politicians, outlets or institutions; every name here is invented.
- Satire is **even across the spectrum**: each party is mocked for selling its principle; no party is "good" or "evil".
- Voters, supporters and citizens are never mocked as groups (race, religion, orientation, gender identity, disability, origin). The jokes are about **spin, slogans, mascots, process and money**.
- The Chains is never a donor, client or vote; the player never profits from trafficking.
- Drugs and corruption have consequences: see §8.

## 11. Mechanic proposals for the Game Designer (compact list)
PROPOSAL — needs Game Designer approval; numbers are placeholders.
- **D-01 Election cycle:** 36 in-game days (Normal 20, Pre-campaign 5, Campaign 6, Reflection 1, Election 1, Coalition 3); 2–3 elections per full run; Assembly elections only.
- **D-02 Five parties, 100 seats:** FFM 27, HHU 25, MFL 17, PFF 21, ESP 10; majority 51.
- **D-03 Poll values** per party and per district (base + mood + momentum); the player sees success odds on every bribe/law.
- **D-04 Poll purchase** from Pamela Pollster with question wording (neutral/leading/absurd); leading wording +3 poll, Exposure +2.
- **D-05 TV primetime slots:** 5,000 WKC per slot, ±2 poll/day, Exposure +2; M4 variants: MizzleTV or AlarmNews 24; Public Channel One only via a Tier 4 minister.
- **D-06 Bloc tokens:** 1 bought MP = 1 bloc (~5–10 seats); laws need ≥ 51 seats; replaces "1 vote" counting (resolves contradiction C15).
- **D-07 Coalition talks:** 3 days; each partner has a price; the player can broker (20,000 WKC, Exposure +3); no coalition → "Interim Mascot Government".
- **D-08 Law lifecycle:** proposal (1 d) → committee (2 d) → consultation (+1 d, fast-track 10% of cost) → vote (1 d) → effect (next day) → review at Exposure ≥ 60.
- **D-09 Riders:** a hidden clause on a law for extra effect and Exposure; discovery triggers repeal at Exposure ≥ 60.
- **D-10 Bury in committee:** +2 days, 10,000 WKC, Exposure +2.
- **D-11 Party Capture meter (0–100):** Donor/Client/Captured/Puppet; thresholds 30/60/80; Backlash (+25 Exposure) if two parties are Puppets.
- **D-12 Pact of Honest Intent:** story event if ≥ 2 parties are Captured; Exposure +10/day for 3 days.
- **D-13 New laws:** Impact Reporting, Stamp Reform, Mascot Licensing, Emergency Services Efficiency, Firearms Licensing Simplification, Truth in Pluralism, Subsidy Transparency (backfire), Conflict of Interest Commission (Opening).
- **D-14 Promise-of-a-post extended** to politicians (10–20% of cash cost; deadline; Whistleblower if missed).
- **D-15 Campaign Funding** as a party-specific lever (+2 poll per 25,000 WKC; Exposure +5).
- **D-16 Scandal drops and leaks** (AlarmNews 24): −5 poll, Exposure +3 for amplifying; counter-leak risk.
- **D-17 Day of Reflection:** polls frozen; bribes +50% costlier.
- **D-18 Exit poll leak** (PO-3): Exposure +10 if discovered.
- **D-19 MVP ambient hooks:** Party Row posters by cycle, canvassers in the Workers' Quarter (RE-32), rally at the Square; no new mechanics.
- **D-20 Three TV stations** (MizzleTV, AlarmNews 24, Public Channel One) as media targets (resolves C16).
- **D-21 Optional local election** (City Hall roles) as a later extension.
- **D-22 Visible odds** on every job, including bribes (design trend A).
- **D-23 Mizzle-gram feed** that shows polls, outrage and WKC-sponsored posts (design trend B).
- **D-24 Hard content rule:** The Chains can never be a donor, client or vote; the player never profits from trafficking in any democratic mechanic.

## 12. Reconciliation notes and open questions for the Game Designer
- **C15 Votes vs seats** — solved by bloc tokens (D-06) if accepted.
- **C16 One TV channel vs three** — M4 variants (D-05, D-20) or new tiers.
- **C18 Elections not defined in SYSTEM_INFLUENCE** — this is a narrative input to SYSTEM_DEMOCRACY.md.
- **Q-GD1:** one election type (Assembly) or two (Assembly + City Hall)?
- **Q-GD2:** are parties **systemic** (they vote and run) or **cosmetic** (decor for existing laws)?
- **Q-GD3:** do laws persist across elections, or are they repealed by a new coalition?
