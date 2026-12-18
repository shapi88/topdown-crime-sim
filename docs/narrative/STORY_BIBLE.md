# Story Bible — Port Mizzle

> **Status:** v0.3 draft — pending Homolander review  
> **Owner:** Narrator (narrative) · **Date:** 2026-12-18  
> **Read with:** [GDD_MVP.md](../design/GDD_MVP.md) · [SYSTEM_INFLUENCE.md](../design/SYSTEM_INFLUENCE.md) · [trends/2026-12-13.md](./trends/2026-12-13.md)  
> **Language rule (Homolander, 13 Dec 2026):** everything in docs/narrative/ is in English, including names of places, factions, characters and in-world terms. Old names appear only in the rename table (STORY_BIBLE §12). The currency stays **Woke Coin (WKC)**.  
> **Scope rule:** MVP = Old Docks only. Everything else is marked **post-MVP**. All numbers are placeholders for the Game Designer to tune.

---

## 0. How to read this document

- **MVP** content only touches Old Docks and uses mechanics already in the GDD (orders, Heat/Wanted, day/night, upgrades, Syndicate reputation).
- **Post-MVP** content follows the Phase 4 plan in SYSTEM_INFLUENCE (Street, City Hall, Parliament, Government, Media Control).
- **PROPOSAL — needs Game Designer approval** marks anything that adds a mechanic or changes a number. Nothing marked that way is canon until the Game Designer accepts it.
- Companion files: [CITY.md](./CITY.md) (districts for Art and level design), [QUESTS.md](./QUESTS.md) (missions and side quests), [RANDOM_EVENTS.md](./RANDOM_EVENTS.md) (events), [CHANGELOG.md](./CHANGELOG.md).

### Pending Homolander choices (v0.3 defaults)
Mascot intensity (**default: medium** — a mascot per institution), Paperwork vs Fraud scope, Bertie betrayal tone and Premium Pink are **not decided**; v0.3 does not decide them.

### Decisions by Homolander (13 Dec 2026) now applied in v0.2
1. **Tone B — absurdist cartoon.** The city is a theme park of virtue. Victor is the only normal one.
2. **Cecily Haloway's fate** is the player's choice at the final Public Hearing (kept as branching).
3. The word **"woke" appears only in the currency name Woke Coin (WKC).** The game's own label is "the Virtue Industry".
4. **Uncle Bertie Bonds betrays Victor in the last act**; foreshadowing is seeded in Acts 1–3 (§5.2, §7.5).
5. **Everything is English**, including places, factions, characters and in-world terms (rename table in §12).

---

## 1. Premise

**Port Mizzle** is a rainy, neon-lit harbour city that, seven years ago, decided to fix itself with *virtue*. The **Fair Tide Plan (FTP)** created a municipal office (**MOVE — Municipal Office for Virtue, Equity and Metrics**), a currency, a certification industry and a thousand "stakeholder platforms". The currency is the **Woke Coin (WKC)**: a city-issued "inclusion token" that was supposed to reward good citizenship and ended up as the city's actual money, because every subsidy, grant, fine, bribe and parking ticket is paid in it.

The Plan produced one thing for sure: an **industry**. Forms, seals, impact reports, consultation panels, quotas and certificates became what Port Mizzle manufactures. Real needs (a soup kitchen, a safe quay, a working crane) wait in the queue behind the paperwork. Everyone has learned the right vocabulary and a mascot to go with it. Nobody checks what happens behind the slogans.

**The player** is **Victor "Clean Hands" Washburn**, a customs broker who signed one form too many and became the scapegoat for a vanished container. He starts as a street dealer in the poorest district, **Old Docks**, owing **2,500 WKC** to **Uncle Bertie Bonds**. He does not set out to corrupt a city. He discovers that the city already sells everything: he only has to become a better customer than anyone else. By the end, Victor is the **vector**: the one who carries the corruption from the docks up to City Hall, Parliament, the Government and the newsroom.

**One-line pitch:** *In a city that runs on parades, mascots and paperwork, the only honest business is the one that admits it is a crime.*

**Core irony (use it everywhere):** the dealer is the only person in Port Mizzle who delivers exactly what he promises, on time, for the stated price.

---

## 2. Tone & humour guide — Tone B: absurdist cartoon (decided)

### 2.1 What Tone B means
Port Mizzle is a **theme park of virtue**: giant mascots, parades, ribbon-cuttings, inflatable campaigns and absurd civic slogans. Everything is loud, cheerful and slightly deranged. **Victor is the only "normal" person**: he describes the circus in plain, dry language. The absurdity is real in-world (nobody finds it strange); the consequences are also real (see §7). The cartoon surface makes the corruption funny; it does not make it harmless.

### 2.2 The target of the satire
Institutions, hypocrisy, opportunism, bureaucracy, jargon and box-ticking. The joke is always the **gap between the words and the result**: a bike lane that ends at a wall, an Impact Report that measures reports, a ribbon cut on a building that does not exist yet.

### 2.3 Satire guardrails (mandatory — see also §6.5)
1. **Never punch at people for who they are.** No joke relies on race, religion, sexual orientation, gender identity, disability or origin. Antagonists are defined by **what they do** (grifter, fixer, consultant, commissioner), never by an identity group.
2. **The causes are not the joke; the industry that monetises them is.** Helping vulnerable people is treated as good. Sincere characters (Mrs. Ida Ladle, Iris Steadfast) are hurt by the machine, so the satire never reads as "all helpers are frauds".
3. **No real-world parties, politicians, journalists, outlets, institutions or documents.** Real news in the trends briefing is only used as inspiration for fictional parodies with invented names. Allegations stay fictional.
4. **Equal-opportunity cynicism.** Gangs, cops, unions, NGOs, media and politicians are all exploited by the same machine.
5. **Bureaucratic gags target the stamp, the form and the queue, never the applicants.** Citizens in queues are generic and unlabelled (no nationality, origin or status ever shown).
6. **Human trafficking is never a joke and never comic.** It exists only as text about The Chains (§6.5). Mascots, parades and slapstick never touch it.
7. **Drugs are not glamorised.** The player gets rich; the neighbourhood pays (§7.3).
8. The word "woke" appears **only** inside the currency name. In-world slang for the phenomenon is "the Virtue Industry".

### 2.4 Humour toolbox (Tone B)
- **Mascots with agendas:** every institution has a mascot that makes announcements nobody asked for.
- **Parades of pilots:** a parade float for every pilot programme that never became a programme.
- **Ribbon-cutting as a reflex:** things are inaugurated before they exist; the building comes "after the consultation".
- **Absurd civic campaigns:** "Hug a Form Day", "Walk Backwards for Equity Week", "Silent Shouting Day".
- **Jargon as slapstick:** "stakeholders", "co-creation", "transversal", "impact-driven", "listening phase", "pilot of a pilot".
- **Bureaucratic time:** every promise has "Phase X of 11" and a year that never arrives ("Results in 2031").
- **Euphemism inflation:** a bribe is an "Inclusion Contribution", a fine is a "restorative levy", a lobbyist is a "civic engagement partner".
- **The straight man:** Victor and Uncle Bertie say the plain thing in the middle of the circus.
- **Signage and props carry half the jokes** (see §3.4 and the Art note, §2.6).
- **Consequence beats the gag:** a joke is followed by a real cost in the world.

