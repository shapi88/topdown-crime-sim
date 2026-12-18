# Quests — Main Missions and Side Quests

> **Status:** v0.7 draft — pending Homolander review  
> **Owner:** Narrator (narrative) · **Date:** 2026-12-18  
> **Read with:** [GDD_MVP.md](../design/GDD_MVP.md) · [SYSTEM_INFLUENCE.md](../design/SYSTEM_INFLUENCE.md) · [trends/2026-12-13.md](./trends/2026-12-13.md) · [trends/2026-12-14.md](./trends/2026-12-14.md) · [trends/2026-12-15.md](./trends/2026-12-15.md) · [trends/2026-12-16.md](./trends/2026-12-16.md) · [trends/2026-12-18.md](./trends/2026-12-18.md) · [NARRATIVE_REVIEW_v0.2.md](../design/NARRATIVE_REVIEW_v0.2.md)  
> **Language rule (Homolander, 13 Dec 2026):** everything in docs/narrative/ is in English, including names of places, factions, characters and in-world terms. Old names appear only in the rename table (STORY_BIBLE §12). The currency stays **Woke Coin (WKC)**.  
> **Scope rule:** MVP = Old Docks only. Everything else is marked **post-MVP**. All numbers are placeholders for the Game Designer to tune.

---

## 1. Format and rules

Every mission states **objective**, **location** (district and POI from GDD §6 / CITY.md), the **mechanics it uses** and the **reward in WKC and/or the effect on Heat and Exposure**. All numbers are placeholders for the Game Designer. Where a quest needs a new mechanic or changes a number it carries a **PROPOSAL — needs Game Designer approval** line.

**Tone B (absurdist cartoon):** mascots, parades and ribbon-cuttings decorate the quests; Victor is the straight man. The causes and the citizens are never the joke; the institutions are.

Content rules for all quests: no human trafficking gameplay; The Chains content is text-only and off-screen; the player never profits from it; fake documents are fictional financial fraud; the satire targets institutions, hypocrisy, opportunism and bureaucracy and never identity groups; drugs and corruption have story consequences.

Trend-derived quests (from docs/narrative/trends/2026-12-13.md) are fictional parodies with invented names and no allegations about real people: **SQ-M3, A2-4, A2-9, A2-10, A2-11, A2-12, A3-9, SQ-P7 to SQ-P11**. From docs/narrative/trends/2026-12-14.md: **SQ-P12 to SQ-P14**. From docs/narrative/trends/2026-12-15.md: **SQ-P15, SQ-P16**. From docs/narrative/trends/2026-12-16.md: **SQ-P17**. From docs/narrative/trends/2026-12-18.md: **SQ-P18, SQ-P19**.

---

## 2. MVP — Act 0 and Act 1: The Dealer (Old Docks only)

#### M0 — Five Days (prologue, non-playable text)
- **Scope:** MVP (Old Docks)
- **Giver:** Uncle Bertie Bonds
- **Location:** The Crooked Anchor (north-east of Old Docks)
- **Objective:** Read the ultimatum, take the key to Warehouse 4B and the Junker sedan. No gameplay beyond walking to the hideout.
- **Mechanics used:** Intro text; spawn at Warehouse 4B with 150 WKC and the Junker (GDD §3.4, §5.3).
- **Reward / effect (WKC, Heat, Exposure):** Starting 150 WKC. No Heat. No Exposure.
- **Story beat / consequence:** Introduces the 2,500 WKC debt and the ultimatum: due at the end of in-game day 5 (GDD §3). If missed, Bertie grants one extension (+2 days, debt 3,000 WKC, SYSTEM_ECONOMY_MARKET §9); a second miss shows "The Estuary" card (STORY_BIBLE §7). Bertie, deadpan, under a banner of Lumi the Lighthouse: "You'll sign nothing. You've already signed enough." **Seed B1:** a framed photo on the tavern wall with a cropped-out handshake.

#### M1 — First Batch (GDD M1)
- **Scope:** MVP (Old Docks)
- **Giver:** Uncle Bertie (pager)
- **Location:** Dock Supplier (south-centre) → Warehouse 4B (west-centre)
- **Objective:** Buy 3× mat_folha and 1 packaging pack (mat_saco ×5); produce and package 3 doses of Dock Weed.
- **Mechanics used:** Restock → Produce → Package (GDD §2). Cost 3×20 + 15 = 75 WKC; 3 packaged doses ≈ 3×60 = 180 WKC of stock.
- **Reward / effect (WKC, Heat, Exposure):** No direct WKC; stock worth ≈ 180 WKC. Heat 0.
- **Story beat / consequence:** Foreman Rudy Rigg sells "no questions, if the form is stamped". First sight of the dead crane with a cartoon-smile mascot and a MOVE banner.

#### M2 — Hot Delivery (GDD M2)
- **Scope:** MVP (Old Docks)
- **Giver:** Phone — first customers
- **Location:** Workers' Quarter and Square (north)
- **Objective:** Accept 2 orders and deliver them before the time limit.
- **Mechanics used:** Orders, time limit, customer loyalty (declining lowers loyalty), Heat if seen by police (GDD §2, §4.1).
- **Reward / effect (WKC, Heat, Exposure):** Order payouts (≈ 60–80 WKC per dose, placeholder). Sale seen by a patrol: +35 Heat / Level 1.
- **Story beat / consequence:** Customers speak in jargon ("I'm in a transition phase"). A Parade of Pilots crosses Station Avenue and briefly blocks a road.

#### M2b — Corner Tax (optional; GDD character notes on Ratchet)
- **Scope:** MVP (Old Docks)
- **Giver:** Ratchet (The Rust Crew)
- **Location:** Workers' Quarter — north alleys
- **Objective:** Ratchet asks for a "corner tax" mid-MVP. Choose: pay, or refuse and keep delivering in the north.
- **Mechanics used:** The Rust Crew relationship (starts −10, GDD §5.2); rival bikes/cars intimidate customers or steal deliveries if the player sells too much in the north without reputation.
- **Reward / effect (WKC, Heat, Exposure):** Pay: −100 WKC (placeholder), no interference for 1 in-game day. Refuse: no cost; The Rust Crew interferes with north deliveries until Syndicate reputation ≥ 10.
- **Story beat / consequence:** Ratchet's crew holds a Youth Grant ("Creative Rust Collective"); he invoices the tax with a receipt and a sticker of Sally the Seal. Refusing escalates the faction's flavour text.
- **PROPOSAL — needs Game Designer approval:** Syndicate reputation ≥ 10 as a way out is a new threshold; the amount and duration are placeholders.

#### M3 — Heat on Your Back (GDD M3)
- **Scope:** MVP (Old Docks)
- **Giver:** Auto-trigger on a night delivery
- **Location:** Night: Station Avenue → alleys → Warehouse 4B
- **Objective:** A patrol interrupts a night delivery (forced Level 1). Lose them through the alleys and return to 4B.
- **Mechanics used:** Wanted Level 1: 1 patrol, 15 s cool-down out of line of sight; night +20% payout; alleys (2 tiles) block patrol cars; BUSTED after 3 s pinned (GDD §4).
- **Reward / effect (WKC, Heat, Exposure):** Success: Heat back to 0, delivery bonus (+20% night). Fail: stock confiscated, fine = 20% of cash (min 100 WKC), respawn at the HPD Station.
- **Story beat / consequence:** Commissioner Percy Pressley on the radio: "Community policing: we listen before we arrest, and sometimes instead of."

#### M4 — Dockmaster (GDD M4)
- **Scope:** MVP (Old Docks)
- **Giver:** Uncle Bertie Bonds
- **Location:** Warehouse 4B (upgrade), South Quay (Syndicate), The Crooked Anchor (payment)
- **Objective:** Buy Chem Workbench Lv. 2 (450 WKC), reach Dock Syndicate reputation ≥ 20 and hand 2,500 WKC to Uncle Bertie.
- **Mechanics used:** Upgrades, Syndicate reputation (undefined scale — see §7 C5), debt payment (GDD §3.4, §5.5).
- **Reward / effect (WKC, Heat, Exposure):** −2,500 WKC (debt) and −450 WKC (workbench). Unlocks Dockmaster status, Harbor Ice and the Exposure meter's first appearance (SYSTEM_INFLUENCE §2).
- **Story beat / consequence:** Bertie tears up the IOU **but keeps the pen** (B2, engraved MOVE) and insists on payment "through Fair Tide Plan rails, to keep things clean" (B3).

#### M5 — The Envelope (MVP closing hook)
- **Scope:** MVP (Old Docks)
- **Giver:** Downtown Cartel courier
- **Location:** The Crooked Anchor
- **Objective:** Open an envelope containing a Social Impact Certificate for the vanished container, signed by MOVE. End of demo; Add to Wishlist screen.
- **Mechanics used:** Narrative card only; sets a post-MVP flag (Downtown unlock).
- **Reward / effect (WKC, Heat, Exposure):** No WKC. Heat 0. Exposure 0. Sets hook flag.
- **Story beat / consequence:** The container never vanished: it was "redeclared". Dr. Alistair Sleekman's card: "We'd like to discuss a partnership." The courier greets Bertie by first name (B5).

## 3. MVP side quests (Old Docks only)

#### SQ-M1 — The Midnight Consultant
- **Scope:** MVP (Old Docks)
- **Giver:** Phone order from Gary Stakeholder (MOVE manager)
- **Location:** Warehouse 4B → Square (night)
- **Objective:** Deliver a large batch of packaged Dock Weed to the Square at night before the time limit.
- **Mechanics used:** Orders with higher quantity, night bonus (+20%), patrols on avenues (GDD §2).
- **Reward / effect (WKC, Heat, Exposure):** Order payout with +20% night bonus plus a tip (placeholder 100 WKC). If seen by an officer: +35 Heat / Level 1.
- **Story beat / consequence:** Gary pays quickly and asks for a receipt for "stakeholder engagement", then a second receipt for the first receipt. He returns post-MVP as a MOVE contact.

#### SQ-M2 — Mrs. Ladle's Kitchen
- **Scope:** MVP (Old Docks)
- **Giver:** Mrs. Ida Ladle
- **Location:** Dock Supplier → Square
- **Objective:** Carry three sacks of rice and a gas bottle to the Square Soup Kitchen before lunch. The licence for the cart has been "under review" for 14 months.
- **Mechanics used:** Timed delivery using the same drive-and-deliver system; customer loyalty (existing).
- **Reward / effect (WKC, Heat, Exposure):** No WKC (she cannot pay). Customer loyalty up in the Square (existing stat). Heat 0.
- **Story beat / consequence:** The sincere character. In a cartoon city she is the only one whose problem is real. Victor does not joke.
- **PROPOSAL — needs Game Designer approval:** Non-product cargo (rice, gas bottle) in the order system; optional "Mrs. Ladle's tip": once per day, a warning that an HPD patrol is entering the Square.

#### SQ-M3 — The Stamp (8 months, or 8 minutes with a coffee)
- **Scope:** MVP (Old Docks)
- **Giver:** Foreman Rudy Rigg
- **Location:** South Quay (crane) → Neighbourhood Service Counter at the Square → The Crooked Anchor
- **Objective:** Rudy's crane is stopped by a compliance audit that needs a stamp. Officially the wait is 8 months. Ethel Stampwell at the counter says: "With a coffee, 8 minutes." Find out why the queue is built to make shortcuts profitable: get the stamp (buy a coffee, 5 WKC, placeholder) or take the long way (12 forms before the offices close at dusk).
- **Mechanics used:** Day/night cycle (5 min day / 3 min night); route planning; Syndicate reputation.
- **Reward / effect (WKC, Heat, Exposure):** Coffee route: +5 Syndicate reputation (placeholder), −5 WKC. Long route: +8 Syndicate reputation, +150 WKC from Rudy (placeholder). Heat 0 unless driving recklessly.
- **Story beat / consequence:** Ethel's stamp outranks the Mayor's signature (a ribbon-cutting is delayed until she stamps the ribbon). The twist: the official queue exists to make the coffee profitable. **The joke targets the stamp and the queue; the citizens in line are generic and unlabelled.**
- **PROPOSAL — needs Game Designer approval:** Quest items (stamps), a Neighbourhood Service Counter POI at the Square (CITY §2.5), and a "coffee" interaction.

