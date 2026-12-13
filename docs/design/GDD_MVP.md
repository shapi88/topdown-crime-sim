# MVP Game Design Document — Top-Down Crime Sim

> **Version:** 0.2 (Sprint 1 — MVP District 1) · English edition  
> **Owner:** Game Designer & Narrative  
> **Engine / Target:** Godot 4.3 (2D top-down) · Steam (Windows x86_64 & macOS Universal)  
> **Design references:** *GTA 2* (top-down arcade driving, urban chaos, wanted level, factions) × *Schedule I* (production, packaging, customer management, upgrades and empire expansion).

---

## 1. Overview & Design Pillars

**High concept:** Start with nothing in a damp warehouse in Docas Velhas, cook and package contraband, tear through the streets in top-down arcade getaways to deliver orders under police pressure, and turn a survival hustle into a criminal empire.

### MVP Pillars
1. **Visceral driving & escapes (*GTA 2*):** Jumping into a car, drifting round a tight corner and shaking off a patrol has to be fun within the first 30 seconds.
2. **Tactile production & profit loop (*Schedule I*):** Producing, packaging, negotiating deliveries and reinvesting every Woke Coin into visible upgrades creates an addictive rhythm.
3. **Constant risk vs. reward:** Fast routes run past the police station; higher-margin products generate more *Heat*; carrying too much stock at once multiplies the risk of confiscation.
4. **Tight scope for Steam:** A single dense, replayable district (**Docas Velhas**) that proves the whole game loop before scaling up to the full city.

---

## 2. MVP Core Loop (District 1: Docas Velhas)

```text
[1. RESTOCK] ──► [2. PRODUCE & PACKAGE] ──► [3. TAKE ORDERS]
     ▲                                             │
     │                                             ▼
[6. REINVEST] ◄── [5. ESCAPE / COOL DOWN] ◄── [4. STREET DISTRIBUTION]
```

### Step Breakdown
1. **Restock:** Buy raw materials and packaging from the **Dock Supplier** (or pick up loose contraband crates on the quay, at police risk).
2. **Produce & Package (Hideout — Warehouse 4B):**
   - **Production Station:** Converts raw materials into bulk product (short timer; in Sprint 1 this can start as a direct interaction + progress bar).
   - **Packaging Station:** Packs batches into ready-to-sell doses (+30% market value and instant street sale).
3. **Take Orders (Phone / Pager in the HUD):**
   - Customers in Docas Velhas send periodic orders (product, quantity, offer in WKC, meeting point on the minimap and time limit).
   - The player accepts or declines (declining too often lowers customer loyalty; accepting and failing to deliver incurs a light penalty).
4. **Distribute (on foot or by car):**
   - Travel to the drop-off point; quick interaction with the customer (1–2 s) to swap goods for cash.
   - Night deliveries pay a **+20% risk bonus**, but there are more patrols on the avenues.
5. **Escape & Manage Wanted Level:**
   - Deals seen by the police, running people over or ramming patrol cars raise the **Wanted Level (1–3)**.
   - Breaking line of sight through narrow alleys or returning to the hideout (when not closely pursued) cools the alert down.
6. **Reinvest & Progress:**
   - Buy upgrades at Warehouse 4B (production speed, backpack/trunk capacity, faster vehicle, Heat reduction) and build capital/reputation to pay off the prologue debt and take over Docas Velhas.

### Day / Night Cycle (MVP)
- **Length:** 1 in-game day = **8 real minutes** (5 min day / 3 min night).
- **Day:** More civilian traffic, full visibility, fewer patrols in the alleys, stable demand.
- **Night:** Headlight/neon lighting, **+20% delivery value**, more alert patrols on the main avenues, more rival activity (*Os Ferrugem*).

---

## 3. Economy, Recipes & Progression Curve

> **Currency:** Woke Coin (abbreviation `WKC`, written after the amount: `150 WKC`). Fictional currency of Porto-Bruma.  
> **MVP length target:** 30–45 minutes to go from the starting `150 WKC` to paying off the `2,500 WKC` debt and unlocking the "Dockmaster" status.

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
- **Minutes 25–45 (Domination):** Reach Reputation ≥ 20 with the Syndicate, sell *Harbor Ice*, hire the first Runner and pay off the `2,500 WKC` debt to Uncle Brito, completing the MVP arc.

---

## 4. Police Wanted System (Wanted Level 1–3)

The system combines an internal **Heat meter (0–100)** with **3 Wanted Stars/Levels** shown in the HUD.

### 4.1 Heat / Wanted Triggers

| Player Action | Immediate Effect |
| --- | --- |
| Sale in view of an officer/patrol car | Jumps straight to **Level 1** (or +35 Heat) |
| Hard collision with a police car | Rises to **Level 1** (minimum) or **+1 Level** |
| Running over a civilian / repeated destructive driving | +20 Heat per incident |
| Selling *Rust Dust* / *Harbor Ice* in a watched zone | +12 / +22 accumulated Heat |
| Entering a restricted zone (Police Station / Militarized Quay) | Immediate **Level 2** |