### 2.5 Sample dialogue (Tone B)
- **Mayor Hector Ribbonsnip** (ribbon-cutting): "Today we inaugurate the Inclusive Roundabout. It has no exits, so nobody is left behind!"
- **Lumi the Lighthouse** (city mascot, from a loudspeaker): "Remember, citizens: if you see something, say something, and then fill in Form 12-B!"
- **Commissioner Percy Pressley:** "Crime is down forty per cent! We simply stopped counting it on Tuesdays."
- **Victor:** "I sell exactly what it says on the bag. In this city, that makes me a whistleblower."
- **Uncle Bertie Bonds:** "The loan is due in five days. The grant you applied for will be reviewed in five years. Guess which one I trust more."
- **Director Cecily Haloway:** "We do not have problems. We have *opportunities for stakeholder alignment*."
- **Gary Stakeholder** (MOVE manager, ordering at midnight): "It's not a purchase, it's a pilot of a purchase."

### 2.6 Note for Art — tone B needs more exaggerated, cartoonish art
The current ART_DIRECTION.md is "clean pixel art, industrial harbour noir". Tone B keeps that as the **base layer** but needs a **louder, more cartoonish overlay layer** for the Virtue Industry. This is a request, not a change to existing rules.

**What it implies (all PROPOSALS for the Art team to cost):**
1. **Mascot designs.** Lumi the Lighthouse (city), Sally the Seal (Virtue Seal programme), Officer Wagsworth (inflatable police dog), Clipboard Carl (compliance audits), the Crane with a smile (Old Docks banner). Larger sprites than characters (64×64 px or more), squash-and-stretch idle animation, thick outlines, big hands.
2. **Parade floats.** Animated multi-tile props (4–6 tiles long): Giant Suggestion Box, Inflatable Bike Lane, Eleven Phases Float, Impact Report Tower, Participatory Panel Boat. They are also **obstacles and cover** (level design hook).
3. **Signage gags.** A decal library of banners, stickers and posters with short English slogans and pictograms, readable at 2× zoom (cap about 6 words). Examples in CITY.md §2.4 and §1b.
4. **Exaggerated politicians and officials.** Bobblehead proportions for the Virtue Industry cast (big heads, big smiles, big badges); **Victor stays at normal proportions and slightly desaturated** — the only "normal" thing on screen.
5. **Colour.** The current colour rule (green = economy, amber = heat, red = danger, blue = police) stays. A new **"virtue pastel" family** (candy teal, bubblegum pink, lemon yellow) is proposed **only** for Virtue Industry props and mascots, so players can read "this is institutional nonsense" at a glance. Needs Art approval.
6. **UI.** Cartoon speech bubbles for institution announcements; the Mizzle Courier headline screen as a bright tabloid front page.
7. **Intensity default (v0.3): medium** — a mascot per institution (city, seals, police, fire service, clinic, parties, TV stations, parliament). Homolander's final choice is pending; light/full are scaled from this.
8. **Scope for MVP:** minimum set = Lumi, Officer Wagsworth, 2 floats and about 20 signage decals; everything else is post-MVP.

---

## 3. The world in brief

### 3.1 History (what the NPCs say happened)
- **Before the Plan:** Port Mizzle lived off its port. Container volume collapsed; the docks decayed; the city went looking for a new industry.
- **Year 0 — the Fair Tide Plan:** City Hall launched the Plan with three promises: *Inclusion, Impact, Transparency*. It created **MOVE**, issued the **Woke Coin** as an "inclusion token", and required every business, club and street stall to hold a **Virtue Seal** to receive any public money.
- **Years 1–6:** a certification and consulting industry appeared to sell the seals. NGOs learned that **reports pay better than results**. Quotas multiplied; compliance officers outnumbered inspectors of anything physical. Old Docks, which cannot afford the seals, was classified "Priority Zone — Phase 4 of 11" and then forgotten.
- **Now:** the WKC is the only accepted currency. The city has more Impact Directors than patrol cars and more mascots than both.

### 3.2 In-world glossary
| Term | Meaning (satirical) |
| --- | --- |
| **Woke Coin (WKC)** | City-issued "inclusion token"; real everyday money. Written after the amount: 150 WKC. |
| **The Virtue Industry** | The grant/seal/report economy around the Fair Tide Plan. |
| **MOVE** | Municipal Office for Virtue, Equity and Metrics; 1,200 staff; nothing has moved. |
| **Virtue Seal** | A sticker/certificate needed to receive public money. Sold by certifiers. Mascot: Sally the Seal. |
| **Impact Grant** | Money for "measurable awareness". |
| **Participatory Panel** | A consultation where the decision was already taken. |
| **Impact Report** | 80 pages, no numbers. |
| **Active Listening** | A phase that precedes inaction. |
| **Inclusion Contribution** | Euphemism for a bribe. |
| **The Mizzle Courier** | The city newspaper (SYSTEM_INFLUENCE §5.2 and §8). |
| **Official Truth Regulator (OTR)** | Media regulator that "rates" articles with smiley faces. Pure flavour: no score and no effect on systems (review P-19; trend-derived, post-MVP). |
| **Conflict of Interest Commission (CIC)** | A commission that is permanently "being installed" (trend-derived). |

### 3.3 City overview (full detail in CITY.md)
Port Mizzle sits on an estuary opening to the south. From the water up: **Old Docks** (south-west, MVP), **Downtown** (centre: finance and City Hall), **The Cinders** (east, industrial; home of The Chains), **Assembly Hill** (north of Downtown: Parliament and Government), **Beacon Heights** (north-east: Beacon Group media quarter) and **Misty Meadows** (north-west: wealthy gated suburbs, NGO retreats). Only Old Docks is MVP.

### 3.4 The Parade of Pilots (the city's running gag)
Every week, a parade crosses Station Avenue. Each float is a **pilot programme** that was announced, funded and never launched. Floats become obstacles and cover in the level (see CITY.md §1b). The parade is also the stage for the ribbon-cutting events in RANDOM_EVENTS.md.

---

## 4. Player arc in acts

> Playtime targets follow SYSTEM_INFLUENCE §7 (Tier 4 at 8–12 hours). Act 1 is the MVP/demo (30–45 min).

| Act | Name | Player role | Setting | Scope | Mechanics focus | Emotional turn |
| :---: | --- | --- | --- | :---: | --- | --- |
| **0** | **Five Days (prologue)** | Scapegoat | The Crooked Anchor, Warehouse 4B | MVP | Intro text, key, ultimatum | Fall from grace |
| **1** | **The Dealer** | Street dealer | Old Docks | **MVP** | Core loop, Heat, Syndicate reputation, debt | Survival → "Dockmaster" |
| **2** | **The Fixer** | Street boss / launderer | Downtown + Old Docks | post-MVP (Phase 4.1–4.2) | Tier 1–2, fronts, M1–M2 media, Exposure, Paperwork vs Fraud | Discovers that the *paperwork* is the real market |
| **3** | **The Lobbyist** | Political player | Assembly Hill, The Cinders, Beacon Heights | post-MVP (Phase 4.3) | Tier 3, laws, documents scheme, M3–M4 media, The Chains arc | Chooses what kind of power to build |
| **4** | **The State** | Vector of corruption | Whole city | post-MVP (Phase 4.4) | Tier 4, Beacon Group (M5), betrayal, Public Hearing, endings | Reckoning: the city he rigged is the city he lives in |

### Act 0 — Five Days (MVP)
Victor, ex-customs broker, is fired after a container of "chemicals" vanishes from the South Quay. His signature is on the clearance form. Uncle Bertie Bonds lends him money for legal fees and "a quiet disappearance" (2,500 WKC), then gives him the key to **Warehouse 4B** and five days. *(Debt due at the end of in-game day 5 = real minute 40, GDD §3. One grace extension: +2 in-game days and +500 WKC, SYSTEM_ECONOMY_MARKET §9. A second miss shows "The Estuary" card, §7. Resolves C3.)*

Grace line (Bertie, on the phone, day 5 at midnight): *"I'm not a monster, Victor. I'm a lender. Two more days. The extra five hundred is for my disappointment."*