#### SQ-M4 — Community Policing Day
- **Scope:** MVP (Old Docks)
- **Giver:** Event (RANDOM_EVENTS RE-02) / phone
- **Location:** Station Avenue, HPD Station
- **Objective:** The HPD stages a photo-op at noon with the inflatable mascot Officer Wagsworth. Deliver 3 orders to the north-east while patrols stand in front of cameras.
- **Mechanics used:** Patrol routes, Wanted Level, order time limits (GDD §4).
- **Reward / effect (WKC, Heat, Exposure):** Order payouts; low Heat during the window. If a patrol sees the sale: Level 1.
- **Story beat / consequence:** Commissioner Pressley hands out "Listening Certificates" to children and to Wagsworth; the cameras do not point at the avenue.
- **PROPOSAL — needs Game Designer approval:** Scripted temporary patrol reduction (event scheduler — §6 P-04).

#### SQ-M5 — The Participatory Panel
- **Scope:** MVP (Old Docks)
- **Giver:** MOVE facilitator at the Square
- **Location:** Square
- **Objective:** Attend a 3-minute consultation panel (talk to the facilitator, answer the questions with the "approved vocabulary").
- **Mechanics used:** Dialogue choices (choose the correct jargon); no new system.
- **Reward / effect (WKC, Heat, Exposure):** No WKC (the participation stipend was rejected, NARRATIVE_REVIEW_v0.2 P-10). A "clearance sticker" flavour item and a rumour: the facilitator mentions which corner the HPD will "consult" tomorrow. Heat +0; Exposure 0.
- **Story beat / consequence:** Everybody agrees; the bench will be teal. Results in 2031. Sally the Seal gives a thumbs-up.
- **PROPOSAL — needs Game Designer approval:** sticker flavour item only (no income, no mini-game).

## 3b. Story mission givers and their first chains (v0.3)

> Ten givers, three missions each. Six are **MVP (Old Docks)**; four are **post-MVP**. Missions reuse existing mechanics; anything new is flagged. Tone B (cartoon): mascots and slogans decorate the chains; the sincere characters (Mrs. Ladle, Dr. Plaster, Iris) are never the joke. All numbers are placeholders.

| Giver | Chain | Location | Scope | Missions |
| --- | --- | --- | :---: | --- |
| **Uncle Bertie Bonds** | Bertie's Books | The Crooked Anchor, Old Docks (north-east) | MVP | BB-1 Collection Day → BB-2 Frame It → BB-3 A Quiet Word at the Station |
| **Foreman Rudy Rigg** | Crane Credentials | South Quay / Cranes, Old Docks | MVP | RR-1 The Stamp (8 months, or 8 minutes with a coffee) → RR-2 Container 4417 → RR-3 The Safety Inspector's Lunch |
| **Mrs. Ida Ladle** | The Soup Licence | Square Soup Kitchen, Old Docks Square | MVP | IL-1 Mrs. Ladle's Kitchen → IL-2 Twelve Forms in Triplicate → IL-3 Opening Day |
| **Ratchet** | Corner Tax | Workers' Quarter / Megaphone Barn edge, Old Docks (north) | MVP | RC-1 Corner Tax → RC-2 Mural Dispute → RC-3 Receipts, Please |
| **Captain Chip Burnside** | Pressure Pending | Old Docks Fire Hall, Old Docks (north-centre-east) | MVP | CB-1 Pump Parts → CB-2 Fire Drill Day → CB-3 The Certificate for the Certificate |
| **Dr. Penny Plaster** | The Waiting Room | Harbour Health Centre, Old Docks (north-west-centre) | MVP | PP-1 Supplies Run → PP-2 Missing Regulars → PP-3 Funding Gala |
| **Dr. Mathilda Grantham** | Grant Gardening | MOVE Tower foyer / a café in Downtown | post-MVP | MG-1 Boats That Do Not Float → MG-2 Pilot of a Pilot → MG-3 Dashboard Day |
| **Iris Steadfast** | Off the Record | The Mizzle Courier newsroom, Downtown | post-MVP | IS-1 Source Protection → IS-2 The Oracle Copies the Courier → IS-3 Right of Reply |
| **Pamela Pollster** | Margin of Error | Pretty Accurate Polls Ltd., Downtown (financial-centre edge) | post-MVP | PO-1 Question Wording → PO-2 The Swing Quarter → PO-3 Exit Poll Exit |
| **Gwen Gunnerson** | Form 12-G | Lawful Arms & Paperwork Ltd., Old Docks (post-MVP) / Downtown | post-MVP | GG-1 Form 12-G → GG-2 Safety Briefing → GG-3 The Inspector's Visit |

#### Chain BB: Bertie's Books — Uncle Bertie Bonds
- **Where:** The Crooked Anchor, Old Docks (north-east)
- **Personality hook:** Deadpan lender who tears up paper and keeps the pen; says the plain thing in the middle of the circus.
- **Wants:** To be paid, and to keep Victor busy and useful (hidden: he reports to MOVE).

##### BB-1 — Collection Day
- **Scope:** MVP (Old Docks) · **Location:** Workers' Quarter and Square
- **Objective:** Collect three small overdue debts from customers while delivering their orders. For each, take the payment or forgive it.
- **Mechanics used:** Orders, customer loyalty, time limit.
- **Reward / effect (WKC, Heat, Exposure):** Keep 20% of what you collect (placeholder ≈ 36 WKC total). Forgiving a debt: loyalty up, −WKC. Heat +35 if a sale is seen by a patrol.
- **Story beat / consequence:** One customer's rent note shows what the product costs people (consequence of drugs). Bertie: "Debts are sacred. Interest is merely enthusiastic."

##### BB-2 — Frame It
- **Scope:** MVP (Old Docks) · **Location:** Garage → The Crooked Anchor
- **Objective:** Bertie wants his old photo re-framed. Carry it to the Garage, wait for the frame, and bring it back.
- **Mechanics used:** Timed delivery; non-product cargo (P-02).
- **Reward / effect (WKC, Heat, Exposure):** 60 WKC (placeholder). Heat 0.
- **Story beat / consequence:** The framer notes: "Funny, someone has been cropped out of this handshake." **Seed B1.**
- **PROPOSAL — needs Game Designer approval:** Non-product cargo (P-02).

##### BB-3 — A Quiet Word at the Station
- **Scope:** MVP (Old Docks) · **Location:** HPD Station (restricted zone) → Station Avenue
- **Objective:** Bertie asks you to hand a sealed envelope to the desk sergeant at the HPD Station and leave unseen.
- **Mechanics used:** Restricted zone (instant Level 2 if caught inside); stealth by timing patrols.
- **Reward / effect (WKC, Heat, Exposure):** +200 WKC (placeholder). Success: HPD ignores The Crooked Anchor for 1 in-game day. Fail: Level 2 and BUSTED penalty (GDD §4.3).
- **Story beat / consequence:** The envelope contains a MOVE form. **Seeds B3/B4.** Commissioner Pressley: "Ah, the community liaison."

#### Chain RR: Crane Credentials — Foreman Rudy Rigg
- **Where:** South Quay / Cranes, Old Docks
- **Personality hook:** Cheerful crane foreman who answers every question with a certificate.
- **Wants:** A working crane and a stamped form; he sells materials to whoever pays on time.

##### RR-1 — The Stamp (8 months, or 8 minutes with a coffee)
- **Scope:** MVP (Old Docks) · **Location:** South Quay → Neighbourhood Service Counter (Square)
- **Objective:** Same quest as SQ-M3: get Ethel Stampwell's stamp for the crane.
- **Mechanics used:** See SQ-M3.
- **Reward / effect (WKC, Heat, Exposure):** See SQ-M3 (+5/+8 Syndicate reputation, 150 WKC).
- **Story beat / consequence:** First link of the chain. The queue was built to make the coffee profitable.

##### RR-2 — Container 4417
- **Scope:** MVP (Old Docks) · **Location:** Containers → Dock Supplier
- **Objective:** Move five crates of raw materials from the Containers maze to the Dock Supplier before a customs reclassification inspector arrives.
- **Mechanics used:** Timed delivery; patrols near the quay; carrying capacity (6 slots on foot).
- **Reward / effect (WKC, Heat, Exposure):** +150 WKC and +5 Syndicate reputation (placeholders). Heat +12 if seen by an HPD patrol with stock.
- **Story beat / consequence:** The container is labelled "organic vinegar". Rudy: "Everything is organic if you reclassify hard enough."

##### RR-3 — The Safety Inspector's Lunch
- **Scope:** MVP (Old Docks) · **Location:** Corner Mart → South Quay
- **Objective:** Buy a lunch from Corner Mart and deliver it to the safety inspector at the cranes in 3 minutes (before the "inspection" starts).
- **Mechanics used:** Timed delivery; small WKC cost.
- **Reward / effect (WKC, Heat, Exposure):** −40 WKC; +8 Syndicate reputation (placeholder). The crane stays up until the Harbor Tax Break is passed (post-MVP consequence).
- **Story beat / consequence:** The inspector inspects the lunch. The crane passes.

#### Chain IL: The Soup Licence — Mrs. Ida Ladle
- **Where:** Square Soup Kitchen, Old Docks Square
- **Personality hook:** Warm, tireless and unimpressed by mascots. The only sincere voice in the plot.
- **Wants:** A licence for her cart; supplies; nobody to take credit for her work.