### 4.2 Behaviour per Level

| Level | Title | Police Response | Speed / Aggression | Cool-Down Time (out of sight) |
| :---: | --- | --- | --- | :---: |
| **0** | Clean | Patrols follow fixed routes and ignore the player unless there's an offence | Normal | — |
| **1** | **Suspect** | 1 patrol car gives chase with siren on; tries to pull the player over | Moderate (85% of Coupé speed) | **15 seconds** |
| **2** | **Wanted** | 2 active patrol cars + 1 light roadblock on Station Avenue | High (95% of Coupé speed); attempts PIT manoeuvres | **30 seconds** |
| **3** | **Lightning Raid** | 3 fast cars + roadblocks on the bridges/exits of Docas Velhas | Very high (105% of Sedan speed); coordinated pursuit | **45 seconds** (or Cold Body Shop) |

### 4.3 Escaping & Arrest Penalty
- **Line of Sight (LoS):** While no car/officer has direct line of sight to the player, the cool-down timer counts down (star icon flashing in the HUD).
- **Hideouts & Alleys:** 2-tile-wide alleys block wide patrol cars; entering Warehouse 4B is only allowed out of line of sight.
- **Arrest ("BUSTED"):** Happens if the player is pinned (on foot or in a stopped car) next to an officer for **3 consecutive seconds**.
  - **Penalty:** Confiscation of the stock carried in inventory/trunk (stock stored in Warehouse 4B stays safe) + a fine of **20% of cash on hand** (minimum `100 WKC`, never takes the balance negative) + respawn at the door of the Docks Police Station.

---

## 5. World, Factions & Narrative

### 5.1 Setting: Porto-Bruma — District 1: Docas Velhas
**Porto-Bruma** is a humid harbor metropolis full of faded neon, rusting cranes, sheet-metal warehouses and wet avenues where headlights reflect off the asphalt. **Docas Velhas** ("the Old Docks") is the poorest and most chaotic part of the city: the perfect place to start out without catching the eye of the sharks downtown.

> **Naming note:** Place and character names stay in Portuguese (Porto-Bruma, Docas Velhas, Os Ferrugem, Os Correntes, Grupo Farol, Vasco, Tio Brito) because the city's Portuguese flavour is part of its identity. Generic locations, items, vehicles and products are translated into English for readability.

### 5.2 Factions

| Faction | Territory (MVP) | Gameplay Role | Starting Relationship |
| --- | --- | --- | --- |
| **Dock Syndicate** | South Quay & Harbor Warehouses | Controls the flow of reagents and raw materials. Fast deliveries to Syndicate members raise reputation and unlock `mat_cristal` (*Harbor Ice*) and 15% discounts. | Neutral (0) |
| **Os Ferrugem** ("the Rust Crew") | North Workers' Quarter & Alleys | Young, loud street gang. Direct MVP rival: if the player sells too much in the north without reputation, rival bikes/cars show up to intimidate customers or try to steal deliveries. | Suspicious (−10) |
| **Harbor Police (PMP)** | Station Avenue & Bridges | The law. Predictable patrols by day, tighter operations at night. | Hostile when caught in the act |
| **Downtown Cartel** *(Post-MVP)* | Financial Center (District 2) | Mentioned in dialogue as the next tier; sends an envoy at the end of the MVP. | Unknown |

### 5.3 Prologue Synopsis
**Vasco "Clean Hands" Mendes**, a former customs broker, was made the scapegoat when a container of chemicals vanished from the South Quay. Out of work and owing **2,500 WKC** to the loan shark **Tio Brito** ("Uncle Brito"), Vasco gets a seven-day ultimatum — and the rusty key to **Warehouse 4B**, an abandoned storeroom with a makeshift workbench and an old sedan parked outside. If he can't get product onto the street, dodge the PMP and keep *Os Ferrugem* at bay, he'll end up at the bottom of the estuary.

### 5.4 Key MVP Characters
- **Vasco Mendes (Protagonist):** Pragmatic, sarcastic, knows every shortcut in the docks.
- **Tio Brito / Uncle Brito (Creditor / First Contact):** Owner of the "Crooked Anchor" tavern. Provides the first customer contacts and collects the `2,500 WKC` debt.
- **Mestre Rui (Dock Syndicate):** Crane foreman; sells raw materials, no questions asked, to anyone who pays on time.
- **Rato (local Os Ferrugem leader):** Ambitious youngster who tries to charge the player a "corner tax" midway through the MVP.