### Act 1 — The Dealer (MVP; Old Docks)
Victor learns the docks as a seller: supply from the Dock Supplier, production in Warehouse 4B, deliveries to the Workers' Quarter, escapes from the Harbor Police (HPD), pressure from The Rust Crew (Ratchet's "corner tax"), and Foreman Rudy Rigg's Syndicate access. Satire is **ambient and cartoonish** here: mascots on banners, a parade crossing Station Avenue, signs, newspaper headlines and side quests. The big idea is planted but not explained.
**Ending beat (M4 "Dockmaster"):** Victor pays Uncle Bertie. A courier from the **Downtown Cartel** delivers an envelope: a **Social Impact Certificate** for the vanished container, signed by MOVE. The container never vanished; it was **"redeclared"**. Hook to Downtown. (Seed for Bertie: the courier greets him by first name — §5.2.)

### Act 2 — The Fixer (post-MVP)
Victor moves into the Influence Network: bought officers (Tier 1), then City Hall (Tier 2), laundering through fronts (Fine Foam, Panel & Paint, High Tide). **Dr. Mathilda Grantham** teaches him that grants beat product: *"Product has customers. A grant has only applicants."* He meets the **Paperwork vs Fraud** machine (§11): honest citizens drown in stamps while grifters exploit automatic payouts. He buys the first blog and the neighbourhood paper and meets **Iris Steadfast**, who is not for sale. **Twist 1:** the container was diverted by a MOVE contractor to claim an "Inclusive Import Credit" and then reported stolen for the insurance. Victor's signature closed the loop.

### Act 3 — The Lobbyist (post-MVP)
Victor buys MPs and writes laws. The documents scheme (clearly fictional "golden" investment visas and shell-company licences) makes him rich. The **Chains** arc (text-only) forces a choice: **dismantle, report or ignore**. Radio and TV (M3, M4) let him bury and publish stories, and the incorruptible journalists become dangerous. **Twist 2:** Director Cecily Haloway has been funding both the grants *and* the problems the grants claim to solve; Beacon Group sells her the headlines. **Twist 3 (hidden until Act 4):** Uncle Bertie's loan was a MOVE "Community Resilience Loan" — he has been MOVE's bagman since the prologue.

### Act 4 — The State (post-MVP)
Tier 4: minister, immunity, rigged public contracts, operations against rivals, and finally the **Beacon Group** buyout. The city Victor rigged starts to fail visibly: the New Quay he "built" with a rigged contract cracks, the hospital waiting list grows, the numbers are real now. **Uncle Bertie betrays Victor** (§7.5). The act ends at the **Public Hearing**, where the player decides **Cecily Haloway's fate** (§7.2), which sets the ending.

---

## 5. Main characters

> All names are fictional, English and satirical. Satire targets **roles and behaviour**, not identity. "MVP" = appears in the Old Docks build.

### 5.1 Protagonist
**Victor "Clean Hands" Washburn** (MVP) — former customs broker. Pragmatic, sarcastic, knows every shortcut in the docks (GDD §5.4). Nicknamed "Clean Hands" because he signed the clearance and washed his hands of the rest; the nickname becomes bitter irony in every act. *Voice:* plain, dry, two sentences max. In a cartoon city he is the **straight man**. *Flaw:* believes he can stop whenever the debt is paid. *Arc:* from "just paying a debt" to "the man who owns the paperwork".

### 5.2 Mentors and allies
| Name | Role | Scope | Notes |
| --- | --- | :---: | --- |
| **Uncle Bertie Bonds** | Loan shark; owner of The Crooked Anchor tavern; Victor's creditor and first mentor — **and the Act 4 betrayer** | MVP | Ex-dock delegate, sceptic of everything with a mascot. Rule: "The debt is sacred. Everything else is negotiable." Foreshadowing is seeded in Acts 1–3 (below). Full beat in §7.5. |
| **Foreman Rudy Rigg** | Crane foreman; Dock Syndicate contact; sells raw materials to whoever pays on time | MVP | Runs the **Port Cooperative**, which publishes a sustainability report on the back of the shipping manifests. |
| **Mrs. Ida Ladle** | Runs the Square Soup Kitchen | MVP | **Sincere character.** Her kitchen is blocked by licensing paperwork while the NGOs that "support" her get funded. Proof the satire is aimed at the system, not at helping. |
| **Officer Barry Blinkwell** | Harbor Police (HPD) patrol officer; first bought officer (SYSTEM_INFLUENCE §3.1) | MVP (cameo) / post-MVP (Tier 1) | Tired, practical, paying for two kids' school fees. Becomes a witness if exposed. |
| **Dr. Mathilda Grantham** | Ex-MOVE grants analyst turned "freelance impact consultant"; Victor's guide to bureaucracy | post-MVP (Act 2) | Teaches the vocabulary: "Never say bribe. Say partnership." Has her own reasons to hate MOVE. |
| **Iris Steadfast** | Incorruptible journalist at The Mizzle Courier (SYSTEM_INFLUENCE §8.4) | post-MVP (cameo in MVP headlines) | Not a saint, but she does not sell. Both threat and conscience. |

**Foreshadowing of Uncle Bertie's betrayal (clues the attentive player can collect):**
| # | Act | Clue | Where |
| :-: | :-: | --- | --- |
| B1 | 0–1 | A framed photo on the tavern wall: Bertie shaking hands with a person cropped out of the frame at a ribbon-cutting. (Revealed in Act 4: Cecily Haloway.) | The Crooked Anchor |
| B2 | 1 | When Victor pays the debt, Bertie "tears up the IOU but keeps the pen". The pen is engraved with a tiny **MOVE** logo. | M4 |
| B3 | 1 | He insists the debt be paid **in WKC through Fair Tide Plan rails** "to keep things clean" — every payment is logged. | M4 |
| B4 | 1 | He always knows what stock Victor has in 4B before being told. | Phone/dialogue |
| B5 | 1 | The Downtown Cartel courier greets him by first name. | M5 (The Envelope) |
| B6 | 2 | Dr. Alistair Sleekman says "Give my regards to Bertie" — in a conversation where Victor never mentioned him. | A2-2 |
| B7 | 2 | Bertie advises Victor **not** to meet Iris Steadfast ("journalists are bad for business"). | A2-7 |
| B8 | 2–3 | In the Contacts app his Loyalty is permanently 100 and he never asks for payment (**suspiciously perfect**). | Contacts app |
| B9 | 3 | The container file (A2-8) lists "B. Bonds" as the witness who "verified the cargo as stolen". | A2-8 |
| B10 | 3 | Mathilda warns: "Everyone who lends money to people like you works for somebody." | Dialogue |
*Counterplay (accepted with changes, NARRATIVE_REVIEW_v0.2 P-25):* each clue the player sees adds 1 to a hidden counter `bertie_clues` (0–10). With 3 or more, Act 3 unlocks **"Confront Bertie"** (§7.5), which changes the betrayal's consequences. There is **no clue-tracker UI** for now (review: "clue tracker UI later"); Victor's phone only gets a one-line note per clue (e.g. "Bertie kept the pen. Why keep a pen?"). B8 is the deliberate tell: Bertie's Loyalty sits at 100 because Loyalty has nothing to do with his betrayal.