##### IL-1 — Mrs. Ladle's Kitchen
- **Scope:** MVP (Old Docks) · **Location:** Dock Supplier → Square
- **Objective:** Same quest as SQ-M2: carry rice and a gas bottle to the kitchen.
- **Mechanics used:** See SQ-M2.
- **Reward / effect (WKC, Heat, Exposure):** See SQ-M2 (loyalty up; Mrs. Ladle's tip is a proposal).
- **Story beat / consequence:** The kitchen's licence has been "under review" for 14 months.

##### IL-2 — Twelve Forms in Triplicate
- **Scope:** MVP (Old Docks) · **Location:** Neighbourhood Service Counter, Harbour Health Centre, Old Docks Fire Hall
- **Objective:** Collect three stamps (counter, clinic hygiene check, fire certificate) before the offices close at dusk.
- **Mechanics used:** Day/night cycle; route planning; quest items (P-03).
- **Reward / effect (WKC, Heat, Exposure):** 0 WKC. Customer loyalty up in the Square; unlocks IL-3.
- **Story beat / consequence:** Each office demands the other's stamp first. A circular dependency, drawn on a wall chart.
- **PROPOSAL — needs Game Designer approval:** Quest items (P-03).

##### IL-3 — Opening Day
- **Scope:** MVP (Old Docks) · **Location:** Square
- **Objective:** The Mayor arrives to cut the kitchen's ribbon and take credit. Deliver 40 meals to the Square before his speech ends while The Rust Crew bikes try to snatch them.
- **Mechanics used:** Timed delivery; The Rust Crew interference; crowd witnesses (RE-06).
- **Reward / effect (WKC, Heat, Exposure):** +loyalty; "Mrs. Ladle's tip" perk (PROPOSAL P-09); Heat +10 per sale made in the crowd.
- **Story beat / consequence:** Mayor Hector Ribbonsnip: "I am delighted to inaugurate what is already here." Mrs. Ladle: "The soup is for hungry people, Mayor."

#### Chain RC: Corner Tax — Ratchet
- **Where:** Workers' Quarter / Megaphone Barn edge, Old Docks (north)
- **Personality hook:** Loud and ambitious youngster with a registered "cultural collective" and a laminated business card.
- **Wants:** A cut of every corner, a grant that gets renewed, and for you to know who is boss.

##### RC-1 — Corner Tax
- **Scope:** MVP (Old Docks) · **Location:** Workers' Quarter — north alleys
- **Objective:** Same quest as M2b: pay the corner tax or refuse.
- **Mechanics used:** See M2b.
- **Reward / effect (WKC, Heat, Exposure):** See M2b (−100 WKC or interference).
- **Story beat / consequence:** He invoices with a Sally the Seal sticker.

##### RC-2 — Mural Dispute
- **Scope:** MVP (Old Docks) · **Location:** Chandlery → North alleys
- **Objective:** Deliver spray paint from the Chandlery to the north alleys before the HPD photo-op so the "community mural" is finished on time.
- **Mechanics used:** Timed delivery; event (RE-02/SQ-M4 photo-op); The Rust Crew relationship.
- **Reward / effect (WKC, Heat, Exposure):** +80 WKC (placeholder); The Rust Crew relationship +10; Heat +0.
- **Story beat / consequence:** Ratchet: "It's not graffiti if the grant says mural."

##### RC-3 — Receipts, Please
- **Scope:** MVP (Old Docks) · **Location:** Creative Rust Collective office (Workers' Quarter) → Square (night)
- **Objective:** A MOVE auditor wants receipts for the Youth Grant. Move a box of receipts (partly invented) from the Collective to Gary Stakeholder at the Square at night.
- **Mechanics used:** Timed night delivery; patrols; night bonus.
- **Reward / effect (WKC, Heat, Exposure):** +150 WKC (placeholder) with +20% night bonus; The Rust Crew relationship +10. If caught by HPD: Level 1.
- **Story beat / consequence:** Gary Stakeholder accepts the receipts without opening the box: "It is the existence of the box that counts."

#### Chain CB: Pressure Pending — Captain Chip Burnside
- **Where:** Old Docks Fire Hall, Old Docks (north-centre-east)
- **Personality hook:** Booming optimist whose fire truck has no water pressure and a trophy for fire safety.
- **Wants:** A working pump and a certificate for the certificate.

##### CB-1 — Pump Parts
- **Scope:** MVP (Old Docks) · **Location:** Chandlery / Garage → Old Docks Fire Hall
- **Objective:** Buy a pump valve (60 WKC) and deliver it to the Fire Hall before dusk.
- **Mechanics used:** Timed delivery; WKC cost.
- **Reward / effect (WKC, Heat, Exposure):** Captain pays 100 WKC; the Fire Hall yard becomes a cool-down spot: standing in the yard out of police line of sight makes the Wanted cool-down run ×1.5 (SYSTEM_ECONOMY_MARKET, Sprint 2; replaces the old Heat −5 idea, P-31).
- **Story beat / consequence:** The truck has a trophy for "Fire Safety Excellence" and no water.
- **PROPOSAL — needs Game Designer approval:** Hiding-spot Heat reduction (needs approval).

##### CB-2 — Fire Drill Day
- **Scope:** MVP (Old Docks) · **Location:** Central Street / Square
- **Objective:** A fire drill blocks Central Street for the afternoon. Re-route three deliveries around the drill.
- **Mechanics used:** Event scheduler (P-04); road blocked; order time limits.
- **Reward / effect (WKC, Heat, Exposure):** Order payouts; no extra Heat if you avoid the cordon; +10 Heat if you drive through the drill (a mascot "firefighter" shouts).
- **Story beat / consequence:** Sparky the Safety Salamander hands out leaflets about the hazards of leaflets.

##### CB-3 — The Certificate for the Certificate
- **Scope:** MVP (Old Docks) · **Location:** Warehouse 4B → Old Docks Fire Hall
- **Objective:** Captain Burnside offers to certify Warehouse 4B against random MOVE audits. Accept the inspection (fee) or pay him to skip it.
- **Mechanics used:** Hideout safety (GDD §4.3); event RE-10 interaction.
- **Reward / effect (WKC, Heat, Exposure):** Fee route: −200 WKC, 4B protected from RE-10 for 3 in-game days. Skip route: −100 WKC, protection for 1 day; Heat +0.
- **Story beat / consequence:** The certificate is written in a font that looks official.

#### Chain PP: The Waiting Room — Dr. Penny Plaster
- **Where:** Harbour Health Centre, Old Docks (north-west-centre)
- **Personality hook:** Exhausted clinic doctor who writes prescriptions on the back of forms. Has no patience for euphemisms.
- **Wants:** Supplies, funding and one afternoon without a form.

##### PP-1 — Supplies Run
- **Scope:** MVP (Old Docks) · **Location:** Pill Pavilion → Harbour Health Centre
- **Objective:** Deliver bandages and syrups from Pill Pavilion to the clinic in 3 minutes.
- **Mechanics used:** Timed delivery; non-product cargo (P-02).
- **Reward / effect (WKC, Heat, Exposure):** 80 WKC (placeholder); loyalty up in the Quarter.
- **Story beat / consequence:** The queue outside is longer than the street.
- **PROPOSAL — needs Game Designer approval:** Non-product cargo (P-02).

##### PP-2 — Missing Regulars
- **Scope:** MVP (Old Docks) · **Location:** Workers' Quarter drop-offs
- **Objective:** Three regular customers stopped ordering. Visit their drop-off points and hand them the clinic's leaflet.
- **Mechanics used:** Visit drop-off points; text-only outcomes.
- **Reward / effect (WKC, Heat, Exposure):** 0 WKC. Conscience +5 (placeholder). Heat 0.
- **Story beat / consequence:** Consequence of drugs: one has lost a shift, one a flat, one has moved away. Non-graphic, text only.
- **PROPOSAL — needs Game Designer approval:** Regular-customer storylines (P-15).

##### PP-3 — Funding Gala
- **Scope:** MVP (Old Docks) · **Location:** Harbour Health Centre / Square
- **Objective:** MOVE diverts the clinic's grant into a gala. Fund the clinic's roof by paying 500 WKC or by running a night delivery chain.
- **Mechanics used:** WKC spend; night delivery.
- **Reward / effect (WKC, Heat, Exposure):** −500 WKC; clinic stays open. If skipped, the clinic's hours shrink and the Neighbourhood Condition (P-05) worsens.
- **Story beat / consequence:** Plaster: "I don't need a gala. I need a roof."

#### Chain MG: Grant Gardening — Dr. Mathilda Grantham
- **Where:** MOVE Tower foyer / a café in Downtown
- **Personality hook:** Cheerful ex-MOVE analyst who calls everything a "pilot" and never says "bribe".
- **Wants:** To burn MOVE from inside while getting paid in WKC.

##### MG-1 — Boats That Do Not Float
- **Scope:** post-MVP · **Location:** MOVE Tower front desk
- **Objective:** Apply to the Fund for Innovation in Boats That Do Not Float with a padded application (see A2-4).
- **Mechanics used:** Impact Grant as a flat choice (P-06; the page-count mini-game P-21 was rejected).
- **Reward / effect (WKC, Heat, Exposure):** See A2-4 (fee 2,000 WKC; payout 40 WKC/page; Exposure +3).
- **Story beat / consequence:** The fund's mascot is a boat made of paper.

##### MG-2 — Pilot of a Pilot
- **Scope:** post-MVP · **Location:** Downtown — Fine Foam laundromat
- **Objective:** Register the laundromat as a "pilot of a pilot of a community hub" to qualify for a second grant stream.
- **Mechanics used:** Grant Applications; Exposure.
- **Reward / effect (WKC, Heat, Exposure):** +3,000 WKC (clean) after 3 in-game days; Exposure +4 (placeholder).
- **Story beat / consequence:** The Parade of Pilots adds a float for it.

##### MG-3 — Dashboard Day
- **Scope:** post-MVP · **Location:** MOVE Tower
- **Objective:** Gary Stakeholder's Impact Dashboard shows only spending. Plant a more flattering number to protect the grant.
- **Mechanics used:** Contact action; Exposure.
- **Reward / effect (WKC, Heat, Exposure):** Grant renewed; Exposure +5; or Exposure +12 if discovered (placeholder).
- **Story beat / consequence:** The dashboard has a smiley face. It is the only metric.

#### Chain IS: Off the Record — Iris Steadfast
- **Where:** The Mizzle Courier newsroom, Downtown
- **Personality hook:** Dry, relentless reporter who cannot be bought and knows it.
- **Wants:** A story that sticks, and a source she can protect.

##### IS-1 — Source Protection
- **Scope:** post-MVP · **Location:** Downtown — back streets
- **Objective:** Deliver a document to Iris's source without being followed by HPD or a rival's tails.
- **Mechanics used:** Timed delivery; evasion.
- **Reward / effect (WKC, Heat, Exposure):** Public Reputation +5; Exposure −3 if she publishes; Heat +0.
- **Story beat / consequence:** The document concerns the Conflict of Interest Commission.

##### IS-2 — The Oracle Copies the Courier
- **Scope:** post-MVP · **Location:** Beacon Heights / Downtown
- **Objective:** Same as SQ-P10: retrieve the Courier's stolen headlines from the Mizzle Oracle servers.
- **Mechanics used:** See SQ-P10.
- **Reward / effect (WKC, Heat, Exposure):** See SQ-P10.
- **Story beat / consequence:** The editor, Arnold Quill, has been using the Oracle to write editorials.

##### IS-3 — Right of Reply
- **Scope:** post-MVP · **Location:** The Mizzle Courier newsroom
- **Objective:** Iris publishes a story about the player. Choose: give her a bigger story, discredit her, or ignore her (SYSTEM_INFLUENCE §8.4).
- **Mechanics used:** Incorruptible journalist rules.
- **Reward / effect (WKC, Heat, Exposure):** See A3-7.
- **Story beat / consequence:** She does not threaten. She schedules a follow-up.

#### Chain PO: Margin of Error — Pamela Pollster
- **Where:** Pretty Accurate Polls Ltd., Downtown (financial-centre edge)
- **Personality hook:** Friendly pollster who can predict anything after it happens. Every poll is "within the margin".
- **Wants:** Contracts. Her polls are for sale; her margin of error is not.

##### PO-1 — Question Wording
- **Scope:** post-MVP · **Location:** Pretty Accurate Polls Ltd.
- **Objective:** Buy a poll and choose the question wording (neutral, leading, or absurd).
- **Mechanics used:** Polling (DEMOCRACY_NARRATIVE §4).
- **Reward / effect (WKC, Heat, Exposure):** Placeholder: 5,000 WKC; leading wording moves a party's poll +3; Exposure +2; neutral wording: Exposure 0.
- **Story beat / consequence:** Question: "Do you support the thing that you support?"

##### PO-2 — The Swing Quarter
- **Scope:** post-MVP · **Location:** Old Docks — Workers' Quarter
- **Objective:** Canvass the Workers' Quarter against rival canvassers who give out mascots as bribes.
- **Mechanics used:** District-level campaign event (DE-04).
- **Reward / effect (WKC, Heat, Exposure):** +4 poll in the district for the chosen party; Heat +0; Exposure +2.
- **Story beat / consequence:** Canvassers hand out Lumi pins. Victor hands out receipts.

##### PO-3 — Exit Poll Exit
- **Scope:** post-MVP · **Location:** Downtown — AlarmNews 24 studio
- **Objective:** Leak the exit poll to AlarmNews 24 before polls close (or hold it).
- **Mechanics used:** Election night event; media control.
- **Reward / effect (WKC, Heat, Exposure):** Leak: Exposure +10, polling shift; hold: Exposure 0, coalition option.
- **Story beat / consequence:** Pamela: "The poll isn't wrong. It's early."

#### Chain GG: Form 12-G — Gwen Gunnerson
- **Where:** Lawful Arms & Paperwork Ltd., Old Docks (post-MVP) / Downtown
- **Personality hook:** Calm, meticulous licensed dealer who quotes regulations the way others quote songs. Grounded, not glamorous.
- **Wants:** A paper trail so complete that nobody can ever say she was careless.

##### GG-1 — Form 12-G
- **Scope:** post-MVP (firearms are post-MVP per GDD §7) · **Location:** Neighbourhood Service Counter, Harbour Health Centre, HPD Station
- **Objective:** Collect a licence application: counter stamp, medical certificate and a background check at the HPD desk.
- **Mechanics used:** Quest items; day/night offices.
- **Reward / effect (WKC, Heat, Exposure):** −150 WKC fees; unlocks the shop's catalogue (PROPOSAL).
- **Story beat / consequence:** "The waiting period is the product."
- **PROPOSAL — needs Game Designer approval:** Firearms licence system (P-34).

##### GG-2 — Safety Briefing
- **Scope:** post-MVP · **Location:** Lawful Arms & Paperwork Ltd.
- **Objective:** Attend the mandatory 3-hour briefing (3-minute minigame) taught by Safety Sam the Sensible Owl.
- **Mechanics used:** Dialogue minigame.
- **Reward / effect (WKC, Heat, Exposure):** Briefing certificate; no WKC; Exposure 0.
- **Story beat / consequence:** Safety Sam teaches safe handling and storage. There is no humour at the expense of victims.

##### GG-3 — The Inspector's Visit
- **Scope:** post-MVP · **Location:** Lawful Arms & Paperwork Ltd.
- **Objective:** A licensing inspector arrives; keep the ledger clean for 60 seconds.
- **Mechanics used:** Timed event; ACU linked.
- **Reward / effect (WKC, Heat, Exposure):** Licence kept; Exposure +0. If the ledger is wrong: licence suspended 3 days, Exposure +5.
- **Story beat / consequence:** The inspector's pen is out of ink; the shop provides one, stamped.


## 4. Post-MVP — Act 2: The Fixer

#### A2-1 — Blinkwell Looks Away
- **Scope:** post-MVP (Phase 4.1)
- **Giver:** Uncle Bertie Bonds
- **Location:** The Crooked Anchor / Station Avenue patrol route
- **Objective:** Meet off-duty Officer Barry Blinkwell and buy him (Tier 1).
- **Mechanics used:** Tier 1 Street (SYSTEM_INFLUENCE §3.1): 500 WKC + 75 WKC/day.
- **Reward / effect (WKC, Heat, Exposure):** Heat on his route −30%; emergency bribe 200 WKC clears Level 1 nearby; raid warning 60 s before a hideout raid. Exposure +2/day.
- **Story beat / consequence:** Blinkwell is a person, not a prop: he has school fees to pay. If caught, he becomes a witness (+10 Heat for 3 days).

#### A2-2 — The Doctor's Letter
- **Scope:** post-MVP (Phase 4.2)
- **Giver:** Dr. Alistair Sleekman
- **Location:** The Crooked Anchor → Station Avenue → Downtown (Sleekman & Associates)
- **Objective:** Accept the "partnership" invitation and travel to Downtown to hear the offer.
- **Mechanics used:** District travel; HPD checkpoint on the avenue; unlock of Tier 2 introductions (needs 3 officers + 25,000 WKC capital).
- **Reward / effect (WKC, Heat, Exposure):** Unlocks Downtown. Heat: possible Level 1 at the checkpoint. Exposure 0.
- **Story beat / consequence:** "We don't do crime. We do deliverables. Give my regards to Bertie." (**Seed B6**: Victor never mentioned Bertie.)

#### A2-3 — Licence to Launder
- **Scope:** post-MVP (Phase 4.2)
- **Giver:** Dr. Mathilda Grantham
- **Location:** Downtown — City Hall annex and the Fine Foam laundromat
- **Objective:** Buy Licensing Inspector Stanley Stampley and open the Fine Foam front.
- **Mechanics used:** Tier 2: Inspector 8,000 WKC + 600/day; Fine Foam 20,000 WKC (3,000/day capacity, 85% clean, +1 Exposure/day) (SYSTEM_INFLUENCE §3.2).
- **Reward / effect (WKC, Heat, Exposure):** Laundering unlocked; no random inspections of fronts. Exposure +5/day (contact) +1/day (front).
- **Story beat / consequence:** The laundromat has a Virtue Seal framed in the window. The seal came before the washing machines.

#### A2-4 — The Impact Grant (Boats That Do Not Float)
- **Scope:** post-MVP (Phase 4.2)
- **Giver:** Dr. Mathilda Grantham
- **Location:** Downtown — MOVE Tower front desk / Fine Foam
- **Objective:** Apply to the **Fund for Innovation in Boats That Do Not Float** for the laundromat. Funding depends on **how many pages of PDF** the application has, not on its purpose. Gary Stakeholder, the Impact Director, measures the impact of the fund in Impact Reports.
- **Mechanics used:** New: Grant Applications on front businesses (P-06) as a flat choice — "Slim" or "Padded" application. The page count is flavour text only (the mini-game P-21 was rejected).
- **Reward / effect (WKC, Heat, Exposure):** Placeholder: fee 2,000 WKC; Slim application pays 2,500 WKC; Padded costs 2,000 WKC more and pays 6,000 WKC with Exposure +2 extra ("200 pages, 3 of them about boats"); 2 in-game days of processing; payout clean (laundered); Exposure +3. A random audit may follow (RE-21).
- **Story beat / consequence:** Mathilda: "A product has customers. A grant has only applicants." The boat on the poster has an anchor made of paper.
- **PROPOSAL — needs Game Designer approval:** Grant Applications mechanic as a flat choice (§6 P-06); all numbers are placeholders.

#### A2-5 — Unfiltered
- **Scope:** post-MVP (Phase 4.2)
- **Giver:** Dr. Mathilda Grantham
- **Location:** Downtown — co-working above the coffee chain (Mizzle Unfiltered)
- **Objective:** Buy the blog (M1) and bury a first story.
- **Mechanics used:** Media tier M1: 3,000 WKC + 150/day; bury −5 Exposure (1-day cooldown); +1 Exposure/day (SYSTEM_INFLUENCE §8.3).
- **Reward / effect (WKC, Heat, Exposure):** Exposure −5 per use; recurring cost 150 WKC/day.
- **Story beat / consequence:** Dudley Clickbait's views drop the moment the player pays him.

#### A2-6 — Roadworks (One Cone)
- **Scope:** post-MVP (Phase 4.2)
- **Giver:** Councillor Norman Cone
- **Location:** Old Docks — Station Avenue
- **Objective:** Buy the Urban Planning Councillor and choose Station Avenue as the "roadworks" zone.
- **Mechanics used:** Urban Planning Councillor: 12,000 WKC + 900/day; −40% patrols in one zone.
- **Reward / effect (WKC, Heat, Exposure):** Patrols −40% on Station Avenue; Exposure +5/day.
- **Story beat / consequence:** The roadworks are a single orange cone and a banner "Works: Phase 1 of 11" guarded by a mascot cone with a face.

#### A2-7 — The Mizzle Courier
- **Scope:** post-MVP (Phase 4.2)
- **Giver:** Arnold Quill
- **Location:** Downtown — The Mizzle Courier newsroom
- **Objective:** Buy the neighbourhood paper (M2); meet incorruptible journalist Iris Steadfast.
- **Mechanics used:** Media M2: 12,000 WKC + 600/day; bury −10 (2-day cooldown); Exposure +2/day; incorruptible Strength 1 + 0.5×bought journalists (§8.4).
- **Reward / effect (WKC, Heat, Exposure):** Exposure −10 per bury; Iris generates +2×Strength Exposure per day.
- **Story beat / consequence:** Quill wants a "Cultural Advisor" post (promise-of-a-post option). **Seed B7:** Bertie warns Victor not to meet Iris.

#### A2-8 — Redeclared Containers (Twist 1)
- **Scope:** post-MVP (Phase 4.2)
- **Giver:** Dr. Mathilda Grantham
- **Location:** Downtown — City Hall archive (via Inspector Stampley)
- **Objective:** Pay the Inspector to "request" the clearance file for the vanished container and read it. It proves a MOVE contractor redeclared the cargo as "Inclusive Import Credit" and reported it stolen for the insurance. **Make a backup copy** (needed later).
- **Mechanics used:** Tier 2 contact action; one-day processing (like the documents loop).
- **Reward / effect (WKC, Heat, Exposure):** 5,000 WKC (placeholder) fee. Unlocks MOVE storyline; Exposure +2. Gives the **backup container file** (flag).
- **Story beat / consequence:** Victor's signature closes the loop. Cecily Haloway's name is on the credit. **Seed B9:** the file lists "B. Bonds" as the witness who "verified the cargo as stolen".

#### A2-9 — The Commission Being Installed
- **Scope:** post-MVP (Phase 4.2)
- **Giver:** Dr. Mathilda Grantham
- **Location:** Downtown — Conflict of Interest Commission next to City Hall
- **Objective:** The **Conflict of Interest Commission (CIC)** has been "being installed" for four years. Each in-game week it asks the player for a new form and never opens. Keep it under installation by paying the quarterly "installation fee".
- **Mechanics used:** New: a recurring fee that reduces investigation risk from City Hall contacts.
- **Reward / effect (WKC, Heat, Exposure):** Placeholder: 3,000 WKC per in-game week; −10% Exposure gained from Tier 2 contacts; Exposure +1/week for the fee itself.
- **Story beat / consequence:** Headline: "Port Mizzle Leaves Anti-Corruption Watch List After Passing 10 of 15 Tests; the Council Says Test 11 Was Moved to Next Year." The commission's scaffolding has a plastic plant.
- **PROPOSAL — needs Game Designer approval:** Recurring fee mechanic and Exposure modifier (§6 P-22).

#### A2-10 — Phantom Subscribers
- **Scope:** post-MVP (Phase 4.2/4.3)
- **Giver:** Dr. Mathilda Grantham
- **Location:** Downtown — "Sunshine Health Plan" front office
- **Objective:** Open an insurance-style front that earns a monthly commission per "enrolled citizen". The list is made of invented names; the more names, the more WKC — until an inspector arrives who is paid per **inspection form filled**, not per fraud found.
- **Mechanics used:** New: commission-per-enrolment front; inspector paid per form; part of the **Paperwork vs Fraud** system (§6 P-17).
- **Reward / effect (WKC, Heat, Exposure):** Placeholder: +5 WKC/day per phantom entry, up to 2,000 entries; Exposure +4/day per 500 entries; ACU investigation chance 10%/day above 1,000 entries.
- **Story beat / consequence:** **Content rule:** the "subscribers" are invented names on a list; no real people, no interactive NPCs, nothing to do with trafficking; it is pure administrative fraud. Headline: "Health Plan Celebrates 500,000 New Members; None Has Ever Visited a Clinic."
- **PROPOSAL — needs Game Designer approval:** New front type and the phantom list mechanic.

#### A2-11 — Proof of Work
- **Scope:** post-MVP (Phase 4.2/4.3)
- **Giver:** Wanda Workwell (a citizen with two jobs) / the Notary of the Corner
- **Location:** Downtown — Neighbourhood Service Counters; a kerbside notary stall
- **Objective:** Wanda needs a permit; the counter rejects her real payslips and demands 5 stamps. The Notary of the Corner sells a stamped "Declaration of Self-Declared Employment" that the counter accepts in one click. Choose: **help Wanda collect the 5 stamps (the honest route)**, or **sell the notary's declarations to others (fraud route)**.
- **Mechanics used:** New: **Paperwork vs Fraud** — honest route costs time; fraud route pays WKC but adds Exposure.
- **Reward / effect (WKC, Heat, Exposure):** Honest route: Conscience +10, Public Reputation +5 (placeholder), 0 WKC. Fraud route: +300 WKC per declaration (placeholder), Exposure +3 each, Conscience −5.
- **Story beat / consequence:** Headline: "Woman With Two Jobs Denied Aid for Not Proving She Works; 500,000 Imaginary Citizens Approved Automatically." The joke is the paperwork; Wanda is sincere.
- **PROPOSAL — needs Game Designer approval:** Paperwork vs Fraud system (§6 P-17); stamp items.

#### A2-12 — Premium Pink
- **Scope:** post-MVP (Phase 4.2)
- **Giver:** Glimmer Glow (nightclub influencer)
- **Location:** Downtown — Club Equity
- **Objective:** Sell **Premium Pink**: a mystery product whose real effects are hidden until sold. Customers rate it by **colour and label**, not content.
- **Mechanics used:** New product tier with hidden effect table.
- **Reward / effect (WKC, Heat, Exposure):** Placeholder: price +50% over Rust Dust; random effects per batch: good (loyalty up), neutral, or bad (Heat +10, Neighbourhood Condition −). Exposure +2 per batch.
- **Story beat / consequence:** Glimmer sells it as "ethically sourced, carbon-neutral, artisanal powder" with a Virtue Seal. A related event: an NGO runs a "drug-checking awareness campaign" funded by the player's own front company.
- **PROPOSAL — needs Game Designer approval:** New product and hidden-effects mechanic (§6 P-18). Needs Game Designer approval for any numbers.

## 5. Post-MVP — Act 3: The Lobbyist and Act 4: The State

### Act 3
#### A3-1 — Civic Engagement Partner
- **Scope:** post-MVP (Phase 4.3)
- **Giver:** Dr. Roderick Lobb
- **Location:** Assembly Hill — Concord Plaza
- **Objective:** Hire the lobbyist (requires 2 City Hall contacts, 1 active front and 150,000 WKC laundered).
- **Mechanics used:** Tier 3 Lobbyist: 60,000 WKC + 4,000/day; +25% law-pass chance; unlocks documents scheme.
- **Reward / effect (WKC, Heat, Exposure):** +25% law-pass chance; Exposure +10/day.
- **Story beat / consequence:** "Never say lobbying. Say 'civic engagement'."

#### A3-2 — Cheap Quay Act
- **Scope:** post-MVP (Phase 4.3)
- **Giver:** MP Lorna Ballot
- **Location:** Assembly Palace
- **Objective:** Buy MP Lorna Ballot (90,000 WKC + 6,000/day) and pass the Harbor Tax Break (100,000 WKC, 2–3 votes).
- **Mechanics used:** Backbench MP, law votes (SYSTEM_INFLUENCE §3.3).
- **Reward / effect (WKC, Heat, Exposure):** −25% raw material cost at the Quay. Exposure +10 on passage (+10/day per contact).
- **Story beat / consequence:** Consequence: the Port Cooperative cuts maintenance; the Old Docks crane fails later.

#### A3-3 — Police Budget Cut
- **Scope:** post-MVP (Phase 4.3)
- **Giver:** Lobbyist
- **Location:** Assembly Palace
- **Objective:** Pass Police Budget Cut (120,000 WKC, votes needed).
- **Mechanics used:** Law system.
- **Reward / effect (WKC, Heat, Exposure):** −20% patrols city-wide; Level 3 arrives 25% later. Exposure +15.
- **Story beat / consequence:** A headline: "Patrols Down, Break-ins Up." The Courier's tone depends on who owns it. Officer Wagsworth is deflated.

#### A3-4 — Golden Passport
- **Scope:** post-MVP (Phase 4.3)
- **Giver:** Lobbyist + a contact in a government office
- **Location:** Assembly Hill and Downtown
- **Objective:** Run the fake-documents scheme for shell companies and tax dodgers: buy packages (10,000 WKC), process via the contact (1 day) and sell them (25,000–40,000 WKC).
- **Mechanics used:** Documents scheme (SYSTEM_INFLUENCE §3.3).
- **Reward / effect (WKC, Heat, Exposure):** +15,000 to +30,000 WKC net per batch; Exposure +8 per batch, 10% chance of an ACU investigation.
- **Story beat / consequence:** **Content rule:** invented documents, formats and seals only; clients are shell companies, tax dodgers and organised-crime figures. It is financial and administrative fraud. It never involves people, transport or exploitation of anyone.

#### A3-5 — The Chains — Paperwork
- **Scope:** post-MVP (Phase 4.4 arc, The Cinders)
- **Giver:** Iris Steadfast (tip) / Dr. Mathilda Grantham
- **Location:** The Cinders — empty offices and document warehouses
- **Objective:** Investigate The Chains through documents and messages (text only), sabotage their paperwork and hand the evidence to the authorities. Choose: **Dismantle**, **Report** or **Ignore**.
- **Mechanics used:** Moral choice per SYSTEM_INFLUENCE §4.3 and §6.
- **Reward / effect (WKC, Heat, Exposure):** **0 WKC — the player never profits.** Dismantle: Public Rep +25, Conscience +30, faction removed. Report: Public Rep +10, Conscience +15, Exposure +10. Ignore: faction grows, Conscience −20, Benefactor Godfather locked.
- **Story beat / consequence:** **Content rule:** off-screen, text only, no victims in-game, no scenes, **no mascots, parades or jokes in this arc**. The institutional joke is elsewhere: the certifier's seal on their front, not the crime.

#### A3-6 — Good Evening, Port Mizzle
- **Scope:** post-MVP (Phase 4.3)
- **Giver:** Joe Morningside / Mandy Teleprompt
- **Location:** Beacon Heights — Estuary FM and MizzleTV Studios
- **Objective:** Buy radio (M3) and TV (M4) and use "Bury" and "Publish".
- **Mechanics used:** M3: 45,000 WKC + 2,500/day, bury −18; M4: 150,000 WKC + 8,000/day, bury −30 (SYSTEM_INFLUENCE §8.3).
- **Reward / effect (WKC, Heat, Exposure):** Exposure −18 / −30 per bury; Exposure +4/+6 per day per contact; scandals as weapons.
- **Story beat / consequence:** The anchor reads the prompter with a straight face, while a giant inflatable microphone mascot waves behind her.

#### A3-7 — The Iris Problem
- **Scope:** post-MVP (Phase 4.3)
- **Giver:** Own network
- **Location:** Downtown / Beacon Heights
- **Objective:** Deal with Iris Steadfast: give her a bigger story, discredit her, or ignore her.
- **Mechanics used:** Incorruptible journalist rules (SYSTEM_INFLUENCE §8.4).
- **Reward / effect (WKC, Heat, Exposure):** Bigger story: Strength −2 for 5 days, Conscience +5. Discredit: 7 days neutralised, Conscience −15, 25% chance of +20 Exposure. Ignore: pressure keeps growing.
- **Story beat / consequence:** No violence against journalists in the game; only information and economic pressure.

#### A3-8 — Campaign Season
- **Scope:** post-MVP (Phase 4.3)
- **Giver:** Lobbyist
- **Location:** Assembly Hill
- **Objective:** Fund the MPs' campaigns so they keep their seats after the election.
- **Mechanics used:** Campaign Funding 50,000–200,000 WKC.
- **Reward / effect (WKC, Heat, Exposure):** MPs keep seats; Exposure +small (placeholder).
- **Story beat / consequence:** Election night: the same faces under new posters, with a new mascot on each.

#### A3-9 — Siren Express (Emergency Logistics)
- **Scope:** post-MVP (Phase 4.3)
- **Giver:** Dr. Alistair Sleekman
- **Location:** Downtown (St. Gullible's General) → coast road → The Cinders warehouses
- **Objective:** Move a shipment from the coast to a warehouse in 20 minutes using a cartoon "ambulance" van (painted as a mascot). The siren ignores traffic and checkpoints.
- **Mechanics used:** New: **Emergency Logistics** route; siren use raises the **Hospital Waiting List**.
- **Reward / effect (WKC, Heat, Exposure):** Placeholder: +3,000 WKC per run; Heat −50% on the route; each siren use: Hospital Waiting List +1 and Exposure +3; at 10 list points the Courier blames the player (Exposure +10, Conscience −10).
- **Story beat / consequence:** Headline: "Waiting List for Ambulance Is 6 Hours; for the Shipment, 20 Minutes." Real ambulance-crew NPCs never appear; the cost shows in headlines and the Neighbourhood Condition meter.
- **PROPOSAL — needs Game Designer approval:** Emergency Logistics mechanic and Hospital Waiting List (§6 P-20).

#### A3-10 — Confront Bertie
- **Scope:** post-MVP (Phase 4.3, end of Act 3)
- **Giver:** Dr. Mathilda Grantham (warning)
- **Location:** The Crooked Anchor (about to close)
- **Objective:** With 3 or more clues (B1–B10), confront Uncle Bertie Bonds about the pen, the photo and the file.
- **Mechanics used:** Branching dialogue; hidden clue counter `bertie_clues` (unlocks at 3+; no tracker UI yet). Sets the hidden story flag `bertie_informant` (STORY_BIBLE §7.5).
- **Reward / effect (WKC, Heat, Exposure):** (a) Turn him: Exposure −10, a backup of every file. (b) Cut ties: Conscience −5, no betrayal. (c) Keep him close: betrayal still happens with a 1-day warning.
- **Story beat / consequence:** Bertie, caught between two creditors: "I only ever wanted to be paid."
- **Design status:** accepted with changes (NARRATIVE_REVIEW_v0.2 P-25): Confront branching on a hidden story flag; clue-tracker UI later.

### Act 4
#### A4-1 — The Minister Takes Your Call
- **Scope:** post-MVP (Phase 4.4)
- **Giver:** Lobbyist
- **Location:** Ministry of Cohesion, Equity and Narrative
- **Objective:** Buy Minister Ferdinand Whitecastle (requires 3 laws passed and Exposure < 40).
- **Mechanics used:** Tier 4: 400,000 WKC upfront + 25,000/day.
- **Reward / effect (WKC, Heat, Exposure):** Unlocks Temporary Immunity (50,000 WKC), Rigged Contract, Operation Against a Rival, Case Dismissal. Exposure +18/day.
- **Story beat / consequence:** "The minister takes your calls before the prime minister's."

#### A4-2 — New Quay
- **Scope:** post-MVP (Phase 4.4)
- **Giver:** Minister Whitecastle
- **Location:** The Cinders — Dry Shipyard; later the Old Docks quay
- **Objective:** Take the rigged harbour-works contract: pay 30,000 WKC commission and receive 120,000–200,000 WKC laundered.
- **Mechanics used:** Rigged Public Contract (2-day cooldown).
- **Reward / effect (WKC, Heat, Exposure):** +120,000 to +200,000 WKC laundered; Exposure per SYSTEM_INFLUENCE (rigged contracts add Exposure).
- **Story beat / consequence:** The quay is built cheap and inaugurated three times. Later RE-18 collapses part of it in Old Docks.

#### A4-3 — The Hospital Contract
- **Scope:** post-MVP (Phase 4.4)
- **Giver:** Minister Whitecastle
- **Location:** Assembly Hill
- **Objective:** A hospital contract is offered rigged: accept, refuse or skim half.
- **Mechanics used:** Moral choice (SYSTEM_INFLUENCE §4.3).
- **Reward / effect (WKC, Heat, Exposure):** Accept: +200,000 WKC, Conscience −25. Refuse: minister Loyalty −10. Half: +100,000 WKC, Conscience −10.
- **Story beat / consequence:** A headline about waiting times appears whatever you pick; the tone of the paper depends on who owns it.

#### A4-4 — Operation Against a Rival
- **Scope:** post-MVP (Phase 4.4)
- **Giver:** Minister Whitecastle
- **Location:** Old Docks (The Rust Crew) or Downtown (Downtown Cartel)
- **Objective:** Use the Operation Against a Rival option on The Rust Crew or the Downtown Cartel.
- **Mechanics used:** 80,000 WKC; 5-day cooldown; target territory becomes contestable.
- **Reward / effect (WKC, Heat, Exposure):** Rival territory contestable; +Exposure (placeholder).
- **Story beat / consequence:** The HPD finally makes arrests: the first press release without a workshop in sight. **The Chains cannot be targeted for gain** (content rule: the player never profits from that faction's territory).
- **PROPOSAL — needs Game Designer approval:** Rule that The Chains territory is excluded as a profit target.

#### A4-5 — Beacon Group
- **Scope:** post-MVP (Phase 4.4)
- **Giver:** Lionel Beaconsfield
- **Location:** Beacon Heights — Beacon Tower
- **Objective:** Buy the media group (requires a bought minister).
- **Mechanics used:** M5: 1,500,000 WKC + 20,000/day; −3 Exposure/day passive; Bury without cooldown (1 per day, −20); 1 scandal per day.
- **Reward / effect (WKC, Heat, Exposure):** −3 Exposure/day; alternative "I Am the State" condition (Exposure < 60).
- **Story beat / consequence:** Lionel sells his own newsroom with an Impact Report.

#### A4-6 — The Last Drink (Bertie's Betrayal)
- **Scope:** post-MVP (Phase 4.4)
- **Giver:** Uncle Bertie Bonds
- **Location:** The Crooked Anchor (Old Docks)
- **Objective:** Victor is invited to the tavern. Bertie pours a drink and hands the **container file** and Victor's ledger to MOVE in exchange for his own "Community Resilience Loan" being written off. The player chooses how to respond.
- **Mechanics used:** Scripted informant event, triggered at the start of Act 4 when the hidden story flag `bertie_informant` is true (not by Loyalty < 20); effects as SYSTEM_INFLUENCE §4.2. With `bertie_warning` (A3-10 "Keep him close") the phone shows a 1-day warning first.
- **Reward / effect (WKC, Heat, Exposure):** +25 Exposure immediately; next day a front or the hideout is raided; The Crooked Anchor is shut with a MOVE sticker; the **Expose** option at the Hearing is locked unless the player has a backup copy (A2-8) or pre-empted (A3-10). Responses: **Buy him back** (3× upfront cost), **Hand him to the ACU** (Exposure −20, network Loyalty −15), **Make him leave town** (Conscience −10).
- **Story beat / consequence:** "I was going to tell you, but I filled in the form and it said I couldn't." The pen from M4 is on the table. The framed photo (B1) is now uncropped: Bertie and Cecily Haloway.
- **Design status:** accepted with changes (NARRATIVE_REVIEW_v0.2 P-25, C14): hidden story flag, independent of Loyalty.

#### A4-7 — The Public Hearing
- **Scope:** post-MVP (Phase 4.4)
- **Giver:** Final scripted event
- **Location:** Assembly Hill — televised public hearing
- **Objective:** Face Director Cecily Haloway on live TV and choose her fate: **expose her** with the container file, **replace her** (Victor becomes the Plan's patron), or **protect her** (bury the file).
- **Mechanics used:** Dialogue branching; Conscience and Exposure thresholds decide which options are available.
- **Reward / effect (WKC, Heat, Exposure):** Sets the final ending (STORY_BIBLE §7.2). Placeholder effects: Expose: Conscience +15, Exposure −10; Replace: Conscience −10, Exposure +10; Protect: Conscience −5, Exposure −5 (needs a bought outlet).
- **Story beat / consequence:** Non-violent climax; the weapon is the paperwork. The audience applauds every answer, including contradictory ones; Lumi the Lighthouse hands out flags.

### Post-MVP side quests
#### SQ-P1 — Limited Edition Virtue Seal
- **Scope:** post-MVP
- **Giver:** Dr. Mathilda Grantham / Sonia Sealwright
- **Location:** Downtown — Sea of Possibilities Institute
- **Objective:** Buy a Virtue Seal for a front business; discover that the same certifier stamped The Chains' front.
- **Mechanics used:** Fronts, Exposure, The Chains arc hook.
- **Reward / effect (WKC, Heat, Exposure):** Exposure −3 (placeholder) for the front; unlocks a clue for A3-5.
- **Story beat / consequence:** Sally the Seal presents the seal in a mini-ceremony. The seal is issued without inspection.
- **PROPOSAL — needs Game Designer approval:** Virtue Seal as a purchasable item (§6 P-07).

#### SQ-P2 — The Inclusive Bike Lane
- **Scope:** post-MVP
- **Giver:** Councillor Norman Cone
- **Location:** Downtown → Old Docks
- **Objective:** Use the never-finished bike lane as a patrol-free route; cut the ribbon in the press.
- **Mechanics used:** Patrol density in one zone (Urban Planning Councillor).
- **Reward / effect (WKC, Heat, Exposure):** Patrols −40% in a zone for the quest; Exposure +2.
- **Story beat / consequence:** The lane ends at a wall. A photographer is present. A float of the lane parades by.

#### SQ-P3 — The Impact Gala
- **Scope:** post-MVP
- **Giver:** Eugene Silverlining
- **Location:** Misty Meadows — Plural Horizons Retreat
- **Objective:** Attend the foundation's gala as a donor.
- **Mechanics used:** Benefactor front donation: 10,000 WKC = −5 Exposure (SYSTEM_INFLUENCE §4.1).
- **Reward / effect (WKC, Heat, Exposure):** Exposure −5 per 10,000 WKC; Public Reputation up.
- **Story beat / consequence:** The gala costs more than the programme it raises money for. The centrepiece is an ice sculpture of an Impact Report.

#### SQ-P4 — Arnold Quill's Post
- **Scope:** post-MVP
- **Giver:** Arnold Quill
- **Location:** Downtown
- **Objective:** Promise Quill a cultural advisor post by the deadline.
- **Mechanics used:** Promise of a post (SYSTEM_INFLUENCE §8.2, §8.5).
- **Reward / effect (WKC, Heat, Exposure):** Success: journalist Loyalty 80, half-cost recurring. Fail: Whistleblower (+18 Exposure for M2).
- **Story beat / consequence:** The deadline countdown is the tension.

#### SQ-P5 — Blinkwell's School Fees
- **Scope:** post-MVP
- **Giver:** Officer Barry Blinkwell
- **Location:** Old Docks
- **Objective:** Help Blinkwell when his daughter's school asks for "inclusion contributions".
- **Mechanics used:** Officer Loyalty (+10 for a gift worth 10% of the upfront cost).
- **Reward / effect (WKC, Heat, Exposure):** Loyalty +10 (cost 50 WKC); Exposure 0.
- **Story beat / consequence:** Even bribed cops have bills.

#### SQ-P6 — Mrs. Ladle's Licence
- **Scope:** post-MVP
- **Giver:** Mrs. Ida Ladle
- **Location:** Old Docks — Square
- **Objective:** Use a bought inspector to finally release her licence.
- **Mechanics used:** Licensing Inspector favour.
- **Reward / effect (WKC, Heat, Exposure):** Exposure +1; Public Reputation up. The kitchen gets a permanent art upgrade.
- **Story beat / consequence:** The corrupt favour does what the honest paperwork could not. Ambiguity, not a lecture.

#### SQ-P7 — The Helpline
- **Scope:** post-MVP
- **Giver:** A clerk at the Neighbourhood Service Counter
- **Location:** The Cinders — Pensions & Whatnot Ltd. call centre (text-only helpline)
- **Objective:** To recover a lost document the player must go through a phone-tree maze run by an outsourcer. Each loop adds a day and a fee.
- **Mechanics used:** New: a phone-tree menu puzzle.
- **Reward / effect (WKC, Heat, Exposure):** Placeholder: −200 WKC and +1 in-game day per wrong loop; success returns the document.
- **Story beat / consequence:** The agent has "never received the letter". Headline: "Government Promises Normal Service by an Exact Date It Will Not Disclose."
- **PROPOSAL — needs Game Designer approval:** Phone-tree puzzle (§6 P-29).

#### SQ-P8 — The Fixed Bout
- **Scope:** post-MVP
- **Giver:** Ratchet / Foreman Rudy Rigg
- **Location:** Old Docks — behind the South Quay warehouses (Fixed Bout Arena)
- **Objective:** Underground cartoon fight nights where the player can bet on the outcome or buy it. A fighter who takes the bribe loses on cue; his coach finds out and wants a cut. Move the bribe through a betting shop that sponsors the "Sports Integrity Foundation".
- **Mechanics used:** New: betting and bout-fixing mini-system (cartoon brawls, no blood).
- **Reward / effect (WKC, Heat, Exposure):** Placeholder: bet 100–1,000 WKC; fixed result pays ×3; coach's cut 30%; Exposure +2 per fixed bout.
- **Story beat / consequence:** Headline: "Sports Integrity Foundation Announces Investigation Into Match It Sponsored."
- **PROPOSAL — needs Game Designer approval:** Betting mini-system (§6 P-27).

#### SQ-P9 — Penthouse Metadata
- **Scope:** post-MVP
- **Giver:** Iris Steadfast
- **Location:** Downtown — Citizen Service Centre (the Penthouse)
- **Objective:** City Hall bought a penthouse as a "Citizen Service Centre". Find who ordered it by recovering the hidden "technical sheet" (authors, dates, file properties).
- **Mechanics used:** Dialogue choice (P-28 accepted as a choice, not a mini-game): ask the City Hall archivist, the printer repairman or the interior designer; each path names a different suspect.
- **Reward / effect (WKC, Heat, Exposure):** Exposure −5 if the player sells the answer to Iris; or +10,000 WKC if sold to a rival councillor. Exposure +3.
- **Story beat / consequence:** Headline: "City Hall Explains the Penthouse Is Accessible Only by Citizens Who Can Afford the Penthouse."
- **PROPOSAL — needs Game Designer approval:** none beyond dialogue choices (§6 P-28, as reviewed).

#### SQ-P10 — The Mizzle Oracle
- **Scope:** post-MVP
- **Giver:** Iris Steadfast
- **Location:** Beacon Heights / Downtown
- **Objective:** The city's chatbot, **The Mizzle Oracle**, answers citizens by copying The Mizzle Courier and adding a disclaimer that it "may make mistakes". Iris wants the Courier's stolen headlines back; the editor quietly uses the same Oracle to write tomorrow's editorial.
- **Mechanics used:** Contact / investigation; Exposure.
- **Reward / effect (WKC, Heat, Exposure):** Exposure −5 if Iris publishes; Quill's Loyalty −10 if exposed.
- **Story beat / consequence:** Headline: "Newspaper Sues Robot for Copying Its Articles; Robot Says It Learned From the Newspaper."

#### SQ-P11 — Organic Vinegar (Precursor Reclassification)
- **Scope:** post-MVP
- **Giver:** Foreman Rudy Rigg
- **Location:** Old Docks — South Quay / Containers
- **Objective:** Production depends on legal-looking precursor shipments arriving by container. Bribe customs to reclassify a container as "organic vinegar".
- **Mechanics used:** New: Supply Chain — raw materials arrive by container; raids hit precursors rather than product.
- **Reward / effect (WKC, Heat, Exposure):** Placeholder: raw materials −20% cost for 2 in-game days; Exposure +3; Heat +0.
- **Story beat / consequence:** A press conference with officials posing in front of sacks announces a "record"; street prices rise.
- **PROPOSAL — needs Game Designer approval:** Supply Chain mechanic (§6 P-26).

#### SQ-P12 — Slice the Cake
- **Scope:** post-MVP (Tier 2 — City Hall)
- **Giver:** Councillor Norman Cone
- **Location:** City Hall (Downtown) for the paperwork; the Roundabout in Old Docks is the building site (map variant)
- **Objective:** City Hall has just dropped the audit for any contract below a threshold. Cone wants the "Smart Roundabout" (2,400,000 WKC, placeholder) split into 25 slices just under the threshold, each won by a different shell bidder. The player files the 25 slice forms through their fronts before Iris Steadfast adds them up.
- **Mechanics used:** Paperwork vs Fraud (§6.1, P-17); fronts (SYSTEM_INFLUENCE §3.2); Exposure; new hidden **Auditor Suspicion** counter per contract (P-38).
- **Reward / effect (WKC, Heat, Exposure):** Placeholder: 1,500 WKC kickback per slice (up to 37,500 WKC, dirty money, so it counts toward the 50,000 WKC unlaundered rule); Exposure +1 per slice. If Auditor Suspicion reaches 100, Iris publishes "The Roundabout in 25 Pieces": Exposure +15 and Cone's Loyalty −20. Heat +0.
- **Story beat / consequence:** The Roundabout is built by 25 contractors in 25 colours, with a mascot (Rolly the Roundabout) at each entrance; nobody can find the exit. Corruption has a visible cost: post-MVP map variant where the Old Docks Roundabout becomes a patchwork that slows every car, police included. Headline: "City Hall Saves Millions on Audits by No Longer Doing Them."
- **PROPOSAL — needs Game Designer approval:** P-38 (contract slicing and Auditor Suspicion).

#### SQ-P13 — The Diplomatic Bag
- **Scope:** post-MVP (Tier 3 era — Beacon Heights / New Quay)
- **Giver:** Consul Emeritus Bramwell Pouch — Commissioner Pressley's predecessor, rewarded on retirement with the consulate of the fictional island of San Drizzle
- **Location:** Consulate of San Drizzle (Beacon Heights); handovers at New Quay
- **Objective:** Choose one: **rent space in the diplomatic bag** to export batches of Harbor Ice, or **tip off San Drizzle's anti-drug agency** and let Pouch be arrested "on holiday".
- **Mechanics used:** Production (Harbor Ice batches); Exposure; Supply Chain in reverse (P-26) for the export route.
- **Reward / effect (WKC, Heat, Exposure):** Rent branch, placeholder: 6,000 WKC per run (dirty), Heat +0 (the bag is never searched), Exposure +4 per run. After the third run Pouch is arrested anyway: route lost, Exposure +12. Tip-off branch: no WKC, Exposure −5, and if Commissioner Pressley is a contact his Loyalty +10 (he hated his predecessor).
- **Story beat / consequence:** The drug route has a cost either way: Pouch's arrest is front-page news and the Courier asks how a police chief became a consul. Headline: "Consulate Clarifies It Has Not Been Formally Informed Its Consul Is in Jail." Fictional island, fictional people.
- **PROPOSAL — needs Game Designer approval:** export route as a post-MVP sales channel (reuses P-26).

#### SQ-P14 — Five Stars
- **Scope:** post-MVP (Downtown)
- **Giver:** Ratchet (The Rust Crew), who took "delivery jobs" on an app and wants out
- **Location:** Downtown — courier hub behind Freedom Mall
- **Objective:** The Downtown Cartel runs QuickGig, a delivery-jobs app rated 4.9 stars that posts anonymous "parcel" jobs. Take 3 harmless delivery jobs to learn how it works, then choose: **poach its couriers** into the player's own non-violent runner network, or **leak the app to the HPD**.
- **Mechanics used:** Orders and deliveries (GDD §2); Street Runner (GDD §3.3 upg_corredor_1); faction relationship (GDD §5.2); Heat.
- **Reward / effect (WKC, Heat, Exposure):** Placeholder. Poach: 2 Street Runners at half price (750 WKC each), Downtown Cartel −20, Heat +10. Leak: Heat −15 in Downtown for 1 in-game day, Downtown Cartel −30, Ratchet joins as a free runner. Each delivery job: 120 WKC.
- **Story beat / consequence:** The Cartel's other jobs (intimidation, break-ins) happen **off screen** and appear only as text in the job list, which the player cannot accept. Headline after either choice: "Delivery App Rated 4.9 Stars Turns Out to Be a Criminal Organisation; Users Praise Punctuality." Ratchet's arc gets a quiet payoff: he is the only courier who ever rated the app one star.
- **PROPOSAL — needs Game Designer approval:** none beyond existing systems; numbers are placeholders.

#### SQ-P15 — The Diversified Trust of One
- **Scope:** post-MVP (Assembly Hill)
- **Giver:** Deputy Percival Holdings (a Tier 2 contact)
- **Location:** Assembly Hill — the members' tea room, then a notary booth in Downtown
- **Objective:** The new Assembly ethics law bars deputies from buying shares in single companies but exempts "diversified trusts". Holdings is about to vote a harbour contract to Brightwater Works and wants shares in it. Set up a "diversified trust" whose only holding is Brightwater Works, by bribing the notary (dialogue choice) and filing it the day before the vote.
- **Mechanics used:** Influence Network bribe (SYSTEM_INFLUENCE); Exposure; dialogue choice. No new system.
- **Reward / effect (WKC, Heat, Exposure):** Placeholder: +4,000 WKC fee from Holdings and his vote counts as bought once (Party Capture +5 for his party). Exposure +4. If The Mizzle Courier is not player-owned, 30% chance the trust leaks: Exposure +8 more and Holdings becomes unavailable for 7 in-game days.
- **Story beat / consequence:** Headline: "Ethics Law Passed Unanimously by Those It Exempts." The trust's brochure lists its strategy as "focused diversification".
- **PROPOSAL — needs Game Designer approval:** numbers only (placeholders). Trend source: docs/narrative/trends/2026-12-15.md item 6; fictional, no real people.

#### SQ-P16 — Five Times the Rent
- **Scope:** post-MVP (Downtown)
- **Giver:** Iris Steadfast (The Mizzle Courier), or the player's own media outlet once owned
- **Location:** Downtown — City Hall housing desk, then a bunk-bed block owned through a shell company
- **Objective:** Councillor Rex Overbunk denounces "slumlords" in the Assembly by day and, through a shell company, bills the city's supported-housing scheme five times market rent for flats with no support at all. Get proof: the invoices at the housing desk and the empty "support office" (a locked cupboard with a poster). The residents are never photographed and never the joke. Then choose: **sell the story** or **blackmail Overbunk** for a cut of the rent.
- **Mechanics used:** Exposure; Media Control (if the player owns an outlet); Influence Network (Overbunk as a Tier 2 contact if blackmailed).
- **Reward / effect (WKC, Heat, Exposure):** Placeholder. Sell: +3,000 WKC and Exposure −5 (the city talks about someone else for a week). Blackmail: +500 WKC per in-game week while Overbunk stays in office, Exposure +3, and the scheme keeps running.
- **Story beat / consequence:** If sold, the city audits the scheme and the residents get the support they were billed for; Overbunk opens a "listening tour". If blackmailed, the money flows, and later the scandal surfaces with the player's name on a payment (Exposure +10 in the last act). Headline (sold): "Councillor Against Slumlords Found to Be Very Experienced With Slumlords."
- **PROPOSAL — needs Game Designer approval:** numbers only. Trend source: trends/2026-12-15.md item 4; fictional parody, satire aimed at the politician and the scheme, not the residents.

#### SQ-P17 — The Pizza Tax
- **Scope:** post-MVP (Downtown; needs front businesses)
- **Giver:** Inspector Hollis Fastrack, Building & Hygiene Permits desk, City Hall
- **Location:** Downtown — City Hall permits desk; then the player's first front business
- **Objective:** The front cannot open without an opening inspection, and the next free slot is in 30 in-game days. Fastrack hints that a "large pizza, extra cheese" delivered to his desk speeds things up. Choose: **pay the pizza tax** (a pizza box lined with WKC), **wait the 30 days**, or **tip off Iris Steadfast** with a photo of the pizza-box pile behind his desk.
- **Mechanics used:** Bribe (WKC); Exposure; a hidden "paper trail" flag on the front.
- **Reward / effect (WKC, Heat, Exposure):** Placeholder. Pay: −300 WKC, the front opens today, paper trail set (later a 5% weekly audit check: Exposure +5 unless a lawyer cleans it for 500 WKC). Wait: no cost, front opens on day 30, Heat 0. Tip off: Exposure −3, Fastrack is replaced by Inspector Glenda Slowe, whose next free slot is in 60 days.
- **Story beat / consequence:** If tipped off, Fastrack is convicted of accepting pizza and appeals. Headline: "Inspector Convicted of Taking Pizza; Pizza Declines to Comment." The satire is aimed at the permit desk and the inspector, never at the small business owners in the queue.
- **PROPOSAL — needs Game Designer approval:** numbers and the paper-trail audit check. Trend source: trends/2026-12-16.md item 6; fictional parody, invented names.

#### SQ-P18 — Climate Summit by the Pool
- **Scope:** post-MVP (Downtown; needs a front business with a print shop)
- **Giver:** Deputy Mayor Miles Perdiem, Deputy Mayor for International Twinning, City Hall
- **Location:** Downtown — City Hall travel office; the player's print-shop front
- **Objective:** Perdiem has claimed 40 days of per-diems for "international climate summits" that were all held at the Sandbar Resort, 12 km down the coast (off-map, text only). An expenses audit is coming. He wants a pack of fake conference badges, boarding passes and a "summit programme" for summits that never happened. Choose: **forge the pack**; **forge it and keep a copy** as leverage; or **refuse** and send the real resort receipts to Iris Steadfast.
- **Mechanics used:** Document forgery as pure financial fraud (clearly fictional expense papers, no people involved); Exposure; a leverage flag on a Tier 2 politician (SYSTEM_INFLUENCE §3).
- **Reward / effect (WKC, Heat, Exposure):** Placeholder. Forge: +1,200 WKC, Exposure +3, City Hall inspections on the player's fronts −20% for 3 in-game days. Keep a copy: as Forge, plus flag `perdiem_leverage` (a later Tier 2 bribe on him costs −50%; if the copy is ever found, Exposure +8). Refuse: Exposure −3, Perdiem resigns "to spend more time with his per-diems", no WKC.
- **Story beat / consequence:** Headline: "Deputy Mayor Attended 40 Climate Summits; All Had a Swim-Up Bar." If forged, Perdiem returns in A4-7 as a nervous witness. The satire is aimed at the expenses office and the official, never at travellers or council staff.
- **PROPOSAL — needs Game Designer approval:** numbers and the leverage flag. Trend source: trends/2026-12-18.md item 1; fictional parody, invented names.

#### SQ-P19 — Operation Kitchen
- **Scope:** post-MVP (Downtown; needs at least one bought HPD contact)
- **Giver:** Commissioner Percy Pressley (an unmarked envelope paid from the "Civic Harmony Fund")
- **Location:** Downtown — City Hall car park, then a chase across Downtown
- **Objective:** Prosecutors are about to seize a USB drive carried by the chauffeur of City Comptroller Dudley Ledger. It holds the HPD's off-books accounts, including the commissioner's. Take the drive before the prosecutors' van arrives (quiet grab at a red light, or a car chase), then choose: **deliver it to Pressley**; **leak it to The Mizzle Courier**; or **sell copies to both sides**.
- **Mechanics used:** Driving and chase (GDD); Wanted; Exposure; bought HPD contact (SYSTEM_INFLUENCE §3.1).
- **Reward / effect (WKC, Heat, Exposure):** Placeholder. Deliver: +2,000 WKC, HPD patrols near the player's properties −10% for 7 in-game days. Leak: Exposure −4, Pressley is suspended and an Acting Commissioner raises patrols +10% for 7 days. Sell to both: +3,500 WKC, Exposure +6, flag `double_dealer` (after 5 in-game days both buyers find out and each sends a heavy, using the existing combat encounter).
- **Story beat / consequence:** Headline: "Police Spied on Police to Find Out What the Police Knew." Whatever the choice, the drive is evidence at the Public Hearing (A4-7): delivered, it protects the player; leaked, it helps the prosecution of Pressley; sold twice, both sides bring it.
- **PROPOSAL — needs Game Designer approval:** numbers and the `double_dealer` follow-up. Trend source: trends/2026-12-18.md item 2; fictional parody, invented names.

## 6. Mechanic proposals — PROPOSAL, needs Game Designer approval

> Verdicts for P-01..P-37 are in [NARRATIVE_REVIEW_v0.2.md](../design/NARRATIVE_REVIEW_v0.2.md) §2. Rejected: P-10, P-19, P-21, P-28 (as mini-games); quests above now follow those verdicts. P-38 onwards are not yet reviewed. P-25 is applied as accepted with changes (16 Dec).

| # | Proposal | Why | Systems touched |
| --- | --- | --- | --- |
| P-01 | **MVP "Daily Headline" flavour screen (The Mizzle Courier)** | Sets tone (a bright tabloid front page) and shows consequences of what the player sells. No mechanical effect. | UI only |
| P-02 | **Non-product cargo in the order system (rice, gas, documents)** | Needed for SQ-M2 and several quests. | Orders |
| P-03 | **Quest items (stamps) and a Neighbourhood Service Counter POI at the Square** | Needed for SQ-M3 (The Stamp). | Inventory, level |
| P-04 | **City-event scheduler (temporary patrol density/price modifiers, once or twice per in-game day)** | Foundation for RANDOM_EVENTS; numbers placeholders. | Heat, economy |
| P-05 | **Neighbourhood Condition district meter (consequences of drugs)** | Selling higher tiers at volume worsens the district: demand up, prices down, more closed shutters, headline changes. | Economy, Heat, art |
| P-06 | **Grant Applications on front businesses (Impact Grant)** | Thematic income: fee → wait → payout; adds Exposure. | Fronts, Exposure |
| P-07 | **Virtue Seal (purchasable)** | Front gets 3 days without random inspection; ties to The Chains clue. | Fronts, Exposure |
| P-08 | **Public Consultation delay on laws** | Laws take +1 day unless fast-tracked for a fee. | Laws |
| P-09 | **"Mrs. Ladle's tip" (goodwill perk)** | Once-per-day HPD warning in the Square. | Heat |
| P-10 | **Participation stipend (small WKC for attending panels)** | Satirical income; tiny. | Economy |
| P-11 | **Soft-fail ending "The Estuary" card** | Non-graphic game-over for failing the debt/BUSTED loop. | Flow |
| P-12 | **Define Syndicate reputation scale and sources** | Today only the threshold (≥ 20) exists. | Economy |
| P-13 | **Define Public Reputation vs Street Reputation vs Conscience in HUD and data** | Used in SYSTEM_INFLUENCE §4.3 and §6, not in the GDD. | Influence |
| P-14 | **District Heat multipliers** | Qualitative profiles in CITY.md need numbers. | Heat |
| P-15 | **Regular-customer storylines (3 steps each) that reflect consequences** | Drugs have story consequences; ties to loyalty. | Orders |
| P-16 | **REVERSED.** Previously: Portuguese in-world names. Now: **everything is English** (STORY_BIBLE §12 rename table). GDD/README/SYSTEM_INFLUENCE need the new names. | Homolander's naming decision, 13 Dec. | Naming |
| P-17 | **Paperwork vs Fraud system** — honest citizens (customers, regulars) face stamps and queues; the player's fronts can exploit automatic payouts. Components: (a) **ghost subscribers** — a front earns commission per fictional enrolee, an inspector is paid per form; (b) **proof of employment** — real payslips rejected, a street notary's stamped declaration accepted; (c) **stamp offices** with queues and a coffee shortcut. Choice tension: help honest citizens (Conscience, Public Reputation) or exploit the payouts (WKC, Exposure). | Strongest combo from the trends briefing; ties directly to the premise and to Exposure, Conscience and Public Reputation. Safe: documents and names are invented; no people involved. | Fronts, Exposure, Conscience, orders |
| P-18 | **Premium Pink (mystery product with hidden effects)** | Customers rate by colour and label; reveals after the sale; adds risk to the economy. | Economy, Heat |
| P-19 | **Official Truth Regulator (OTR): pluralism score on each article** (rejected; RE-22 and RE-28 are now text-only flavour, 18 Dec) | A story's Heat and spread depend on a score that favours and bribes can move. | Media |
| P-20 | **Emergency Logistics + Hospital Waiting List counter** | A fast route that damages the city; the Courier blames the player at 10 points. | Routes, Exposure, Conscience |
| P-21 | **Page-count Grant mini-game** | Impact Grant payout scales with PDF pages; padding costs WKC. | Fronts |
| P-22 | **Recurring "installation fee" for the Conflict of Interest Commission** | Reduces investigation risk; a satirical running cost. | Exposure |
| P-23 | **Visible odds on every job, including bribes (design trend A)** | Reduces frustration; matches the satire of "metrics". | UI, jobs |
| P-24 | **"Mizzle-gram" social feed on the phone (design trend B)** | Cheap 2D UI; outrage cycles move prices and Heat. | UI, economy |
| P-25 | **Hidden informant flag for Uncle Bertie + "Confront Bertie" branch + clue tracker** | Needed for the betrayal beat and foreshadowing. **Accepted with changes** (review v1.0): hidden story flag, not Loyalty; clue-tracker UI later. Applied in A3-10, A4-6 and STORY_BIBLE §7.5 (16 Dec). | Influence, narrative |
| P-26 | **Supply Chain (container precursors, reclassification, raids on precursors)** | Links the harbour to production. | Economy, Heat |
| P-27 | **Bout-fixing and betting mini-system** | The Fixed Bout side quest. | Economy |
| P-28 | **Investigation mini-game (document properties)** | The Penthouse Metadata side quest. | UI |
| P-29 | **Phone-tree helpline puzzle** | The Helpline side quest. | UI |
| P-30 | **Gas stations and fuel (Dock & Go and others)** | GDD has no fuel; stations are ambient and patrol-info hubs unless fuel is approved. | Vehicles, economy |
| P-31 | **Fire Hall as a hiding spot (Heat −5) and fire truck as a moving obstacle** | Gives the fire station a gameplay role in the MVP. | Heat, level |
| P-32 | **Neighbourhood Condition visualised at the clinic (queue length) and the hospital (waiting list)** | Shows drug and corruption consequences without text. | P-05, P-20 |
| P-33 | **Shops: customer hubs, a fence at Pawn & Pals and a newsagent that shows the daily headline** | Expands the economy with low-cost POIs. | Orders, UI |
| P-34 | **Firearms licence chain and Lawful Arms & Paperwork Ltd. (post-MVP)** | GDD §7: combat is post-MVP; licence chain is a bureaucracy satire. | Combat, economy |
| P-35 | **Party offices, posters by election cycle and canvasser events** | Ambient election layer for the MVP. | Level, events |
| P-36 | **Three TV channels (MizzleTV, AlarmNews 24, Public Channel One) as media targets** | SYSTEM_INFLUENCE has a single M4 channel. | Media |
| P-37 | **Democracy mechanics (parties, elections, laws, polling, party flipping) — see DEMOCRACY_NARRATIVE.md** | Narrative-side proposals for SYSTEM_DEMOCRACY.md. | Influence |
| P-38 | **Contract slicing and hidden Auditor Suspicion counter (post-MVP)** | SQ-P12: split a contract under the audit threshold; each slice adds Suspicion; a journalist NPC who "adds them up" turns it into an Exposure spike. Extends P-17. | Influence, Exposure |
| P-39 | **Pager fallback for orders (MVP)** | RE-34: when the phone app is down, a slower pager channel keeps the loop alive and gives the existing HUD pager a role. | Orders, UI |
| P-40 | **"The WKC Wheel" loading screen (UI only)** | Tone: the player's runners spin a hamster wheel that mints Woke Coin into a councillor's beanbag in a "Sustainability Hub"; the only upgrade is a Hamster Wellbeing Certificate that adds paperwork and no speed. No mechanical effect. | UI only |
| P-41 | **Green Sticker (vehicle inspection bribe)** | Trend 15 Dec: a stolen or chase-flagged car stays "hot" at HPD checkpoints until it gets a green inspection sticker; Dock & Go's repair desk can sell one "no questions asked". Ties car theft, checkpoints and corruption satire into one loop. Post-MVP unless the GD wants it with Sprint 2 repair. | Vehicles, Heat |
| P-42 | **"One-Twelfth Mode" city event** | RE-38: while the city budget is stuck, patrols and traffic lights run at reduced capacity for one in-game day (a crime window), with a catch at the end. Uses existing patrol-count tuning. | Heat, events |
| P-43 | **Collegial Cover (bribe a whole board)** | Trend 16 Dec: ex-telecom boss Cornelius Quorum answers every question in an endless trial with "it was a board decision". Mechanic: bribe a whole board (3–5 members of one body, e.g. the Port Authority board) for one group price; the Exposure from that bribe is split across the members, so no single member reaches the informant or witness threshold. Cost: more WKC upfront than one bribe; if one member is caught, all of them are. Post-MVP. | Influence, Exposure |
| P-44 | **Harbour Glut (supply-shock market event)** | Trend 16 Dec: an oversupply via the estuary halves the wholesale price of the top product for 3 in-game days while street prices stay flat (a margin windfall), but The Rust Crew floods the corners (more turf events) and the Dock Supplier pays part of deals in product instead of WKC. Headline: "Price of 'Powder' Falls Faster Than Rents; Economists Baffled." Needs the market layer (SYSTEM_ECONOMY_MARKET); MVP only if the GD wants it with the Sprint 2 market. | Economy, Heat |
| P-45 | **Booth Maintenance Contract (laundering front and dead drop)** | Trend 18 Dec: EU-funded recycling kiosks bought at several times the market price. Post-MVP: once RE-41 has put Smart Inclusive Recycling Booths in the city, the player can buy the municipal maintenance contract (placeholder 5,000 WKC plus a Tier 2 Licensing Inspector favour). Each booth launders a small daily amount as "maintenance fees" (placeholder 300 WKC/day per booth) and works as a dead drop for deliveries. Risk: a regional procurement audit (10% per in-game month) adds Exposure +6 if the player maintains more than 3 booths. Fits the Steam trend for interactive fronts (briefing 18 Dec, design trend A). | Laundering, Exposure |

### 6.1 P-17 Paperwork vs Fraud — detail (proposed system)

| Side | Honest citizens (the paperwork) | Grifters (the fraud) |
| --- | --- | --- |
| What happens | Citizens (customers, regulars) need stamps and proofs; queues are long; real payslips are rejected | Automatic payouts, commissions per enrolee, a street notary's declaration is accepted in one click |
| Player options | Help them (buy a coffee, collect stamps, carry paper) | Run fronts that exploit the payout (phantom subscribers, declarations) |
| Rewards | Conscience, Public Reputation, loyalty | WKC (laundered or dirty) |
| Costs | Time, small WKC | Exposure, ACU investigation chance, Conscience |
| MVP-lite | **SQ-M3 The Stamp** (Old Docks) | none |
| Post-MVP | A2-11 Proof of Work | A2-10 Phantom Subscribers |
| Content safety | Citizens are generic and unlabelled; no origin, status or group is ever shown | "Subscribers" are invented names on a list; no interactive or real persons; no link to trafficking |

---

## 7. GDD / SYSTEM_INFLUENCE contradictions and gaps found (Narrator, v0.2)

> **Status (15 Dec 2026):** all of C1–C18 are **resolved** in the design docs (GDD v0.3, SYSTEM_INFLUENCE v0.3, SYSTEM_ECONOMY_MARKET, SYSTEM_DEMOCRACY; see NARRATIVE_REVIEW_v0.2 §4). The table is kept as history. The design docs win where this table disagrees.

| # | Topic | Finding |
| --- | --- | --- |
| C1 | Heat vs Wanted Level | GDD §4 defines Heat 0–100 and Levels 1–3, but there is no mapping from Heat values to levels. Triggers say "jumps straight to Level 1 (or +35 Heat)"; per-sale Heat (+5/+12/+22) accumulates with no threshold given. |
| C2 | Police speed baselines | Level 1–2 speeds are relative to the Coupé (85%, 95%); Level 3 is relative to the Sedan (105%). With a Coupé at +35% top speed, Level 1 (≈115% of Sedan) is faster than Level 3 (105%). |
| C3 | Ultimatum vs MVP length | Prologue gives 7 in-game days (56 real minutes at 8 min/day); MVP target is 30–45 min. It is unclear whether the 7 days is a hard fail or flavour. |
| C4 | Locations mentioned but not mapped | "Militarized Quay" (§4.1) and "bridges/exits of Old Docks" (§4.2, §5.2) do not appear in the §6 layout or POI list. |
| C5 | Syndicate reputation | Required ≥ 20 for Harbor Ice and M4, but no scale or source of gain/loss is defined. |
| C6 | Cold Body Shop vs Level 3 | §4.2 says Level 3 cool-down is "45 seconds (or Cold Body Shop)", but the upgrade only clears Level 1–2 (§3.3). |
| C7 | Naming rule vs usage | The rule is now **English everywhere** (Homolander, 13 Dec), but the GDD, README and SYSTEM_INFLUENCE still contain Portuguese proper names (city, districts, factions, characters, outlets, fronts). The rename table (STORY_BIBLE §12) lists every change. The HPD acronym replaces PMP, which was never expanded. |
| C8 | The Mizzle Courier role | SYSTEM_INFLUENCE §5.2 treats it as the daily city headline screen (and Exposure "Rumours" at 20+ mentions the city paper), while §8 makes it a purchasable "neighbourhood newspaper" (M2) that needs a City Hall contact. Which paper reports Exposure before the player owns anything? |
| C9 | Tier 4 unlock vs Exposure | Tier 4 needs 3 laws and Exposure < 40; each law adds +10 to +20 Exposure, decay is −3/day and Tier 4 is locked at Exposure ≥ 40. The unlock window may be almost impossible without a long wait. |
| C10 | The Chains timing | SYSTEM_INFLUENCE §8.4 uses a The Chains story as the bigger-story option against the incorruptible journalist at M1–M2, but the faction arc is scheduled for Phase 4.4 (after Tier 3 and M3–M4). |
| C11 | Faction "District" labels | The Chains is in "District 3" (SYSTEM_INFLUENCE §6) while the GDD post-MVP lists "Downtown, Industrial Zone, Rich Suburbs" without numbering them; Downtown Cartel is District 2. This bible assigns Downtown = D2, The Cinders = D3. |
| C12 | Premise gap | The GDD and SYSTEM_INFLUENCE have no mechanic for NGOs, subsidies, quotas or Virtue Seals; the Virtue Industry premise currently exists only as the currency name. See P-06, P-07, P-17. |
| C13 | Economy sanity | Net margin per packaged Dock Weed dose is +37 WKC; 2,500 WKC + 450 WKC workbench in 30–45 min needs order quantities well above 1 dose. Order sizes are not specified. |
| C14 | Informant rule vs scripted betrayal | SYSTEM_INFLUENCE §4.2 makes contacts informants only when Loyalty < 20. Uncle Bertie's betrayal is scripted regardless of Loyalty; this needs a hidden-flag exception (P-25). |
| C15 | Votes vs seats | SYSTEM_INFLUENCE §3.3: each bought MP gives "1 vote" and laws need 2–3 votes. A parliament with 100 seats (this bible) cannot be won with 2–3 MPs. Propose "votes" as bloc tokens (1 bought MP = 1 bloc of ~10 seats; see DEMOCRACY_NARRATIVE §5). |
| C16 | One TV channel vs three | SYSTEM_INFLUENCE §8.3 M4 lists one TV channel ("MizzleTV"); v0.3 introduces AlarmNews 24 and Public Channel One. Needs a ruling: variants of M4, or new tiers. |
| C17 | Fuel and guns vs MVP scope | GDD has no fuel mechanic and firearms are post-MVP; gas stations and the gun shop are ambient or post-MVP only. |
| C18 | Elections not defined | SYSTEM_INFLUENCE mentions a Campaign Funding event but defines no election cycle, polling or party system (the Game Designer is writing SYSTEM_DEMOCRACY.md). |

> None of these are "fixed" in the narrative files. Missions use the GDD as written and flag the open points.
