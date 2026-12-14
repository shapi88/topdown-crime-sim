# MVP Game Design Document — Top-Down Crime Sim

> **Version:** 0.3 (Sprint 2 — MVP District 1) · English edition  
> **Changelog:** v0.3 (2026-12-13) — every name is now English (Narrator's rename table, STORY_BIBLE §12); Heat→Wanted mapping and police speeds fixed; debt due at the end of in-game day 5; production, market, customers and buildings moved to [`SYSTEM_ECONOMY_MARKET.md`](./SYSTEM_ECONOMY_MARKET.md); new arrest and death rules; §9 links the Sprint 2 documents. Economy numbers unchanged except where SYSTEM_ECONOMY_MARKET §9 says so.  
> **Owner:** Game Designer & Narrative  
> **Engine / Target:** Godot 4.3 (2D top-down) · Steam (Windows x86_64 & macOS Universal)  
> **Design references:** *GTA 2* (top-down arcade driving, urban chaos, wanted level, factions) × *Schedule I* (production, packaging, customer management, upgrades and empire expansion).

---

## 1. Overview & Design Pillars

**High concept:** Start with nothing in a damp warehouse in Old Docks, cook and package contraband, tear through the streets in top-down arcade getaways to deliver orders under police pressure, and turn a survival hustle into a criminal empire.

### MVP Pillars
1. **Visceral driving & escapes (*GTA 2*):** Jumping into a car, drifting round a tight corner and shaking off a patrol has to be fun within the first 30 seconds.
2. **Tactile production & profit loop (*Schedule I*):** Producing, packaging, negotiating deliveries and reinvesting every Woke Coin into visible upgrades creates an addictive rhythm.
3. **Constant risk vs. reward:** Fast routes run past the police station; higher-margin products generate more *Heat*; carrying too much stock at once multiplies the risk of confiscation.
4. **Tight scope for Steam:** A single dense, replayable district (**Old Docks**) that proves the whole game loop before scaling up to the full city.

---

## 2. MVP Core Loop (District 1: Old Docks)

```text
[1. RESTOCK] ──► [2. PRODUCE & PACKAGE] ──► [3. TAKE ORDERS]
     ▲                                             │
     │                                             ▼
[6. REINVEST] ◄── [5. ESCAPE / COOL DOWN] ◄── [4. STREET DISTRIBUTION]
```

### Step Breakdown
1. **Restock:** Buy seeds, soil, fertilizer, pots, grow lamps, baggies and solvent at the **Dock Supplier**, **Chandlery & Hardware** and **Pill Pavilion** (or pick up loose contraband crates on the quay, at police risk). Full item table: SYSTEM_ECONOMY_MARKET §1.
2. **Produce & Package (Hideout — Warehouse 4B):**
   - **Pots:** plant a seed in soil, wait for it to grow (8 in-game hours = 160 s; faster with fertilizer and grow lamps) and harvest 6–8 bulk units of *Dock Weed*.
   - **Workbench (Lv. 2):** turns Dock Weed + solvent into *Rust Dust*, and solvent + reagent into *Harbor Ice*.
   - **Packaging Station:** Packs bulk units into ready-to-sell doses (1 baggie per dose). Customers only buy doses.
3. **Take Orders (Phone / Pager in the HUD):**
   - Customers in Old Docks send periodic orders (product, 2–10 doses, offer in WKC, meeting point on the minimap and time limit). Prices follow supply and demand (SYSTEM_ECONOMY_MARKET §2–3).
   - The player accepts or declines (declining too often lowers customer loyalty; accepting and failing to deliver incurs a light penalty).
4. **Distribute (on foot or by car):**
   - Travel to the drop-off point; quick interaction with the customer (1–2 s) to swap goods for cash.
   - Night deliveries pay a **+20% risk bonus**, but there are more patrols on the avenues.
5. **Escape & Manage Wanted Level:**
   - Deals seen by the police, running people over, ramming patrol cars or firing weapons raise **Heat**, which sets the **Wanted Level (1–3)** (§4).
   - Breaking line of sight through narrow alleys or returning to the hideout (when not closely pursued) cools the alert down.
6. **Reinvest & Progress:**
   - Buy upgrades at Warehouse 4B (production speed, backpack/trunk capacity, faster vehicle, Heat reduction), more pots and lamps, and build capital/reputation to pay off the prologue debt and take over Old Docks.

### Day / Night Cycle (MVP)
- **Length:** 1 in-game day = **8 real minutes** (5 min day / 3 min night).
- **Day:** More civilian traffic, full visibility, fewer patrols in the alleys, stable demand.
- **Night:** Headlight/neon lighting, **+20% delivery value**, more alert patrols on the main avenues, more rival activity (*The Rust Crew*).

---

## 3. Economy, Recipes & Progression Curve

> **Currency:** Woke Coin (abbreviation `WKC`, written after the amount: `150 WKC`). Fictional currency of Port Mizzle.  
> **MVP length target:** 30–45 minutes to go from the starting `150 WKC` to paying off the `2,500 WKC` debt and unlocking the "Dockmaster" status. **The debt is due at the end of in-game day 5 (real minute 40)**, with one grace extension (+2 days, +500 WKC); see SYSTEM_ECONOMY_MARKET §9.  
> **v0.3 note:** §3.1–3.2 below keep the v0.2 tables for reference. **The materials, recipes, yields and margins that apply from Sprint 2 are in SYSTEM_ECONOMY_MARKET §1 (seeds yield 6–8 doses, orders are 2–10 doses).** Base dose prices (60 / 155 / 310 WKC) and Heat per sale are unchanged.

### 3.1 Raw Materials & Consumables

| ID | Item | Cost (WKC) | Where to Get | Use |
| --- | --- | ---: | --- | --- |
| `mat_folha` | Seeds / Raw Leaf | 20 WKC | Dock Supplier | Tier 1 recipe |
| `mat_solvente` | Industrial Solvent | 45 WKC | Dock Supplier | Tier 2 recipe |
| `mat_cristal` | Harbor Reagent | 90 WKC | Dock Syndicate (Rep. ≥ 20) | Tier 3 recipe |
| `mat_saco` | Packaging Pack (×5) | 15 WKC | Dock Supplier | Package any product (3 WKC/unit) |

### 3.2 Recipes & Products (MVP)

| ID | Product | Tier | Ingredients | Prod. Time | Base Price (Bulk) | Packaged Price (+30%) | Net Margin (Packaged) | Heat per Sale | Unlock |
| --- | --- | :---: | --- | :---: | ---: | ---: | ---: | :---: | --- |
| `prod_erva` | **Dock Weed** | 1 | `1× mat_folha` | 8 s | 45 WKC | 60 WKC | **+37 WKC** | +5 | Start |
| `prod_ferrugem` | **Rust Dust** | 2 | `1× mat_folha` + `1× mat_solvente` | 14 s | 120 WKC | 155 WKC | **+87 WKC** | +12 | Workbench Lv. 2 upgrade |
| `prod_gelo` | **Harbor Ice** | 3 | `1× mat_solvente` + `1× mat_cristal` | 20 s | 240 WKC | 310 WKC | **+172 WKC** | +22 | Syndicate Reputation ≥ 20 |

*Sprint 1 note (base prototype):* To speed up the first playable build, the Engineer can enable only `prod_erva` at Station 1 and keep the Tier 2/3 IDs ready in the data table. Item IDs stay as they are (they are code identifiers, not player-facing text).

### 3.3 MVP Upgrades (Warehouse 4B & Logistics)

| ID | Upgrade | Cost (WKC) | Mechanical Effect |
| --- | --- | ---: | --- |
| `upg_mochila_1` | Reinforced Backpack | 250 WKC | On-foot inventory goes from 6 to 12 units |
| `upg_bancada_2` | Chem Workbench Lv. 2 | 450 WKC | Unlocks *Rust Dust* and cuts production time by 25% |
| `upg_embalagem_2` | Fast Sealer | 350 WKC | Instant packaging in batches of 5 doses |
| `upg_carro_furgao` | "Whale" Van (Commercial) | 800 WKC | 30-slot trunk, higher collision resistance |
| `upg_carro_coupe` | "Spark" Coupé (Sports) | 1,200 WKC | +35% top speed, nimble drift for Lv. 2–3 escapes |
| `upg_pintura` | Cold Body Shop | 900 WKC | Lets you clear Wanted Level 1–2 at the hideout for 150 WKC |
| `upg_corredor_1` | Street Runner (NPC) | 1,500 WKC | Automatically delivers 1 batch of *Dock Weed* every 60 s (keeps a 20% cut) |

### 3.4 Expected Progression Curve (District 1)
- **Minutes 0–10 (Survival):** Start with `150 WKC`, an old car (the "Junker" sedan) and Warehouse 4B. Make 4–6 *Dock Weed* deliveries, buy `upg_mochila_1`.
- **Minutes 10–25 (Escalation):** Unlock `upg_bancada_2`, start selling *Rust Dust*, face the first Lv. 1–2 chases and choose between the Van (volume) or the Coupé (speed).
- **Minutes 25–40 (Domination):** Reach Reputation ≥ 20 with the Syndicate (around minute 28), sell *Harbor Ice* and pay off the `2,500 WKC` debt to Uncle Bertie Bonds before the end of day 5 (expected around minute 34), completing the MVP arc. The minute-by-minute target table is SYSTEM_ECONOMY_MARKET §9.2.

---

## 4. Police Wanted System (Wanted Level 1–3)

The system combines an internal **Heat meter (0–100)** with **3 Wanted Stars/Levels** shown in the HUD.

**Heat → Wanted mapping (v0.3, fixes C1):**

| Heat | Wanted |
| :---: | :---: |
| 0–29 | 0 (Clean) |
| 30–59 | 1 |
| 60–84 | 2 |
| 85–100 | 3 |

"Jumps to Level N" in the table below means Heat is raised to the bottom of that band (30 / 60 / 85) if it is lower. *Engineer note:* the code uses `WANTED_THRESHOLDS = [0, 35, 65, 90]`; change it to `[0, 30, 60, 85]`.

### 4.1 Heat / Wanted Triggers

| Player Action | Immediate Effect |
| --- | --- |
| Sale in view of an officer/patrol car | Jumps straight to **Level 1** (Heat ≥ 30), or +35 Heat if already at Level 1+ |
| Hard collision with a police car | Rises to **Level 1** (minimum) or **+1 Level** |
| Running over a civilian / repeated destructive driving | +20 Heat per incident |
| Selling *Rust Dust* / *Harbor Ice* in a watched zone | +12 / +22 accumulated Heat |
| Entering a restricted zone (HPD Station / Militarized Quay gate) | Immediate **Level 2** |
| Firing near witnesses / hitting a police officer | +10 / +25 Heat (SYSTEM_ECONOMY_MARKET §6) |

### 4.2 Behaviour per Level

| Level | Title | Police Response | Speed / Aggression | Cool-Down Time (out of sight) |
| :---: | --- | --- | --- | :---: |
| **0** | Clean | Patrols follow fixed routes and ignore the player unless there's an offence | Normal | — |
| **1** | **Suspect** | 1 patrol car gives chase with siren on; tries to pull the player over | **100%** of "Junker" top speed | **15 seconds** |
| **2** | **Wanted** | 2 active patrol cars + 1 light roadblock on Station Avenue; officers may shoot (SYSTEM_ECONOMY_MARKET §6) | **115%** of Junker; attempts PIT manoeuvres | **30 seconds** |
| **3** | **Lightning Raid** | 3 fast cars + roadblocks on the two bridges out of Old Docks | **130%** of Junker; coordinated pursuit | **45 seconds** (drops to Level 2 first; then the Cold Body Shop works) |

**Police speeds (v0.3, fixes C2):** all speeds are relative to one baseline, the "Junker" sedan's top speed, and rise with the Wanted level. The "Spark" coupé (135%) can still outrun Level 3 with clean driving; the "Whale" van (90%) cannot outrun Level 2 and must use alleys. The Cold Body Shop clears Levels 1–2 only (fixes C6).

### 4.3 Escaping & Arrest Penalty
- **Line of Sight (LoS):** While no car/officer has direct line of sight to the player, the cool-down timer counts down (star icon flashing in the HUD).
- **Hideouts & Alleys:** 2-tile-wide alleys block wide patrol cars; entering Warehouse 4B is only allowed out of line of sight.
- **Arrest ("BUSTED"):** Happens if the player is pinned (on foot or in a stopped car) next to an officer for **3 consecutive seconds**.
  - **Penalty (v0.3):** the player wakes at the HPD Station, loses the **carried product and carried weapons**, pays a **300 WKC fine** (cash never goes negative) and the car is impounded (100 WKC to recover). Stock stored in Warehouse 4B stays safe. Heat resets to 0.
- **Death ("WASTED"):** wake at the Harbour Health Centre with 50 HP; lose all carried product and 20% of carried cash, pay a 150 WKC bill, lose the ammo in the magazine (weapons kept); Heat resets to 0. Full rules: SYSTEM_ECONOMY_MARKET §7.

---

## 5. World, Factions & Narrative

### 5.1 Setting: Port Mizzle — District 1: Old Docks
**Port Mizzle** is a humid harbor metropolis full of faded neon, rusting cranes, sheet-metal warehouses and wet avenues where headlights reflect off the asphalt, and the city has turned itself into a "theme park of virtue": mascots, parades, ribbon-cuttings and banners announcing "Phase 4 of 11". **Old Docks** is the poorest and most chaotic part of the city: the perfect place to start out without catching the eye of the sharks Downtown.

**Tone (Homolander, 13 Dec 2026):** absurdist cartoon, with mascots and parades (STORY_BIBLE §2). The satire targets institutions, hypocrisy and power, never groups of people. The currency name, Woke Coin (WKC), is the only place where that word is used.

> **Naming rule (v0.3, Homolander, 13 Dec 2026):** every name in the game is English: characters, places, districts, factions, institutions, outlets and terms. The Narrator's rename table (`docs/narrative/STORY_BIBLE.md` §12) is the reference. Vehicles keep their model names: "Junker", "Whale" and "Spark". Code IDs (`prod_*`, `mat_*`, `upg_*`) are not player-facing and do not change.

### 5.2 Factions

| Faction | Territory (MVP) | Gameplay Role | Starting Relationship |
| --- | --- | --- | --- |
| **Dock Syndicate** | South Quay & Harbor Warehouses | Controls the flow of reagents and raw materials. Fast deliveries to Syndicate members raise reputation and unlock `mat_cristal` (*Harbor Ice*) and 15% discounts. | Neutral (0) |
| **The Rust Crew** | North Workers' Quarter & Alleys | Young, loud street gang. Direct MVP rival: if the player sells too much in the north without reputation, rival bikes/cars show up to intimidate customers or try to steal deliveries. | Suspicious (−10) |
| **Harbor Police (HPD)** | Station Avenue & Bridges | The law. Predictable patrols by day, tighter operations at night. | Hostile when caught in the act |
| **Downtown Cartel** *(Post-MVP)* | Downtown (District 2) | Mentioned in dialogue as the next tier; sends an envoy at the end of the MVP. | Unknown |
| **The Chains** *(Post-MVP, text only)* | The Cinders (District 3) | Rival faction whose activity includes human trafficking. Always off-screen and text-only; the player never profits from it and can dismantle it or ignore it (SYSTEM_INFLUENCE §6). | Hostile |

### 5.3 Prologue Synopsis
**Victor "Clean Hands" Washburn**, a former customs broker, was made the scapegoat when a container of chemicals vanished from the South Quay. Out of work and owing **2,500 WKC** to the loan shark **Uncle Bertie Bonds**, Victor gets a five-day ultimatum — and the rusty key to **Warehouse 4B**, an abandoned storeroom with a makeshift workbench and an old sedan parked outside. If he can't get product onto the street, dodge the HPD and keep *The Rust Crew* at bay, he'll end up at the bottom of the estuary.

**Story beat (post-MVP, Act 4):** Uncle Bertie Bonds betrays Victor in the final act. This is a **scripted story beat**, separate from the Loyalty/informant system of SYSTEM_INFLUENCE §4.2 (documented there as an exception). The fate of the MOVE director (Director Cecily Haloway) is the player's choice at the Public Hearing.

### 5.4 Key MVP Characters
- **Victor Washburn (Protagonist):** Pragmatic, sarcastic, knows every shortcut in the docks.
- **Uncle Bertie Bonds (Creditor / First Contact):** Owner of The Crooked Anchor tavern. Provides the first customer contacts and collects the `2,500 WKC` debt.
- **Foreman Rudy Rigg (Dock Syndicate):** Crane foreman; sells raw materials, no questions asked, to anyone who pays on time.
- **Ratchet (local Rust Crew leader):** Ambitious youngster who tries to charge the player a "corner tax" midway through the MVP.

### 5.5 Onboarding Missions (MVP Arc)
1. **M1 — *First Batch*:** Go to the Dock Supplier, buy `mat_folha` and `mat_saco`, then produce and package 3 doses of *Dock Weed* at Warehouse 4B.
2. **M2 — *Hot Delivery*:** Get in the car, accept 2 orders on the phone and deliver them in the Workers' Quarter before time runs out.
3. **M3 — *Heat on Your Back*:** A night delivery is interrupted by a patrol (forced Level 1). Lose the police through the alleys and get back to Warehouse 4B.
4. **M4 — *Dockmaster*:** Buy the Lv. 2 Workbench, reach Reputation 20 with the Syndicate and hand `2,500 WKC` to Uncle Bertie Bonds before the end of day 5 — unlocking **Dockmaster** status and the narrative hook for District 2.

---

## 6. Level Design — District 1: Old Docks

### 6.1 Dimensions & Technical Metrics (Godot / Art alignment)
- **Base scale:** `32 × 32 px` per tile.
- **Sprint 1 prototype size:** `64 × 48 tiles` (`2048 × 1536 px`) — compact enough for instant action, expanded to `128 × 96` in Sprint 2 (room for Shop Row, Party Row, the Fire Hall, the Harbour Health Centre, Dock & Go and the gun shop; buildings are 3×3-tile blocks).
- **Road widths:**
  - **Main Avenue:** `4 tiles` (128 px) — allows overtaking, wide drifts and police roadblocks.
  - **Side Streets:** `3 tiles` (96 px) — normal traffic flow.
  - **Alleys / Shortcuts:** `2 tiles` (64 px) — tight passage for a compact car or an on-foot escape; blocks group pursuits.
  - **Sidewalks:** `1 tile` (32 px) around blocks so pedestrians/customers can move safely.

### 6.2 Old Docks Top-Down Layout (Reference)

```text
                NORTH (Workers' Quarter — Customers & The Rust Crew)
    +--------------------------------------------------------------------+
    | [Housing] ==North St== [Square] ==Alley== [Garage] == [Tavern]     |
    |      ||                    ||                ||           ||       |
    |   (Alley 2t)           (Ave 4t)          (St 3t)      (Ave 4t)     |
    |      ||                    ||                ||           ||       |
    | [Warehouse 4B] ==Central St== [Roundabout] === [HPD STATION] ===+  |
    | (HIDEOUT)                  ||               (High Risk!)      ||   |
    |      ||                    ||                                 ||   |
    | [Containers] ==Quay Ave== [Supplier] == [Cranes / South Quay]==    |
    +~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~+
                        WATER / ESTUARY (Southern Edge)
```

### 6.3 Points of Interest (POIs)
1. **Warehouse 4B (West-Center):** Player hideout, Production Station, Packaging Station, stock safe and parking garage. Has 2 exits (Central St + North Alley) to avoid ambushes.
2. **Dock Supplier (South-Center):** Raw material purchases; close to Warehouse 4B to cut early-game dead time.
3. **Workers' Quarter & Square (North):** 6–8 fixed customer drop-off points, linked by alleys that double as escape routes.
4. **Station Avenue (East):** Fastest route between South and North, but with constant HPD spawns and patrols — the classic risk vs. speed decision.
5. **The Crooked Anchor (Northeast):** Meeting point with Uncle Bertie Bonds to advance missions and pay off the debt.
6. **Militarized Quay gate (South-East, end of the South Quay):** the Dock Syndicate's fenced gate with cameras; restricted zone (instant Wanted 2). *(Fixes C4.)*
7. **The two bridges (East edge):** the **Station Avenue bridge** (north-east) and the **Quay bridge** (south-east) are the only road exits from Old Docks; Wanted 3 roadblocks spawn here. *(Fixes C4.)*
8. **Sprint 2 buildings:** see SYSTEM_ECONOMY_MARKET §5 (functions) and `docs/narrative/CITY.md` §6 (suggested positions).

---

## 7. MVP vs. Post-MVP Scope (Steam Realism)

| Feature | MVP (Sprints 1–2 / Playable Demo) | Post-MVP (Early Access / Steam Launch) |
| --- | --- | --- |
| **Map** | 1 District (Old Docks) | Downtown (D2), The Cinders (D3), Assembly Hill (D4), Beacon Heights (D5), Misty Meadows (D6) |
| **Products** | 3 products (Tier 1–3) + Packaging | Custom mixes with effects on customers (*Schedule I* style) |
| **Vehicles** | 3 vehicles (Sedan, Van, Coupé) + Police Car | 12+ vehicles, motorbikes, zoned visual damage, customization |
| **Combat** | Ramming/running over + escape; Sprint 2 adds fists, pistol and shotgun (SYSTEM_ECONOMY_MARKET §6) | SMG (Street tier), faction shootouts |
| **Management** | 1 Hideout (up to 8 pots, 4 grow lamps) + 1 automated Runner | Multiple properties, money laundering, distributor network |
| **Politics** | MVP: ambience (Party Row, rally). Sprint 2: polls, one Assembly election per cycle, rented blocs, 5 laws | Coalition brokering, riders, campaign finance (SYSTEM_DEMOCRACY) |
| **Police** | Levels 1–3 | Levels 1–5 (SWAT, helicopter with searchlight) |
| **Audio** | Core SFX + 1 dynamic ambient/action track | 3 in-car radio stations with satirical hosts |

---

## 8. Integration Notes for the Team (Sprint 1)

- **@Godot & Physics Engineer:**
  - Prioritise in the base prototype: on-foot movement (`CharacterBody2D`), entering/exiting the car (`E`), arcade driving with controlled drift, 1 working production/sale station at Warehouse 4B, a `WKC` counter, simple inventory and `WantedLevel` (0–3) wired to the HUD.
  - Store product/upgrade data in `Resource` (`.tres`) or JSON under `game/data/` using the IDs from Section 3 to make balancing easier.
- **@2D Art & Assets:**
  - Base tile `32×32 px`, *GTA 2*-style industrial neo-noir look (dark asphalt, yellow/white markings, rooftops with slight 2.5D depth, warm streetlights).
  - Sprint 1 priority: road/sidewalk/wall/water tiles, Victor sprite, "Junker" sedan, HPD patrol car and HUD icons (`WKC`, wanted star, product, phone).
  - Tone (v0.3): absurdist cartoon overlay (mascots, parade floats, banners) on top of the neo-noir base; Victor stays normal-proportioned.
- **@Audio & Soundtrack:**
  - Priority SFX: order notification (pager/phone), cash register/sale, engine/acceleration, skid/collision and police siren with 2D positional effect.
- **@QA & Steam Launch:**
  - In Sprint 1, validate that the full loop (buy/produce → drive → sell → grow cash → test police wanted level) closes without blockers and exports cleanly on Windows x86_64 and macOS Universal.

---

## 9. Post-MVP Systems (Linked Documents)

| System | Phase | Document | Summary |
| --- | :---: | --- | --- |
| **Economy, Market & Buildings** | Sprint 2 | [`SYSTEM_ECONOMY_MARKET.md`](./SYSTEM_ECONOMY_MARKET.md) | Materials and grow loop, price formula (demand × saturation × competition × events), customer archetypes and spawner numbers, NPC density targets, building functions, gun shop, health/death/arrest, rebalanced 45-minute economy. |
| **Democracy** (Assembly, polls, elections, laws) | Sprint 2 slice / 4 | [`SYSTEM_DEMOCRACY.md`](./SYSTEM_DEMOCRACY.md) | 5 parties, 100-seat Assembly (51 majority), 36-day cycle, poll model, rented and owned blocs, 5 Sprint 2 laws, levers with WKC/Exposure costs. |
| **Sprint 2 scope** | Sprint 2 | [`SPRINT2_SCOPE.md`](./SPRINT2_SCOPE.md) | What is in Sprint 2 per system, dependencies for the engineer, asset needs for art and audio. |
| **Narrative review** | — | [`NARRATIVE_REVIEW_v0.2.md`](./NARRATIVE_REVIEW_v0.2.md) | Verdicts on the Narrator's proposals (P-01..P-37, D-01..D-24) and resolutions of contradictions C1..C18. |
| **Influence Network** (corruption & political power) | 4 | [`SYSTEM_INFLUENCE.md`](./SYSTEM_INFLUENCE.md) | 4 tiers (Street → City Hall → Parliament → Government), global Exposure meter, per-contact Loyalty, Media Control, moral choices and endings. The player never profits from human trafficking. |

---

## 10. Content rules (mandatory)

- **Human trafficking exists only as the activity of the rival faction The Chains.** It is always off-screen and conveyed through text only. There are **no playable victims, no interactive victim NPCs and no explicit scenes**, and **the player never profits from it**; they can dismantle it or ignore it.
- **Fake documents are clearly fictional.**
- The theme is **declared in the Steam content survey** and considered for **PEGI/ESRB** ratings.
- **Satire targets institutions, hypocrisy and power** (politicians, media, corporations), never groups of people for who they are.
- **All parties, politicians and outlets are fictional.** No real parties or real people are referenced.