### 5.3 Antagonists and power brokers
| Name | Role | Scope | Notes |
| --- | --- | :---: | --- |
| **Director Cecily Haloway** | Director-General of MOVE; architect of the Fair Tide Plan and the Woke Coin; main antagonist | post-MVP (name seeded in MVP posters) | Calm, courteous, never raises her voice. Frames Victor in the prologue. Believes she is a reformer. Her fate is the player's choice at the Public Hearing. *Opportunist, not an identity.* |
| **Lionel Beaconsfield** | Chairman of Beacon Group (media conglomerate) | post-MVP (Act 3–4) | Sells whatever narrative pays; hands out "Green Beacon" endorsements. Final M5 target. |
| **Dr. Alistair Sleekman** | Downtown Cartel envoy; runs "Sleekman & Associates — Strategic Resilience" as a front | post-MVP (cameo end of MVP) | The cartel behaves like a consultancy: invoices, workshops, "deliverables". |
| **Commissioner Percy Pressley** | HPD commissioner; obsessed with his "Community Policing Index"; sponsor of the inflatable mascot Officer Wagsworth | MVP (voice on radio/posters) | More press releases than patrols; his index rises when arrests fall. |
| **Ratchet** | Leader of The Rust Crew on the north side; charges the "corner tax" | MVP | Ambitious, loud. His crew is registered as the **Creative Rust Collective** and receives a Youth Grant (RANDOM_EVENTS RE-03). |
| **The Treasurer** | Leader of The Chains | post-MVP | **Never seen, never heard. Text only.** Identity unknown until the evidence is handed over. |

### 5.4 NGO and certification bosses (institutional satire)
| Name | Organisation | Satirical function |
| --- | --- | --- |
| **Eugene Silverlining** | **Plural Horizons Foundation** (340 staff) | Founder; the foundation's only measured outcome is "awareness"; its largest budget line is the annual gala. |
| **Sonia Sealwright** | **Sea of Possibilities Institute** (certifier) | Sells the Virtue Seal. Revokes seals from small stalls and renews them for big firms after "dialogue". |
| **Gary Stakeholder** | MOVE district manager (Impact Director for Old Docks) | Orders a lot at night; spends a lot; reports nothing; measures impact in Impact Reports. |
| **Ethel Stampwell** | Clerk at the Neighbourhood Service Counter | Her rubber stamp outranks the Mayor's signature. Official wait: 8 months. "With a coffee": 8 minutes. (Trend-derived; the joke is the stamp, never the applicants.) |

### 5.5 Politicians (SYSTEM_INFLUENCE tiers)
| Tier | Role | Name | Phase |
| :---: | --- | --- | --- |
| 1 | Patrol officer | Officer Barry Blinkwell (and up to 4 more per district) | post-MVP |
| 2 | Licensing Inspector | **Inspector Stanley Stampley** — loves a form with a stamp | post-MVP |
| 2 | Urban Planning Councillor | **Councillor Norman Cone** — "roadworks" that are one traffic cone | post-MVP |
| 2 | Public Safety Councillor | **Councillor Sandra Safestreet** — "Safe Streets Through Listening" | post-MVP |
| 2 | Mayor (not purchasable; pressure target) | **Mayor Hector Ribbonsnip** | post-MVP |
| 3 | Lobbyist | **Dr. Roderick Lobb** ("civic engagement partner") | post-MVP |
| 3 | Backbench MPs | **MP Lorna Ballot**, **MP Phil Backbench**, others | post-MVP |
| 4 | Minister | **Minister Ferdinand Whitecastle**, Minister of Cohesion, Equity and Narrative | post-MVP |
| — | Prime Minister (off-screen) | **Prime Minister Beatrice Summit** | post-MVP |

### 5.6 Media figures (SYSTEM_INFLUENCE §8)
| Outlet (tier) | Figure | Role |
| --- | --- | --- |
| **Mizzle Unfiltered** (M1, blog) | **Dudley Clickbait** | Sells outrage by the click; very cheap, very leaky. |
| **The Mizzle Courier** (M2) | **Arnold Quill** (editor, corruptible) · **Iris Steadfast** (incorruptible) | The paper everyone reads before breakfast. |
| **Estuary FM** (M3) | **Joe Morningside**, host of "Good Morning, Estuary" | Morning show that sets the day's narrative. |
| **MizzleTV** (M4) | **Mandy Teleprompt**, anchor of "The Night Bulletin" | Faces the camera and reads whatever is on the prompter. |
| **Beacon Group** (M5) | **Lionel Beaconsfield** | Owns all of the above; the end-game purchase. |

### 5.7 Story mission givers (v0.3) — chains in QUESTS.md §3b

| Giver | Location | Scope | Personality hook | Wants | First chain (3 missions) |
| --- | --- | :---: | --- | --- | --- |
| **Uncle Bertie Bonds** | The Crooked Anchor, Old Docks | MVP | Deadpan lender who keeps the pen | To be paid; to keep Victor busy (hidden: reports to MOVE) | **Bertie's Books:** BB-1 Collection Day → BB-2 Frame It → BB-3 A Quiet Word at the Station |
| **Foreman Rudy Rigg** | South Quay / Cranes, Old Docks | MVP | Cheerful foreman who answers with certificates | A working crane and a stamp | **Crane Credentials:** RR-1 The Stamp → RR-2 Container 4417 → RR-3 The Safety Inspector's Lunch |
| **Mrs. Ida Ladle** | Square Soup Kitchen, Old Docks | MVP | Warm, tireless, unimpressed by mascots (sincere) | A licence for her cart | **The Soup Licence:** IL-1 Mrs. Ladle's Kitchen → IL-2 Twelve Forms in Triplicate → IL-3 Opening Day |
| **Ratchet** | Workers' Quarter, Old Docks | MVP | Loud youngster with a laminated card and a "cultural collective" | A cut of every corner; his grant renewed | **Corner Tax:** RC-1 Corner Tax → RC-2 Mural Dispute → RC-3 Receipts, Please |
| **Captain Chip Burnside** *(new)* | Old Docks Fire Hall | MVP | Booming optimist; trophy for fire safety, no water pressure | A working pump and a certificate for the certificate | **Pressure Pending:** CB-1 Pump Parts → CB-2 Fire Drill Day → CB-3 The Certificate for the Certificate |
| **Dr. Penny Plaster** *(new)* | Harbour Health Centre, Old Docks | MVP | Exhausted doctor; prescribes on the back of forms | Supplies and one afternoon without a form | **The Waiting Room:** PP-1 Supplies Run → PP-2 Missing Regulars → PP-3 Funding Gala |
| **Dr. Mathilda Grantham** | MOVE Tower foyer, Downtown | post-MVP | Cheerful ex-MOVE analyst; "pilot of a pilot" | To burn MOVE from inside | **Grant Gardening:** MG-1 Boats That Do Not Float → MG-2 Pilot of a Pilot → MG-3 Dashboard Day |
| **Iris Steadfast** | The Mizzle Courier newsroom, Downtown | post-MVP | Dry, relentless, unbuyable | A story that sticks | **Off the Record:** IS-1 Source Protection → IS-2 The Oracle Copies the Courier → IS-3 Right of Reply |
| **Pamela Pollster** *(new)* | Pretty Accurate Polls Ltd., Downtown | post-MVP | Friendly pollster; "within the margin of error" | Contracts | **Margin of Error:** PO-1 Question Wording → PO-2 The Swing Quarter → PO-3 Exit Poll Exit |
| **Gwen Gunnerson** *(new)* | Lawful Arms & Paperwork Ltd., Old Docks/Downtown | post-MVP | Calm, meticulous licensed dealer; grounded | A perfect paper trail | **Form 12-G:** GG-1 Form 12-G → GG-2 Safety Briefing → GG-3 The Inspector's Visit |

*Minor local figure:* **Pete Pumper**, owner of the Dock & Go gas station (MVP ambient), sells patrol-route gossip for coffee.

---

## 6. Factions