### 5.5 Onboarding Missions (MVP Arc)
1. **M1 — *First Batch*:** Go to the Dock Supplier, buy `mat_folha` and `mat_saco`, then produce and package 3 doses of *Dock Weed* at Warehouse 4B.
2. **M2 — *Hot Delivery*:** Get in the car, accept 2 orders on the phone and deliver them in the Workers' Quarter before time runs out.
3. **M3 — *Heat on Your Back*:** A night delivery is interrupted by a patrol (forced Level 1). Lose the police through the alleys and get back to Warehouse 4B.
4. **M4 — *Dockmaster*:** Buy the Lv. 2 Workbench, reach Reputation 20 with the Syndicate and hand `2,500 WKC` to Uncle Brito — unlocking **Dockmaster** status and the narrative hook for District 2.

---

## 6. Level Design — District 1: Docas Velhas

### 6.1 Dimensions & Technical Metrics (Godot / Art alignment)
- **Base scale:** `32 × 32 px` per tile.
- **Sprint 1 prototype size:** `64 × 48 tiles` (`2048 × 1536 px`) — compact enough for instant action, expandable to `128 × 96` in Sprint 2.
- **Road widths:**
  - **Main Avenue:** `4 tiles` (128 px) — allows overtaking, wide drifts and police roadblocks.
  - **Side Streets:** `3 tiles` (96 px) — normal traffic flow.
  - **Alleys / Shortcuts:** `2 tiles` (64 px) — tight passage for a compact car or an on-foot escape; blocks group pursuits.
  - **Sidewalks:** `1 tile` (32 px) around blocks so pedestrians/customers can move safely.

### 6.2 Docas Velhas Top-Down Layout (Reference)

```text
                NORTH (Workers' Quarter — Customers & Os Ferrugem)
    +--------------------------------------------------------------------+
    | [Housing] ==North St== [Square] ==Alley== [Garage] == [Tavern]     |
    |      ||                    ||                ||           ||       |
    |   (Alley 2t)           (Ave 4t)          (St 3t)      (Ave 4t)     |
    |      ||                    ||                ||           ||       |
    | [Warehouse 4B] ==Central St== [Roundabout] === [PMP STATION] ===+  |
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
4. **Station Avenue (East):** Fastest route between South and North, but with constant PMP spawns and patrols — the classic risk vs. speed decision.
5. **"Crooked Anchor" Tavern (Northeast):** Meeting point with Uncle Brito to advance missions and pay off the debt.

---

## 7. MVP vs. Post-MVP Scope (Steam Realism)

| Feature | MVP (Sprints 1–2 / Playable Demo) | Post-MVP (Early Access / Steam Launch) |
| --- | --- | --- |
| **Map** | 1 District (Docas Velhas) | 3–4 Districts (Downtown, Industrial Zone, Rich Suburbs) |
| **Products** | 3 products (Tier 1–3) + Packaging | Custom mixes with effects on customers (*Schedule I* style) |
| **Vehicles** | 3 vehicles (Sedan, Van, Coupé) + Police Car | 12+ vehicles, motorbikes, zoned visual damage, customization |
| **Combat** | Ramming/running over + escape (driving focus) | *GTA 2*-style top-down firearms, faction shootouts |
| **Management** | 1 Hideout + 1 automated Runner | Multiple properties, money laundering, distributor network |
| **Police** | Levels 1–3 | Levels 1–5 (SWAT, helicopter with searchlight) |
| **Audio** | Core SFX + 1 dynamic ambient/action track | 3 in-car radio stations with satirical hosts |

---

## 8. Integration Notes for the Team (Sprint 1)

- **@Godot & Physics Engineer:**
  - Prioritise in the base prototype: on-foot movement (`CharacterBody2D`), entering/exiting the car (`E`), arcade driving with controlled drift, 1 working production/sale station at Warehouse 4B, a `WKC` counter, simple inventory and `WantedLevel` (0–3) wired to the HUD.
  - Store product/upgrade data in `Resource` (`.tres`) or JSON under `game/data/` using the IDs from Section 3 to make balancing easier.
- **@2D Art & Assets:**
  - Base tile `32×32 px`, *GTA 2*-style industrial neo-noir look (dark asphalt, yellow/white markings, rooftops with slight 2.5D depth, warm streetlights).
  - Sprint 1 priority: road/sidewalk/wall/water tiles, Vasco sprite, "Junker" sedan, PMP patrol car and HUD icons (`WKC`, wanted star, product, phone).
- **@Audio & Soundtrack:**
  - Priority SFX: order notification (pager/phone), cash register/sale, engine/acceleration, skid/collision and police siren with 2D positional effect.
- **@QA & Steam Launch:**
  - In Sprint 1, validate that the full loop (buy/produce → drive → sell → grow cash → test police wanted level) closes without blockers and exports cleanly on Windows x86_64 and macOS Universal.

---

## 9. Post-MVP Systems (Linked Documents)

| System | Phase | Document | Summary |
| --- | :---: | --- | --- |
| **Influence Network** (corruption & political power) | 4 | [`SYSTEM_INFLUENCE.md`](./SYSTEM_INFLUENCE.md) | 4 tiers (Street → City Hall → Parliament → Government), global Exposure meter, per-contact Loyalty, Media Control, moral choices and endings. The player never profits from human trafficking. |