| Faction | Scope | Territory | Public face | Real activity | Relationship to player |
| --- | :---: | --- | --- | --- | --- |
| **Dock Syndicate** | MVP | South Quay & Harbor Warehouses | "Port Cooperative" with a sustainability report | Controls raw materials and reagents | Neutral (0); reputation ≥ 20 unlocks Harbor Ice (GDD §3.2) |
| **The Rust Crew** | MVP | North Workers' Quarter & alleys | "Creative Rust Collective" (cultural collective; holds a Youth Grant) | Street gang; corner tax; steals deliveries | Suspicious (−10) |
| **Harbor Police (HPD)** | MVP | Station Avenue & bridges | Community Policing Index, mascot Officer Wagsworth | Patrols, raids | Hostile when caught in the act |
| **Downtown Cartel** | post-MVP | Downtown / Financial Center | "Sleekman & Associates" | Money flows, rigged supply | Unknown; sends envoy at the end of MVP |
| **MOVE** | post-MVP (name in MVP posters) | Downtown | Virtue, Equity and Metrics; mascot Lumi the Lighthouse | Seals, grants, quotas; the real engine of the Virtue Industry | Antagonist institution |
| **Beacon Group** | post-MVP | Beacon Heights | News and "Green Beacon" endorsements | Narrative market | Final media prize (M5) |
| **Anti-Corruption Unit (ACU)** | post-MVP | Assembly Hill | Press conferences | Investigates Exposure | Neutral until Exposure ≥ 40 |
| **Political parties** (FFM, HHU, MFL, PFF, ESP) | MVP posters / post-MVP | Offices in Old Docks (Party Row); HQs in Downtown, Assembly Hill and Old Docks | Slogans and mascots | Selling policy to donors (see §6.6) | Neutral; buyable |
| **The Chains** | post-MVP (District 3: The Cinders) | Warehouses and offices in The Cinders | "Chain Link Talent & Logistics Ltd." | **Human trafficking — text only, always off-screen (§6.5)** | Hostile; may be dismantled, reported or ignored |

### 6.5 The Chains — content rules (non-negotiable; see SYSTEM_INFLUENCE §6)
1. Trafficking exists **only** as an activity of The Chains, **always reprehensible, always off-screen, text only** (newspaper headlines, reports, messages, dialogue, case files).
2. **No playable victims. No victims as interactive NPCs. No sprites, scenes, cutscenes or audio** depicting the act or the abuse. The origin or identity of any victim is **never specified**.
3. **The player never profits.** No mission, product, upgrade or contract pays money for exploiting or transporting people. The player's fake-documents scheme is **purely financial/administrative fraud** (invented investment visas and licences for shell companies, tax dodgers and organised-crime figures; never involves people).
4. **The player can dismantle, report or ignore.** The dismantle arc plays out in **empty offices and document warehouses** and ends with handing over evidence; no rescue scenes.
5. **No jokes about it, and no Tone B on it.** No mascots, no parade floats, no slapstick. It is the only faction in the game with a fully serious voice.
6. **Satire boundary:** the *certifier* who stamps a Virtue Seal on The Chains' front is the institutional joke (a seal issued for a fee without checking). The crime itself is not.
7. **Territory taken from The Chains never becomes a sales hotspot or income source** for the player (no profit from that faction's operations).

### 6.6 Political parties (satire across the whole spectrum, evenly)

> Five fictional parties. Each stands for a *style of opportunism*, not for a real party or an identity group. The joke is always **stated agenda vs real agenda**. Seats are placeholders (100-seat Assembly; majority = 51). No party mocks or speaks for a race, religion, orientation, gender identity, disability or origin; voters are generic "citizens". All five sell something to the player, and all five can be bought or flipped.

| Party | Leader | Mascot | Slogan | Stated agenda | Real agenda | Sells to the player | How the player buys/flips it | HQ | Seats |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | :-: |
| **Fair Future Movement (FFM)** | **Hazel Sunbeam** | **Hopey the Sunrise** | "Everybody In, Terms and Conditions Apply" | Inclusion, equity, social justice | Runs the Virtue Industry pipeline: grants, seals, quota exemptions for donors | Impact Grants, Virtue Seals, quota exemptions, MOVE appointments | Donate through the Plural Horizons Foundation (existing donation rule), fund the gala, promise MOVE posts | Hope Tower, Downtown | 27 |
| **Heritage & Harbour Union (HHU)** | **Reginald Hallmark** | **Old Salty the Sea Parrot** | "Like It Used To Be (Terms Unspecified)" | Tradition, order, local pride | Sells heritage to developers and port concessions to donors; nostalgia is the merchandise | Police budget, harbour concessions, heritage listings | Name a plaque or statue, give harbour contracts to donors, fund the Union's annual regatta | Heritage House, Assembly Hill | 25 |
| **Market Freedom League (MFL)** | **Milton Markup** | **The Invisible Hand** (a giant white glove) | "Less Rules, More Fees" | Deregulation, low taxes, free competition | Writes regulation that protects incumbents; invents 14 new "light-touch" licences | Front licences, tax breaks, monopoly permits | Cash "membership" donations, consulting contracts, protect their licence racket | Freedom Mall, Downtown | 17 |
| **People First Front (PFF)** | **Rocky Bullhorn** | **Megaphone Mike** | "They Lied To You. We Will Lie Better." | Against "the elites"; a voice for ordinary people | Bankrolled by the same donors; the outrage is the product | Rallies, rigged referenda, outrage cycles, favourable airtime | TV airtime (AlarmNews 24), rally funding, a scandal leak against their rivals | Megaphone Barn, Old Docks | 21 |
| **Efficient Solutions Party (ESP)** | **Dr. Dana Metrics** | **Dashboard Dave** (a smiling bar chart) | "Data-Driven. Results Pending." | Evidence, efficiency, modern government | Dashboards that measure activity, never results; outsourcing to friends | Contract tenders, "pilot" programmes, impact dashboards | Consultancy contracts, pilot programmes, publish a flattering report | Data Pavilion, Assembly Hill | 10 |

**Why five?** There is no majority: coalitions are always needed. That makes every vote a negotiation for the player to influence, which is the Influence Network's job (DEMOCRACY_NARRATIVE.md).

**Satire pairing (so it stays even):** FFM is the "virtue" brand, HHU the "tradition" brand, MFL the "market" brand, PFF the "outrage" brand and ESP the "technocracy" brand. Each is mocked for the same sin: **selling its stated principle to the highest bidder**.

### 6.7 TV stations (three)

| Station | Owner | Mascot | Slogan | Stated mission | Real function | Host / face | What it sells | How to buy/flip |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| **MizzleTV** | Beacon Group (Lionel Beaconsfield) | **Marty Microphone** | "News With a Concerned Smile" | Balanced, family-friendly news | Sells the narrative to sponsors; soft focus on whoever pays | Mandy Teleprompt, *The Night Bulletin* | Primetime narrative, "Green Beacon" endorsements | M4 purchase (SYSTEM_INFLUENCE §8.3); cheaper "sponsorship" route |
| **AlarmNews 24** | Clickbait Media | **Siren Sally the Alarm Bell** | "Something Is Happening, Probably Terrible" | 24-hour breaking news | A permanent state of alarm that boosts ratings and polling volatility | Anchors "Panic & Co." | Scandal amplification, outrage cycles | **PROPOSAL:** M4 variant (cheaper, riskier; raises Exposure from scandals) |
| **Public Channel One (PC1)** | The Government | **Penny Publicus the Coin** | "Your Money, Your Channel, Our Programme" | Public-service broadcasting | Huge budget, tiny audience; programmes like *Citizens Talk to Citizens About Citizens* | Host Humphrey Hush | Neutral-sounding legitimacy; budget favours | **Cannot be bought:** influenced through the minister (Tier 4) or budget laws (PROPOSAL) |

**Satire boundary:** the target is the *format* (alarm, spin, subsidised blandness), never a group of viewers.

### 6.8 The Assembly (Parliament)

- **Name:** the Assembly, sitting in the **Assembly Palace** on Assembly Hill (see CITY §6.9).
- **Mascot:** **Quorum Quail** — a quail that is present only when a quorum is needed.
- **Slogan:** "Every Voice, Eventually."
- **Stated purpose:** represent the citizens and make good laws.
- **Real function:** the real votes are cut in the **Coalition Café** and the **Corridor of Handshakes**; the chamber is where results are announced.
- **Procedures (satire):** the **Order Paper** (80 pages, 3 items), **Question Time** (answers not required), the **Committee of Committees**, and the **Filibuster Hour** (a 14-hour speech about the length of speeches).
- **Speaker:** **Madam Speaker Hortense Gavel** — "Order! Order! (Optional)".
- **Seats:** 100 (placeholder); five parties; majority 51.
- **What it sells to the player:** votes, committee seats, amendments ("riders"), repeal, and post-election cabinet slots.
- **How the player buys/flips it:** per MP, per bloc or per party (see DEMOCRACY_NARRATIVE.md §5). The player never "owns" the Assembly: they rent it.

---

## 7. Endings and consequences

### 7.1 MVP endings (Old Docks)
| Ending | Condition | Result |
| --- | --- | --- |
| **Dockmaster** (default) | Debt paid, Syndicate reputation ≥ 20 (M4) | "Dockmaster" status; the envelope from the Downtown Cartel; hook to Downtown. |
| **The Estuary** (soft fail) | Second missed debt deadline (after the one grace extension) | Accepted with changes (NARRATIVE_REVIEW_v0.2, P-11): non-graphic card, then an offer to reload the day-5 autosave. Card text: *"THE ESTUARY. Victor's cheque bounced. So did Victor's reputation. Uncle Bertie sold the debt to a nicer man with a worse boat. Nobody saw Victor in Old Docks again, which the Fair Tide Plan counted as 'one fewer person in housing need'."* Button: **"Reload day 5"**. |

### 7.2 Full-game endings and Director Haloway's fate
At the end of Act 4, the **Public Hearing** (televised) lets the player decide **Director Cecily Haloway's fate**. This choice is combined with the existing endings in SYSTEM_INFLUENCE §5.3 and does not replace their conditions.

| Fate (player choice) | What happens | Typical ending it supports | Conscience / Exposure (placeholder) |
| --- | --- | --- | --- |
| **Expose her** | Victor reveals the container file. Haloway falls; MOVE is "restructured" into "MOVE 2.0" with the same staff and a new mascot. | **Benefactor Godfather** (needs Conscience ≥ 50, The Chains dismantled) or **Dirty Hands** if Exposure is 100 | Conscience +15; Exposure −10 (if file clean) |
| **Replace her** | Victor becomes the Plan's "patron". Haloway becomes his deputy and the new mascot for "Accountable Virtue". | **I Am the State** | Conscience −10; Exposure +10 |
| **Protect her** | Victor buries the file; Haloway is kept as the public face. She owes him everything and says so in every speech. | **I Am the State** (with a fragile epilogue) or **Clean Exit** | Conscience −5; Exposure −5 (needs a bought outlet) |
| **Betrayal modifier** | If Bertie betrays Victor and the player did not pre-empt it, the container file is **not** available: the **Expose** option is locked unless a backup copy exists (A2-8). | — | See §7.5 |

*All values are PROPOSALS — needs Game Designer approval.*

### 7.3 Existing endings (SYSTEM_INFLUENCE §5.3)
| Ending | Condition (existing) | Story beat (Tone B) |
| --- | --- | --- |
| **I Am the State** | Tier 4 + Exposure < 40 for 7 days (or < 60 with Beacon Group) | Victor governs through a minister who "takes his calls first". The city keeps working on paper. The closing newspaper front page is the nicest ever written about him; a parade passes under his window. |
| **Benefactor Godfather** | Tier 4 + Conscience ≥ 50 + The Chains dismantled | Victor rebuilds the quay and funds Mrs. Ladle's kitchen with the same corrupt money. Ambiguous. |
| **Dirty Hands** | Exposure hits 100 with Tier 3/4 active | Mega-trial: "The Trial of the Century" (a banner sponsored by Beacon Group). Epilogue in prison or on the run. |
| **Clean Exit** | After Tier 2, sell the network and flee | A one-way ticket and a small, sad bar abroad. Score from total laundered. |

### 7.4 Consequences of drugs and corruption (mandatory)
**Drugs:**
- **MVP (flavour + light mechanics):** repeat customers' orders reveal what the product does to their lives (late rent notices, a missed shift, a note to the Square Soup Kitchen). The Mizzle Courier headline screen reflects what the player sells. *(Daily headline screen = PROPOSAL.)*
- **Post-MVP:** selling Rust Dust and Harbor Ice at volume changes the district: closed shutters, higher demand but lower prices, more ambulance props, a **Neighbourhood Condition** meter. *(PROPOSAL; QUESTS §6.)*
- Uncle Bertie, Mrs. Ladle and Officer Blinkwell all have lines that react to the product tier.

**Corruption:**
| Player action | Story/world consequence |
| --- | --- |
| Buy an officer | Blinkwell becomes dependent; if exposed he becomes a witness (SYSTEM_INFLUENCE §3.1). |
| Pass *Police Budget Cut* | Fewer patrols, but the Courier reports break-ins; Heat down, neighbourhood trust down. |
| Pass *Harbor Tax Break* | Cheap materials for the player, but the Port Cooperative cuts maintenance: the Old Docks crane fails later. |
| Rigged harbour-works contract (Tier 4) | **New Quay** is built cheap and starts to crack; RE-18 changes Old Docks. |
| Rigged hospital contract | Conscience −25 and a headline about waiting times. |
| **Emergency Logistics (ambulance route)** | Every siren use raises the Hospital Waiting List; the Courier blames the player (see §11). |
| Buy a journalist, then break the promise | Whistleblower (§8.5): the story returns. |
| Ignore The Chains | The faction grows, Conscience −20, bad endings locked (SYSTEM_INFLUENCE §6). |

### 7.5 Uncle Bertie Bonds's betrayal (Act 4)
**The reveal.** Bertie's "debt" was a MOVE-funded "Community Resilience Loan". MOVE needs a scapegoat who stays too busy to talk. Bertie has been reporting to Director Haloway since the prologue (the photo, the pen). He is not a villain: he is a man who owes someone bigger and has run out of time.

**The beat (just before the Public Hearing).** Bertie visits The Crooked Anchor (closed for the occasion), pours Victor a drink and says: *"I was going to tell you, but I filled in the form and it said I couldn't."* He gives MOVE the **container file** and Victor's ledger in exchange for his own loan being written off.

**The hidden story flag (accepted with changes, review P-25 / C14).** The betrayal does **not** use the Loyalty rule (SYSTEM_INFLUENCE §4.2 makes contacts informants only at Loyalty < 20). It runs on a hidden **story** flag instead:
- `bertie_informant = true` from the prologue. It is never shown in the Contacts app, and Loyalty, gifts, payments and bribes cannot change it.
- Only **"Confront Bertie"** (A3-10) can change it: **Turn him** or **Cut ties** sets it to false (no betrayal); **Keep him close** leaves it true and sets `bertie_warning = true` (1-day warning before A4-6).
- At the start of Act 4, if the flag is still true, A4-6 fires before the Public Hearing. The effects below reuse the existing informant effects; only the trigger is scripted.

**Mechanical consequences (placeholders mapped to existing informant rules, SYSTEM_INFLUENCE §4.2):**
- **+25 Exposure immediately**, and next day **one front or the hideout is raided** (existing "informant" effect).
- **The Crooked Anchor is shut** (the tutorial tavern becomes a locked door with a MOVE sticker).
- The **Expose** option at the Hearing is locked unless the player holds a backup copy (A2-8) or pre-empted the betrayal.
- Bertie's choices after betrayal (existing options for informants, §4.2–4.3): **Buy him back** (3× upfront cost; he returns but is "owned"), **Hand him to the ACU** (Exposure −20, network Loyalty −15), **Make him leave town** (Conscience −10).
- The Loyalty tools (gifts, raises, Loyalty-based informant checks) never fire for Bertie; he is excluded from random informant rolls so he only betrays once, in A4-6.

**Pre-empting it ("Confront Bertie", accepted with changes, review P-25):** with 3 or more clues (B1–B10) the player can confront him at the end of Act 3. Outcomes: **(a) Turn him** (Bertie feeds MOVE false files, Exposure −10, Victor gets a backup copy), **(b) Cut ties** (Conscience −5, no betrayal), or **(c) Keep him close** (betrayal still happens but with a 1-day warning).

---

## 8. Satire pillars (what we always poke)

1. **The Seal Market** — a certificate you pay for to prove you don't need paying for certificates.
2. **The Report Economy** — output measured in pages, not outcomes.
3. **The Consultation Loop** — a decision taken, then asked about.
4. **The Euphemism Treadmill** — bribes, fines and layoffs renamed every quarter.
5. **Selective Enforcement** — rules strict for small stalls, flexible for large firms.
6. **The Gala and the Parade** — the most expensive event is always the one for "raising awareness".
7. **The Headline Market** — newsrooms with "impact" sponsors.
8. **Paperwork vs Fraud** — honest people drown in stamps; grifters use the automatic payout (§11).

---

## 9. Side quest ideas (full versions in QUESTS.md)

| # | Name | Scope | Idea |
| --- | --- | :---: | --- |
| 1 | **The Midnight Consultant** | MVP | MOVE manager Gary Stakeholder orders a big batch at night at the Square. |
| 2 | **Mrs. Ladle's Kitchen** | MVP | A genuine need: help a soup kitchen get supplies the licensing office keeps blocking. |
| 3 | **The Stamp** | MVP | Foreman Rudy's crane is stopped by an audit; the only way is Ethel Stampwell's stamp: 8 months officially, 8 minutes with a coffee. |
| 4 | **Community Policing Day** | MVP | The HPD stages a photo-op with Officer Wagsworth; hide the deliveries behind the cameras. |
| 5 | **The Participatory Panel** | MVP | Victor "participates" in a consultation with a prepared set of answers. |
| 6 | **Limited Edition Virtue Seal** | post-MVP | Buy a seal for the laundromat; the certifier also certified The Chains' front. |
| 7 | **The Inclusive Bike Lane** | post-MVP | A bike lane never finished becomes a patrol-free route. |
| 8 | **The Impact Gala** | post-MVP | Attend the foundation's gala as a donor. |
| 9 | **The Helpline** | post-MVP | Recover a document through an outsourced phone tree. |
| 10 | **The Fixed Bout** | post-MVP | Underground fights where the outcome can be bought. |

## 10. Satire-linked random events (full list in RANDOM_EVENTS.md)
1. **RE-01 No-Cars Inclusion Day** — closed avenues, rerouted patrols.
2. **RE-02 Mandatory Workshop** — HPD patrols attend a bias workshop.
3. **RE-03 Youth Cheque Day** — The Rust Crew receive a grant and over-expand.
4. **RE-04 Ribbon-Cutting** — a 40 m bike lane ending at a wall.
5. **RE-06 Debate Panel** — a debate blocks the Square.
6. **RE-12 Hero of Inclusion Award** — buy a plaque; Exposure down (existing donation rule).
7. **RE-13 Seal Audit** — buy a seal for fronts.
8. **RE-21 The Audit Finds No Purpose** — an auditor is satisfied because nobody has one.
9. **RE-22 The Pluralism Score** — the Official Truth Regulator rates a story with smiley faces (text-only flavour).
10. **RE-41 The Golden Recycling Booth** (MVP) — a 300,000 WKC smart bin whose lid does not open.

---

## 11. Trends-derived systems and content (briefing of 13 Dec; all in Tone B)

**Rule:** real news is inspiration only. Everything is a fictional parody with invented names; no allegations about real people.

| # | Idea (trend) | In Port Mizzle | Scope | Where |
| :-: | --- | --- | :---: | --- |
| T1 | **Rubber stamp clerk** (trend 2) | **Ethel Stampwell**'s stamp outranks the Mayor. 8 months officially, 8 minutes "with a coffee". The queue was built to make shortcuts profitable. Target: the stamp, never applicants. | MVP quest | QUESTS SQ-M3 |
| T2 | **Conflict of Interest Commission** (trend 1) | A commission that is "being installed" (scaffolding, plastic plant); each in-game week it asks for a new form and never opens. | post-MVP | QUESTS A2-9, RE-23 |
| T3 | **Grant by page count + Impact Director** (trend 3) | The **Fund for Innovation in Boats That Do Not Float** pays by PDF pages. Gary Stakeholder measures impact in Impact Reports. | post-MVP | QUESTS A2-4, RE-21 |
| T4 | **Paperwork vs Fraud** (trends 2 + 8, US-1, US-2) | **System proposal:** honest citizens drown in stamps; grifters exploit automatic payouts (ghost subscribers paid per form; real payslips rejected while a street notary's declaration is accepted). | post-MVP system | QUESTS §6 P-17, A2-10, A2-11 |
| T5 | **Emergency Logistics** (trend 5) | A route using disguised "ambulances" (cartoon vans painted as mascots) that ignores traffic and checkpoints; every siren use raises the Hospital Waiting List and the Courier blames the player. | post-MVP | QUESTS A3-9, RE-24 |
| T6 | **Premium Pink** (trend 6) | A mystery product whose real effects are hidden until sold; customers rate by colour and label ("it's pink, it must be artisanal"). | post-MVP | QUESTS P-18, A2-12 |
| T7 | Lighter extras | The **Pluralism Score** (trend 4), **Mizzle Oracle** chatbot (US-4), **The Helpline** (trend 8), **The Fixed Bout** (US-6), **Penthouse metadata** (trend 7), **Precursor reclassification** (US-3), **Shelter Fund** (US-5), **visible odds** and a **Mizzle-gram feed** (design trends) | post-MVP | QUESTS §5, RANDOM_EVENTS, QUESTS §6 |

---

## 12. Rename table (old PT / GDD name → new EN name)

> For the **Game Designer**: update the GDD, README and SYSTEM_INFLUENCE with these names. The "old name" column is the only place Portuguese names remain in docs/narrative/. **Proposal P-16 (Portuguese in-world names) is reversed**: everything is English now.

| Type | Old name (PT / GDD) | New name (EN) |
| --- | --- | --- |
| Place | Porto-Bruma | **Port Mizzle** |
| District | Docas Velhas | **Old Docks** |
| District | Baixa | **Downtown** |
| District | Cinzeira | **The Cinders** |
| District | Colina da Assembleia | **Assembly Hill** |
| District | Alto do Farol | **Beacon Heights** |
| District | Quinta das Neblinas | **Misty Meadows** |
| Faction | Os Ferrugem | **The Rust Crew** |
| Faction | Os Correntes | **The Chains** |
| Faction / company | Grupo Farol | **Beacon Group** |
| Faction | Sindicato das Docas / Dock Syndicate (GDD) | **Dock Syndicate (unchanged)** |
| Faction | Cartel da Baixa / Downtown Cartel (GDD) | **Downtown Cartel (unchanged)** |
| Faction | Polícia Marítima Portuária (PMP, GDD: Harbor Police) | **Harbor Police (HPD)** |
| Faction | Unidade Anticorrupção (ACU) | **Anti-Corruption Unit (ACU, unchanged)** |
| Institution | AMEI (Agência Municipal para a Equidade e o Impacto) | **MOVE — Municipal Office for Virtue, Equity and Metrics** |
| Programme | Plano Maré Justa | **Fair Tide Plan (FTP)** |
| Term | A Indústria da Virtude | **The Virtue Industry** |
| Term | Selo de Virtude | **Virtue Seal** |
| Term | Subvenção de Impacto | **Impact Grant** |
| Term | Painel Participativo | **Participatory Panel** |
| Term | Relatório de Impacto | **Impact Report** |
| Term | Escuta Ativa | **Active Listening** |
| Term | Contribuição para a Inclusão | **Inclusion Contribution** |
| Outlet | Correio da Bruma | **The Mizzle Courier** |
| Outlet | Bruma Sem Filtro | **Mizzle Unfiltered** |
| Outlet | Rádio Estuário FM | **Estuary FM** |
| Outlet | BrumaTV | **MizzleTV** |
| Show | Jornal da Noite | **The Night Bulletin** |
| Show | Bom Dia, Estuário | **Good Morning, Estuary** |
| Location | Taberna Âncora Torta (GDD: Crooked Anchor) | **The Crooked Anchor** |
| Location | Armazém 4B (README) | **Warehouse 4B** |
| Location | Fornecedor do Cais (README) | **Dock Supplier** |
| Location | Praça / Bairro Operário | **the Square / Workers' Quarter** |
| Location | Câmara Municipal | **City Hall** |
| Location | Cozinha Solidária da Praça | **Square Soup Kitchen** |
| Location | Cooperativa Portuária | **Port Cooperative** |
| Group | Coletivo Ferrugem Criativa | **Creative Rust Collective** |
| Front | Espuma Fina (laundromat) | **Fine Foam** |
| Front | Chapa & Pintura (body shop) | **Panel & Paint** |
| Front | Maré Alta (restaurant) | **High Tide** |
| Company | Sequeira & Associados — Resiliência Estratégica | **Sleekman & Associates — Strategic Resilience** |
| Company | Correntes Talento & Logística, Lda. | **Chain Link Talent & Logistics Ltd.** |
| Organisation | Fundação Horizonte Plural | **Plural Horizons Foundation** |
| Organisation | Instituto Mar de Possibilidades | **Sea of Possibilities Institute** |
| Landmark | Cais Novo | **New Quay** |
| Landmark | Torre AMEI / Torre Farol | **MOVE Tower / Beacon Tower** |
| Landmark | Palácio da Assembleia | **Assembly Palace** |
| Landmark | Ministério da Coesão, Equidade e Narrativa | **Ministry of Cohesion, Equity and Narrative** |
| Meter | Condição do Bairro (my proposal P-05) | **Neighbourhood Condition** |
| Character | Vasco "Mãos Limpas" Mendes (protagonist) | **Victor "Clean Hands" Washburn** |
| Character | Tio Brito (Uncle Brito) | **Uncle Bertie Bonds** |
| Character | Mestre Rui | **Foreman Rudy Rigg** |
| Character | Rato | **Ratchet** |
| Character | Dona Ilda | **Mrs. Ida Ladle** |
| Character | Agente Sousa | **Officer Barry Blinkwell** |
| Character | Dra. Matilde Carvalhais | **Dr. Mathilda Grantham** |
| Character | Inês Valadares | **Iris Steadfast** |
| Character | Dra. Cecília Montenegro-Lage | **Director Cecily Haloway** |
| Character | Leopoldo Farol-Mendonça | **Lionel Beaconsfield** |
| Character | Dr. Álvaro Sequeira | **Dr. Alistair Sleekman** |
| Character | Comissário Anselmo Pires | **Commissioner Percy Pressley** |
| Character | A Tesoureira | **The Treasurer** |
| Character | Eurico Valente-Prata | **Eugene Silverlining** |
| Character | Sónia Beirão | **Sonia Sealwright** |
| Character | Dr. Gaspar Neves | **Gary Stakeholder** |
| Character | Presidente da Câmara Hélder Cordeiro-Neves | **Mayor Hector Ribbonsnip** |
| Character | Sebastião Gouveia | **Inspector Stanley Stampley** |
| Character | Vereador Nuno Taveira | **Councillor Norman Cone** |
| Character | Vereadora Sandra Pestana | **Councillor Sandra Safestreet** |
| Character | Dr. Rodrigo Lobo-Tavares | **Dr. Roderick Lobb** |
| Character | Lurdes Albuquerque | **MP Lorna Ballot** |
| Character | Filipe Bastos | **MP Phil Backbench** |
| Character | Fernando Castelo-Branco | **Minister Ferdinand Whitecastle** |
| Character | Beatriz Serra | **Prime Minister Beatrice Summit** |
| Character | Duarte Salgueiro | **Dudley Clickbait** |
| Character | Armando Quaresma | **Arnold Quill** |
| Character | Marta Vilar-Sousa | **Mandy Teleprompt** |
| Character | Zé Lopes | **Joe Morningside** |
| Character | Dona Ermelinda (trends briefing) | **Ethel Stampwell** |
| Mission | Sete Dias / O Dealer / O Fixer / O Lobista / O Estado | **Five Days (first draft: Seven Days) / The Dealer / The Fixer / The Lobbyist / The State** |
| Mission | Doze Carimbos | **The Stamp (SQ-M3)** |
| Mission | O Envelope | **The Envelope** |
| Proposal | P-16 (in-world Portuguese names for English-labelled entities) | **REVERSED: the rule is now English everywhere (see §12)** |

The table above covers every Portuguese name found in the GDD, README and SYSTEM_INFLUENCE.

---

## 13. Open questions for Homolander
- **Q1 Mascot intensity:** (a) light (a few signature mascots), (b) medium (mascot per institution, parades), (c) full theme-park overload.
- **Q2 Paperwork vs Fraud scope:** (a) MVP-lite (only The Stamp in Old Docks), (b) full post-MVP system, (c) MVP-lite plus the "proof of employment" mini-system.
- **Q3 Bertie's betrayal tone:** (a) tragic and sympathetic, (b) cold and corporate, (c) comic-pathetic (he apologises with a form).
- **Q4 Premium Pink:** (a) post-MVP product, (b) a late MVP "mystery batch" quest, (c) cut.

---

## 14. Change log
- **2026-12-18 (narrative v0.7):** the OTR is flavour only (§3.2, §10): RE-22 and RE-28 are text-only, with no pluralism score (review P-19). New from the 18 Dec trends: Deputy Mayor Miles Perdiem and City Comptroller Dudley Ledger (QUESTS SQ-P18, SQ-P19).
- **2026-12-16 (narrative v0.6):** Bertie's betrayal now runs on a hidden story flag (`bertie_informant`) independent of Loyalty, with a hidden clue counter and no tracker UI yet (§5.2, §7.5; review P-25, C14).
- **v0.3 (2026-12-13):** added civic/commercial building catalogue (CITY §6), five satirical parties, three TV stations and the Assembly (§6.6–6.8), ten mission givers with chains (§5.7, QUESTS §3b) and the democracy narrative (DEMOCRACY_NARRATIVE.md).
- **v0 (2026-12-13):** first draft.
- **v0.2 (2026-12-13):** Tone B applied; Haloway's fate is a choice at the Public Hearing; the word "woke" only in Woke Coin; Bertie betrayal and foreshadowing; everything renamed to English with a rename table; trends integrated (§11).
