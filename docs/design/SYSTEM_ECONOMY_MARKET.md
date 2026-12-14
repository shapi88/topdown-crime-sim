# System: Economy, Market & Buildings (Sprint 2)

> **Version:** 0.1 (Sprint 2 design) · English  
> **Owner:** Game Designer & Narrative  
> **Linked to:** [`GDD_MVP.md`](./GDD_MVP.md) §3–4 · [`SYSTEM_DEMOCRACY.md`](./SYSTEM_DEMOCRACY.md) (laws that change these modifiers) · [`SYSTEM_INFLUENCE.md`](./SYSTEM_INFLUENCE.md) · [`SPRINT2_SCOPE.md`](./SPRINT2_SCOPE.md) · Narrator: `docs/narrative/CITY.md` §6 (building names)  
> **Covers:** Homolander's v0.1.0 feedback points 1 (production from purchased materials), 2 (supply and demand), 3 (more customers), 7 (buildings), plus the producer's combat, health, death and arrest numbers.  
> **Changelog:** v0.1.1 (2026-12-13) — QA review: death drops Heat one Wanted level instead of resetting it, arrest fine scales with carried cash, shotgun damage clarified, SMG ammo 150 WKC per 30. v0.1 (2026-12-13) — first version: materials and grow loop, price formula, customer spawner numbers, NPC density targets, building functions, gun shop, health/death/arrest, rebalanced MVP economy (fixes Narrator contradictions C3 and C13).

**Code IDs are stable.** Existing IDs (`prod_erva`, `prod_ferrugem`, `prod_gelo`, `mat_folha`, `mat_solvente`, `mat_cristal`, `mat_saco`, `upg_*`) do not change. They are save-game keys, not player-facing text. New IDs below use English words. Player-facing names come from translation keys; the engineer adds the new keys to `strings.csv`.

**UI text rule (Metal Slug 2-style pixel UI):** shop and HUD labels are short, at most 12 characters (e.g. `SEEDS`, `BAGGIES x5`, `GROW LAMP`). Descriptions are one line of at most 40 characters.

**Time units:** 1 in-game day = 8 real minutes = 480 real seconds. **1 in-game hour = 20 real seconds; 1 real minute = 3 in-game hours.** Day = 06:00–21:00 (5 real min); night = 21:00–06:00 (3 real min).

---

## 1. Production from purchased materials (point 1)

### 1.1 Loop

```text
SHOP (seeds, soil, fertilizer, pots, lamps, baggies, solvent)
   │
   ▼
POT in Warehouse 4B: plant → grow (timer) → harvest bulk Dock Weed
   │                                    │
   │                                    ▼
   │                     WORKBENCH Lv. 2: Dock Weed + solvent → Rust Dust
   │                     WORKBENCH Lv. 2: solvent + reagent → Harbor Ice
   ▼
PACKAGING STATION: 1 bulk unit + 1 baggie → 1 dose (only doses are sold to customers)
```

- **Bulk vs doses:** harvests and workbench batches produce **bulk units**. Customers only buy **doses**. Packaging turns 1 bulk unit + 1 baggie into 1 dose. Suggested data: a `bulk_stock` dictionary keyed by the existing product IDs, next to the existing `product_stock` (doses). No new product IDs.
- **Selling bulk** (wholesale to the Dock Syndicate at the existing `base_price` 45 / 120 / 240) is post-MVP.

### 1.2 Item table

Icons marked **Art ✓** already exist on branch `art/sprint2` (seeds, pot, soil, fertilizer, grow lamp, small baggies, flask).

| ID | UI label | Price (WKC) | Sold at | Type | Use | Icon |
| --- | --- | ---: | --- | --- | --- | --- |
| `mat_folha` (existing) | `SEEDS` | 20 / seed | Dock Supplier, Chandlery & Hardware | Consumable | 1 seed = 1 planting | Art ✓ seeds |
| `mat_soil` (new) | `SOIL` | 10 / bag | Chandlery & Hardware | Consumable | 1 bag = 1 planting | Art ✓ soil |
| `mat_fertilizer` (new) | `FERTILIZER` | 15 / bag | Chandlery & Hardware | Consumable (optional) | Grow time ×0.75, yield +2 | Art ✓ fertilizer |
| `tool_pot` (new) | `POT` | 40 | Chandlery & Hardware | Reusable fixture | 1 plant slot in Warehouse 4B | Art ✓ pot |
| `tool_grow_lamp` (new) | `GROW LAMP` | 180 | Chandlery & Hardware | Reusable fixture | Grow time ×0.70 for the 2 pots under it | Art ✓ grow lamp |
| `mat_saco` (existing) | `BAGGIES x5` | 15 / pack of 5 | Dock Supplier, Dock & Go (+20%: 18) | Consumable | 1 baggie per dose (3 WKC/dose) | Art ✓ small baggies |
| `mat_solvente` (existing) | `SOLVENT` | 45 | Dock Supplier, Pill Pavilion | Consumable | Rust Dust and Harbor Ice batches | Art ✓ flask |
| `mat_cristal` (existing) | `REAGENT` | 90 | Dock Syndicate (Foreman Rudy Rigg), Rep. ≥ 20, max 6 per in-game day | Consumable | Harbor Ice batches | Palette swap of the flask icon (no new icon) |

**Fixture limits (Warehouse 4B, Sprint 2):** start with **2 pots and 2 bags of soil** (free, part of Uncle Bertie Bonds's "starter kit"). Maximum **8 pots** and **4 grow lamps** (1 lamp covers 2 adjacent pots). Pot slots are fixed positions in the warehouse interior (2 rows of 4).

No new icons are needed for materials. New icons are needed only for the weapons (§6).

### 1.3 Recipes, grow times and yields

| Product | Station | Inputs | Time (in-game) | Time (real) | Output (bulk) | Notes |
| --- | --- | --- | :---: | :---: | :---: | --- |
| `prod_erva` Dock Weed | Pot | 1 `mat_folha` + 1 `mat_soil` | 8 h | 160 s | 6 | Base grow |
| `prod_erva` Dock Weed | Pot + fertilizer | + 1 `mat_fertilizer` | 6 h | 120 s | 8 | ×0.75 time, +2 yield |
| `prod_erva` Dock Weed | Pot + lamp | (lamp fixture) | 5.6 h | 112 s | 6 | ×0.70 time |
| `prod_erva` Dock Weed | Pot + fertilizer + lamp | both | 4.2 h | 84 s | 8 | Multipliers stack |
| `prod_ferrugem` Rust Dust | Workbench Lv. 2 (`upg_bancada_2`) | 2 bulk `prod_erva` + 1 `mat_solvente` | 0.7 h | 14 s | 4 | Keeps the existing 14 s `production_time` |
| `prod_gelo` Harbor Ice | Workbench Lv. 2 | 1 `mat_solvente` + 1 `mat_cristal` | 1 h | 20 s | 3 | Keeps the existing 20 s; needs Syndicate Rep. ≥ 20 |
| Any dose | Packaging Station | 1 bulk + 1 baggie | — | 1 s / dose | 1 dose | `upg_embalagem_2`: 5 doses at once, instantly |

- **Plant interactions:** plant (1 s), harvest (2 s). A grown plant waits in the pot indefinitely (no spoilage in Sprint 2).
- **Data changes for the engineer:** `prod_ferrugem.ingredients` becomes `{"prod_erva": 2, "mat_solvente": 1}` with `yield: 4`; `prod_gelo.yield` becomes `3`. `prod_erva` no longer uses the Production Station; its 8 s `production_time` can stay in the data as unused. `upg_bancada_2` still cuts workbench time by 25% (14 s → 10.5 s, 20 s → 15 s).
- **The workbench queue** holds 1 batch in Sprint 2 (a queue is post-MVP).

### 1.4 Unit economics (at base price, before market modifiers)

| Product | Cost per dose | Base dose price (`packaged_price`) | Margin per dose | Old margin (v0.2) | Heat per sale |
| --- | ---: | ---: | ---: | ---: | :---: |
| Dock Weed | (20 + 10) ÷ 6 + 3 = **8 WKC** | 60 | **+52** | +37 | +5 |
| Dock Weed (fertilized) | (20 + 10 + 15) ÷ 8 + 3 = **8.6 WKC** | 60 | **+51** (more doses, faster) | — | +5 |
| Rust Dust | (2 × 5 + 45) ÷ 4 + 3 = **16.75 WKC** | 155 | **+138** | +87 | +12 |
| Harbor Ice | (45 + 90) ÷ 3 + 3 = **48 WKC** | 310 | **+262** | +172 | +22 |

Base dose prices (60 / 155 / 310) and Heat per sale are unchanged from GDD v0.2. **The fix for C13 is volume, not price:** one seed now yields 6–8 doses, and orders ask for 2–10 doses (§3), so one delivery earns 100–500 WKC instead of 37.

---

## 2. Dynamic supply and demand (point 2)

### 2.1 Price formula

The unit price of product `p` for an order in zone `z` is fixed when the order is created:

```text
raw  = P_base[p] × D[p] × Z[z,p,band] × (1 − S[z,p]) × C[z] × E[p,z] × N
unit = clamp(round(raw), 0.5 × P_base[p], 1.6 × P_base[p])
offer = qty × unit × A[archetype]         (rounded to the nearest 5 WKC)
```

| Term | Meaning | Default | Clamp |
| --- | --- | --- | --- |
| `P_base[p]` | Base dose price (`packaged_price`) | 60 / 155 / 310 | — |
| `D[p]` | City-wide demand index per product | 1.00 at start; random walk ±0.03 per in-game day; laws and events add to it | 0.85–1.20 |
| `Z[z,p,band]` | Zone demand for this product and time band (table §2.2) | 0.8–1.3 | — |
| `S[z,p]` | Saturation of this product in this zone (§2.3) | 0 | 0–0.50 |
| `C[z]` | Competition from rival factions (§2.4) | 0.85–1.00 | 0.75–1.00 |
| `E[p,z]` | Product of active event and law modifiers (§2.5) | 1.00 | 0.70–1.50 |
| `N` | Night bonus (existing `NIGHT_SALE_BONUS`) | 1.20 at night, else 1.00 | — |
| `A[archetype]` | Customer budget factor (§3.2) | 0.80–1.30 | — |

### 2.2 Zone demand `Z[z,p,band]` (Old Docks, Sprint 2 map 128×96)

Time bands: **Morning** 06–12 (2 real min) · **Afternoon** 12–18 (2 min) · **Evening** 18–21 (1 min) · **Night** 21–06 (3 min).

| Zone ID | Zone | Dock Weed (M / A / E / N) | Rust Dust (M / A / E / N) | Harbor Ice (M / A / E / N) |
| --- | --- | --- | --- | --- |
| `z_workers` | Workers' Quarter | 1.0 / 1.0 / 1.1 / 1.1 | 0.9 / 0.9 / 1.0 / 1.1 | 0.8 / 0.8 / 0.8 / 0.9 |
| `z_square` | Square | 1.0 / 1.1 / 1.2 / 1.1 | 1.0 / 1.0 / 1.1 / 1.2 | 0.9 / 0.9 / 1.0 / 1.0 |
| `z_shoprow` | Shop Row & Party Row | 0.9 / 1.0 / 1.0 / 0.9 | 1.0 / 1.1 / 1.1 / 1.0 | 1.0 / 1.1 / 1.1 / 1.0 |
| `z_quay` | South Quay & Containers | 1.1 / 1.0 / 0.9 / 0.8 | 1.0 / 1.0 / 0.9 / 0.9 | 0.9 / 0.9 / 0.9 / 1.0 |
| `z_station` | Station Avenue | 0.9 / 0.9 / 1.0 / 1.0 | 1.0 / 1.0 / 1.0 / 1.1 | 1.0 / 1.0 / 1.1 / 1.2 |
| `z_garage` | Garage, Fire Hall & Crooked Anchor | 0.9 / 0.9 / 1.0 / 1.0 | 1.0 / 1.0 / 1.1 / 1.2 | 1.1 / 1.1 / 1.2 / 1.3 |
| `z_dockgo` | Dock & Go (gas station) | 0.8 / 0.9 / 1.0 / 1.2 | 0.9 / 1.0 / 1.1 / 1.2 | 1.0 / 1.0 / 1.1 / 1.3 |

Design intent: Dock Weed sells everywhere; Rust Dust peaks in the Square and around the Garage at night; Harbor Ice peaks around the Garage, the Crooked Anchor and Dock & Go at night.

### 2.3 Saturation `S[z,p]` (decays over time)

- Each dose sold in zone `z` adds `k[p]`: **Dock Weed 0.03, Rust Dust 0.05, Harbor Ice 0.08**.
- Exponential decay every frame (or every 1 s tick): `S = S × exp(−Δh ÷ τ)`, with Δh in in-game hours and **τ = 6 in-game hours (120 real s)**. Half-life ≈ 4.2 in-game hours (83 real s).
- Cap: `S ≤ 0.50` (price never drops below half from saturation alone).
- Steady state for a constant sales rate `r` (doses per in-game hour) in one zone: `S ≈ k × r × τ`.
- Saturation is saved in the save file (7 zones × 3 products = 21 floats).

**Worked example (saturation):** the player sells only Dock Weed in the Workers' Quarter at 3.6 doses per real minute (1.2 doses per in-game hour). Steady state: S = 0.03 × 1.2 × 6 = **0.22**, so prices there drop to 78%. If the same volume is spread across 4 zones, each zone settles at S ≈ 0.05 (95%). **Spreading sales pays.**

**HUD hint:** in the phone's order list, a zone with S ≥ 0.25 shows a small down arrow next to the price (no numbers).

### 2.4 Competition `C[z]` (rival factions)

```text
R[z] = clamp(base_rival[z] + event_rival[z] − rep_rival ÷ 40, 0, 1)
C[z] = 1 − 0.20 × R[z]
```

| Zone | Rival | `base_rival` |
| --- | --- | :---: |
| Workers' Quarter | The Rust Crew | 0.50 |
| Square | The Rust Crew | 0.25 |
| South Quay & Containers | Dock Syndicate (only if Rep. < 0) | 0.30 if Rep. < 0, else 0 |
| Other zones | — | 0 |

- `rep_rival` is the player's reputation with that faction (−100 to +100). The Rust Crew starts at −10, so the Workers' Quarter starts at R = 0.75 → **C = 0.85**. At Rust Crew reputation +20, R = 0 → C = 1.00.
- RE-03 *Youth Cheque Day* sets `event_rival = +0.30` in the Workers' Quarter for 1 in-game day.
- Above R = 0.60, each delivery in the zone has a **10% chance** of a Rust Crew interception (bike rival appears; Sprint 2: the customer leaves and the order fails without penalty).
- Paying Ratchet's *corner tax* (M2b, 10% of Workers' Quarter sales for 2 in-game days) sets R = 0 there for its duration.

### 2.5 Event and law modifiers `E[p,z]`

Events come from the city-event scheduler (Narrator proposal P-04, accepted). At most **1 event per in-game day** in Sprint 2, rolled at 06:00 with a 60% chance. All modifiers multiply, then `E` is clamped to 0.70–1.50.

| Event | Sprint 2 | Price effect | Other effects | Duration |
| --- | :---: | --- | --- | --- |
| RE-01 No-Cars Inclusion Day (mascot parade) | ✓ | Square ×1.15 (all products) | Station Avenue closed to cars; patrols reroute | 1 in-game day |
| RE-05 Form 27-B | ✓ | — | Dock Supplier closed; Syndicate reagent +20% price | 12 in-game h |
| RE-09 Phantom Roadworks | ✓ | — | 1 random street closed | 1 in-game day |
| RE-25 Record Seizure Press Conference | ✓ | All zones ×1.25 | Patrols cluster at the HPD Station | 1 in-game day |
| RE-29 Parade of Pilots | ✓ | Station Avenue zone ×1.10 | Floats block LoS (help escapes) | 2 in-game h |
| RE-03 Youth Cheque Day | ✓ | via `C[z]` (§2.4) | Rust Crew bikes +2 | 1 in-game day |
| RE-27 Drug-Checking Awareness Campaign | later | `D[p]` −0.10 for 2 days | — | 2 days |
| Laws (SYSTEM_DEMOCRACY §6) | ✓ (5 laws) | See law table | Patrols, Heat decay, shop prices | While in force |

### 2.6 Worked examples (price)

1. **Morning, Workers' Quarter, Dock Weed, start of game.** D = 1.00, Z = 1.0, S = 0, C = 0.85, E = 1.0, N = 1.0 → unit = round(60 × 0.85) = **51 WKC**. A Dockhand (A = 1.00) orders 3 → offer = **155 WKC** (153 rounded to 5).
2. **Night, Square, Rust Dust, after RE-25.** D = 1.05, Z = 1.2, S = 0.10, C = 1 − 0.2 × 0.25 = 0.95, E = 1.25, N = 1.2 → raw = 155 × 1.05 × 1.2 × 0.9 × 0.95 × 1.25 × 1.2 = 250.5 → clamp max 1.6 × 155 = 248 → unit = **248 WKC**. A Night Owl (A = 1.10) orders 2 → offer = **545 WKC**.
3. **Over-saturated Workers' Quarter, Dock Weed, afternoon.** S = 0.45, C = 0.85 → raw = 60 × 1.0 × 0.55 × 0.85 = 28.05 → clamp min 30 → unit = **30 WKC**. The phone shows the down arrow; the player should sell elsewhere.

### 2.7 Counter-offers (haggling)

When accepting an order, the player can **Accept**, **Ask +10%** or **Ask +20%**. Acceptance chance for a markup `m`:

```text
P(accept) = clamp(1 − m ÷ tol[archetype], 0, 1)
```

Example: Consultant (tol 0.30): +10% → 67%, +20% → 33%. A refusal cancels the order; no reputation penalty, but that customer will not order again for 1 in-game day. The odds are shown on the button (Narrator proposal P-23, visible odds).

---

## 3. Customers (point 3) — numbers for the customer spawner

### 3.1 Orders

- **Global order timer:** the next order arrives after **T seconds (real)**: Morning 45 s, Afternoon 40 s, Evening 30 s, Night 35 s. ±25% random jitter.
- **Max open orders on the phone:** 3 (accepted or pending). Pending orders expire after 30 real seconds if not answered.
- **Picking an order:** choose a zone weighted by the active customers in it (§3.3), then an archetype from that zone's weights (§3.2), then a product from the archetype's product weights, restricted to unlocked products. If the product is not unlocked, fall back to Dock Weed.
- **Physical customers:** every order is tied to a customer NPC standing at a drop-off point. Customers without an order wander (they are part of the pedestrian pool, §4).
- **Delivery:** 1.5 s interaction; product is removed from the carried inventory (on foot) or the trunk (if the car is within 4 tiles).
- **Failure:** time runs out → the customer leaves; −2 loyalty with that customer; no WKC penalty.
- **Regulars:** after 5 successful deliveries to the same customer NPC (identity kept in the save), that customer becomes a **Regular** (archetype switches to `cust_regular`).

### 3.2 Archetypes

| ID | UI name | Products (weights) | Qty per order | Budget factor `A` | Tolerance `tol` | Time limit (in-game / real) | Bands | Zones (weight) |
| --- | --- | --- | :---: | :---: | :---: | :---: | --- | --- |
| `cust_dockhand` | DOCKHAND | Weed 100 | 2–4 | 1.00 | 0.10 | 6 h / 120 s | Morning, Afternoon | Quay 3, Workers 2, Station 1 |
| `cust_nightowl` | NIGHT OWL | Weed 70, Rust 30 | Weed 3–6, Rust 1–3 | 1.10 | 0.20 | 4.5 h / 90 s | Evening, Night | Square 3, Dock & Go 2, Garage 2 |
| `cust_consultant` | CONSULTANT | Rust 60, Ice 40 | 1–3 | 1.25 | 0.30 | 3 h / 60 s | Afternoon, Evening | Shop Row 3, Station 2, Square 1 |
| `cust_regular` | REGULAR | Weed 80, Rust 20 | 4–8 | 0.95 | 0.05 | 7.5 h / 150 s | All | Where they were recruited |
| `cust_highroller` | HIGH ROLLER | Ice 70, Rust 30 | 2–4 | 1.30 | 0.35 | 4.5 h / 90 s | Night | Garage 3, Dock & Go 2, Station 1 |
| `cust_bargain` | BARGAIN | Weed 100 | 5–10 | 0.80 | 0.00 | 9 h / 180 s | Afternoon | Workers 3, Square 2 |

- **Budget** (maximum WKC for the order) = qty × unit × A. **Tolerance** = the largest markup that can still be accepted (§2.7).
- **Unlocks:** High Roller appears only after Harbor Ice is unlocked; Consultant falls back to Rust Dust (or Dock Weed) when Ice (or Rust) is locked.
- Archetypes are **occupations and habits**, never identities. Customers are generic, unlabelled citizens (content rule, §10).

### 3.3 Active customers per zone and band (spawner targets)

Customers are pedestrians with the `customer` flag. They count inside the pedestrian cap of 40 (§4). **Global customer cap: 12.**

| Zone | Morning | Afternoon | Evening | Night |
| --- | :---: | :---: | :---: | :---: |
| Workers' Quarter | 2 | 2 | 2 | 2 |
| Square | 1 | 2 | 3 | 2 |
| Shop Row & Party Row | 1 | 2 | 2 | 1 |
| South Quay & Containers | 2 | 1 | 0 | 0 |
| Station Avenue | 0 | 1 | 1 | 1 |
| Garage, Fire Hall & Crooked Anchor | 0 | 0 | 1 | 2 |
| Dock & Go | 0 | 0 | 1 | 2 |
| **Total (≤ 12)** | **6** | **8** | **10** | **10** |

Spawn customers at drop-off points **outside the camera view** (more than 1 screen away), never in the player's line of sight. Sprint 2 adds drop-off points so that each zone has at least 3 (Workers' Quarter keeps its 6–8).

---

## 4. Target NPC and customer density (QA balancing targets)

Hard caps from the engineer's traffic system: **40 pedestrians** (customers included) and **16 civilian cars**. Police and rivals have their own small caps. Performance budget: **60 FPS on a MacBook Air** (Apple M1 baseline, 1280×720 and the native window) and on Steam Deck.

| Band | Pedestrians (of 40) | of which customers (of 12) | Civilian cars (of 16) | Police cars (Wanted 0) | Police officers on foot | Rust Crew bikes |
| --- | :---: | :---: | :---: | :---: | :---: | :---: |
| Morning | 28 | 6 | 12 | 2 | 2 | 1 |
| Afternoon | 32 | 8 | 16 | 2 | 2 | 1 |
| Evening | 36 | 10 | 14 | 3 | 2 | 2 |
| Night | 24 | 10 | 8 | 3 | 1 | 3 |
| RE-01 parade (car-free day) | 40 | 10 | 4 | 2 | 3 | 1 |

**Police by Wanted level** (added to the Wanted 0 baseline; max **6 police cars** and **4 officers on foot** at once):

| Wanted | Extra police cars | Roadblocks |
| :---: | :---: | :---: |
| 1 | +1 | 0 |
| 2 | +2 | 1 (Station Avenue) |
| 3 | +3 | 2 (the two bridges, GDD §6.3) |

**Performance rules (for the engineer, tested by QA):**
- Full simulation (physics, NavigationAgent2D, animation) only within **1.5 screens** of the player. Beyond that, pedestrians are culled and respawned at off-screen spawn points to keep the band target; cars follow lane splines without physics.
- NavigationAgent2D path requests are staggered: **at most 4 path updates per physics frame**; pedestrians repath every 1.0 s, cars every 0.5 s, police in pursuit every 0.25 s.
- CPU budget per frame on the MacBook Air: **AI ≤ 3 ms, physics ≤ 4 ms, rendering ≤ 6 ms**.
- **QA acceptance:** with every cap reached and a Wanted 3 chase in progress, average ≥ 60 FPS and 1% low ≥ 50 FPS for 5 minutes.
- If a band target cannot be held at 60 FPS, reduce pedestrians first (down to 24), then civilian cars (down to 10). Customers are never reduced below the table in §3.3.

---

## 5. Building functions (point 7)

Art made all 9 buildings as **3×3-tile blocks (96×96 px)**; shop variants reuse the shop block with a different sign. Names come from the Narrator's CITY.md §6.

| Building (Art block) | In-game name (Old Docks) | Gameplay function | Interactions | Costs / pays | Phase |
| --- | --- | --- | --- | --- | :---: |
| Police station | **HPD Station** | Restricted zone (instant Wanted 2); patrol spawns; arrest respawn point (§7) | **Impound desk:** recover a car impounded after an arrest | Impound fee **100 WKC** | Sprint 2 |
| Fire station | **Old Docks Fire Hall** (Sparky the Safety Salamander) | Fire truck spawn (moving obstacle and siren); its yard is a **cool-down spot** | Standing in the yard out of LoS: the Wanted cool-down timer runs **×1.5** | Free | Sprint 2 (ambient + yard); fire events later |
| Hospital | **Harbour Health Centre** (acts as the hospital in Old Docks; St. Gullible's General is Downtown, post-MVP) | Death respawn point; healing above 30 HP; ambulance spawn | **Full heal** | **100 WKC** (§7) | Sprint 2 |
| Shop (hardware/garden) | **Chandlery & Hardware** (Shop Row) | Grow materials and fixtures | Buy menu (§1.2) | Seeds, soil, fertilizer, pots, lamps | Sprint 2 |
| Shop (pharmacy/chem supply) | **Pill Pavilion** (Shop Row) | Second source of solvent (useful during RE-05 Form 27-B) | Buy menu | Solvent 45 WKC | Sprint 2 |
| Shop (packaging) | **Dock Supplier** (existing POI) | Packaging, seeds and solvent (tutorial shop for M1) | Buy menu | Baggies, seeds, solvent | Sprint 2 (exists) |
| Shop (ambient variants) | Corner Mart, Pawn & Pals, Headline Hut | Customer hubs; Headline Hut shows the daily headline (P-01) | Headline Hut: read the headline | Free | Sprint 2 (signs only); Pawn & Pals fence later |
| Gun shop | **Lawful Arms & Paperwork Ltd.** | Weapons and ammo (§6) | Buy menu with a one-click "licence form" gag (no waiting) | §6 prices | Sprint 2 (pistol, shotgun); SMG needs the Street tier |
| Gas station | **Dock & Go** | Night customer hub; car repair; patrol gossip | **Repair** (restores the car to intact); **Coffee with the patrol** (shows police cars on the minimap for 1 in-game hour = 20 s); baggies at +20% (18 WKC) | Repair **80 WKC**; coffee **20 WKC** (once per in-game day) | Sprint 2 (no fuel: P-30 rejected) |
| Party HQ | **Party Row** (5 offices) and **Megaphone Barn** (PFF) | Democracy hub: polls, party capture, renting blocs (SYSTEM_DEMOCRACY) | Buy a poll, rent a bloc, view capture | SYSTEM_DEMOCRACY §7 | MVP: posters and rally only; Sprint 2: democracy slice |
| TV station | **Relay Mast** (Old Docks); **MizzleTV Studios** (Beacon Heights) | Airtime purchases | Sprint 2: airtime is bought by phone (no building visit); the mast is decor | SYSTEM_DEMOCRACY §7 | Sprint 2 (phone); studios post-MVP |
| Parliament | **Assembly Palace** (Assembly Hill) | Where Assembly votes happen | Sprint 2: votes are shown on the phone and the daily headline; no visit | — | Building post-MVP (block kept for Assembly Hill) |

**Not in Sprint 2:** fire events, Pawn & Pals fence (sell looted crates), St. Gullible's Hospital Waiting List (P-20), Assembly Palace interior, TV studio interiors.

---

## 6. Gun shop — Lawful Arms & Paperwork Ltd.

Numbers announced by the producer; use them as written.

**Fists** (`wpn_fists`): always available, **10 damage**, melee, free.

| ID | UI label | Damage | Fire rate | Magazine / max reserve | Price | Ammo | Unlock | Icon |
| --- | --- | --- | --- | --- | ---: | --- | --- | --- |
| `wpn_pistol` | `PISTOL` | 25 | 3/s | 12 / 72 | 600 WKC | 12 rounds for 40 WKC | Available from the start | **New icon needed** |
| `wpn_shotgun` | `SHOTGUN` | 8 pellets, 9 damage each (max 72 point-blank), short range | 1.2/s | 6 / 36 | 1,800 WKC | 6 shells for 60 WKC | From in-game day 3 | **New icon needed** |
| `wpn_smg` | `SMG` | 12 | 10/s | 30 / 180 | 3,500 WKC | 30 rounds for 150 WKC | Requires the Influence Street tier | **New icon needed** |

**Balance reference (v0.1.1):** DPS pistol 75 (3.3 WKC/round), shotgun up to 86 point-blank (10 WKC/shell), SMG 120 (5 WKC/round). The SMG hits hardest and its ammo costs the most per round.

Ammo IDs (suggested): `ammo_pistol`, `ammo_shotgun`, `ammo_smg` (UI `AMMO` + weapon icon; no extra icon).

**Police and Heat:**
- A police officer's shot deals **15 damage**.
- Firing near witnesses: **+10 Heat**.
- Hitting a police officer: **+25 Heat**.
- Design addition (for the engineer): officers draw weapons only at **Wanted 2+**, or at Wanted 1 if the player has fired at police. This keeps Wanted 1 a driving chase.

**Notes:**
- The SMG stays locked until Influence Tier 1 (Street) exists (SYSTEM_INFLUENCE §3.1, post-MVP), so in Sprint 2 builds it is visible in the shop as locked.
- The Narrator's licence chain (P-34) is reduced to flavour text in the buy menu in Sprint 2.
- Satire stays on paperwork and process. No real gun brands or models.

**Asset needs:**
- **Art:** 3 weapon icons (pistol, shotgun, SMG); player holding poses for pistol, shotgun and SMG (8 directions, idle + fire); muzzle flash (3 sizes); bullet tracer and shotgun pellet spread; shell casing particle; impact sparks (metal, concrete); police officer aim and fire frames; health bar and ammo counter in the HUD (short labels: `HP`, `12/72`); hospital and HPD "wake up" screen cards.
- **Audio:** pistol, shotgun and SMG shots (3 variations each, pitch/volume randomised); reload per weapon; empty-magazine click; bullet impacts (metal, concrete, car body); police gunfire (distinct from the player's); punch whoosh and hit for fists; low-health heartbeat loop under 30 HP; hospital wake chime; arrest sting.

---

## 7. Health, Death & Arrest

**Health:** the player has **100 HP**.

| Rule | Value |
| --- | --- |
| Automatic regeneration | Up to **30 HP** only (design addition: +1 HP/s after 5 s without damage) |
| Healing above 30 | Only at the hospital (Harbour Health Centre): **full heal for 100 WKC** |
| Police shot | 15 damage |
| Fists | 10 damage |

**Death ("WASTED"):**
1. The player wakes at the hospital with **50 HP**.
2. Loses **all carried product** and **20% of carried cash**, then pays a **150 WKC** bill.
3. Keeps weapons but **loses the ammo in the magazine** (reserve ammo is kept).
4. **Heat drops one Wanted level**, to the floor of the level below: Wanted 3 → Heat 60, Wanted 2 → Heat 30, Wanted 1 → Heat 0 (v0.1.1: stops dying on purpose as a cheap Heat wipe).
5. The stash in Warehouse 4B is safe.

**Arrest ("BUSTED")** (replaces GDD v0.2 §4.3: 20% of cash, minimum 100):
1. The player wakes at the HPD Station.
2. Loses **carried product** and **carried weapons**, and pays a fine of **300 WKC + 25% of carried cash** (v0.1.1: arrest always costs more than death when carrying a lot of cash).
3. The car used in the chase is impounded (impound desk, 100 WKC, §5).
4. Heat resets to 0 (as in Sprint 1).
5. The stash in Warehouse 4B is safe.

**Edge rule (design addition):** cash never goes negative. If the bill or fine is higher than the cash on hand, cash goes to 0.

**Worked example:** the player dies carrying 1,000 WKC and 8 doses. They lose the 8 doses, then 20% (200 WKC), then pay 150 WKC → **650 WKC** left, 50 HP, Heat 85 → 60. If they had been arrested instead: 8 doses and their pistol lost, fine 300 + 250 = 550 → **450 WKC** left, Heat 0, car impounded.

---

## 8. Reputation scales (fixes C5)

All faction reputations run from **−100 to +100**.

| Faction | Start | Gains | Losses | Thresholds |
| --- | :---: | --- | --- | --- |
| Dock Syndicate | 0 | Syndicate order delivered on time +4; every 200 WKC spent at Foreman Rudy Rigg +1; Rudy's errand +5 | Late or failed Syndicate order −3; selling on the South Quay while Rep. < 0 −2; BUSTED while carrying Syndicate reagent −5 | **≥ 20:** Harbor Ice and `mat_cristal` unlock; **≥ 50:** −15% on reagent |
| The Rust Crew | −10 | Pay the corner tax +10; deliver a Rust Crew order +3 | Sell in the Workers' Quarter while R ≥ 0.6 −1 per sale; ram a Rust Crew bike −5 | **≥ 20:** no competition in their zones (C = 1.0) |

Syndicate orders: from minute ~15, 1 in 5 orders in the South Quay zone is a Syndicate order (same archetype rules, Dockhand prices). The expected time to reach Rep. 20 is minute 26–30.

---

## 9. Rebalanced MVP economy (fixes C3 and C13)

### 9.1 Key rules

| Rule | v0.2 | v0.3 (this document) |
| --- | --- | --- |
| Debt to Uncle Bertie Bonds | 2,500 WKC, "seven days" | **2,500 WKC, due at the end of in-game day 5 (real minute 40)** |
| Missed deadline | Undefined | **One grace extension:** +2 in-game days, debt +500 WKC (3,000). A second miss shows the non-graphic "The Estuary" card (P-11) and offers to reload the day-5 autosave |
| Dock Weed yield | 1 leaf → 1 unit | 1 seed + 1 soil → 6 bulk (8 with fertilizer) |
| Order size | Undefined (1 dose) | 2–10 doses by archetype |
| Starting kit | 150 WKC, Junker, Warehouse 4B | Same + **2 pots + 2 soil** |
| Trunk sizes | Whale 30 | **Junker 12, Spark 8, Whale 30** |
| Arrest | 20% of cash (min 100) | Product + weapons + 300 WKC + 25% of carried cash (§7) |

### 9.2 Progression table — first 45 minutes (expected competent player)

Simulated with the §2–§3 rules: average realised price multiplier 0.97 (Dock Weed) and 0.95 (Rust Dust, Harbor Ice), about 0.55–0.8 completed orders per real minute, and no arrests. QA should treat these as targets with ±20% tolerance.

| Real min | In-game | Cash (WKC) | Doses sold (cumulative W / R / I) | What happens |
| :---: | --- | ---: | --- | --- |
| 0 | Day 1, 08:00 | 150 | 0 / 0 / 0 | M1: buy 2 seeds + 2 packs of baggies (70 WKC); plant 2 pots |
| 4 | Day 1, 20:00 | ≈ 320 | 3 / 0 / 0 | First harvest (12 bulk); M2 first deliveries |
| 8 | Day 2, 08:00 | ≈ 690 | 11 / 0 / 0 | M3 night chase (forced Wanted 1) |
| 9 | Day 2 | ≈ 640 | — | Buys `upg_mochila_1` (250) |
| 12 | Day 2, 20:00 | ≈ 930 | 20 / 0 / 0 | Buys fertilizer routinely |
| 13 | Day 2 | ≈ 870 | — | Buys 2 more pots (80) → 4 pots |
| 16 | Day 3, 08:00 | ≈ 890 | 30 / 0 / 0 | Buys `upg_bancada_2` (450); Rust Dust unlocked; shotgun unlocks at the gun shop |
| 20 | Day 3, 20:00 | ≈ 1,480 | 36 / 2 / 0 | First Rust Dust orders (Night Owl, Consultant) |
| 21 | Day 3 | ≈ 1,380 | — | Buys 1 grow lamp (180) |
| 24 | Day 4, 08:00 | ≈ 1,130 | 43 / 5 / 0 | Buys the "Whale" van (800) or saves for the Spark |
| 28 | Day 4, 20:00 | ≈ 1,900 | 51 / 7 / 0 | Syndicate Rep. reaches 20 → Harbor Ice unlocked |
| 32 | Day 5, 08:00 | ≈ 2,550 | 58 / 9 / 1 | High Roller orders start; second lamp (180) at min 30 |
| 34 | Day 5, 14:00 | ≈ 2,550 → ≈ 50 | 60 / 10 / 1 | **M4 Dockmaster: debt paid** (18 in-game hours = 6 real minutes before the deadline) |
| 40 | Day 6, 08:00 | ≈ 1,760 | 71 / 14 / 3 | Deadline passed safely; M5 hook |
| 45 | Day 6, 23:00 | ≈ 2,830 | 79 / 17 / 4 | Free play; saving for the Runner (1,500) or Spark (1,200) |

**Totals at minute 45:** about 7,100 WKC net earned, 4,440 WKC spent (debt 2,500 + 1,940 upgrades and fixtures). A slower player (−20%) pays the debt around minute 40, on the deadline. A player who is arrested twice loses about 600–900 WKC and uses the grace extension.

### 9.3 Balancing levers (for QA)

| Lever | Default | Effect of +10% |
| --- | --- | --- |
| Order timer (§3.1) | 45 / 40 / 30 / 35 s | Fewer orders → debt paid ≈ 3 min later |
| Dock Weed yield | 6 (8 fertilized) | Production stops being a bottleneck sooner |
| Saturation `k[p]` | 0.03 / 0.05 / 0.08 | Stronger push to spread sales |
| Saturation τ | 6 in-game h | Slower recovery of saturated zones |
| Debt | 2,500 WKC | +250 → paid ≈ 2 min later |

---

## 10. Content rules (mandatory, every document)

- **Human trafficking exists only as the activity of the rival faction The Chains.** It is always off-screen and conveyed through text only. There are **no playable victims, no interactive victim NPCs and no explicit scenes**, and **the player never profits from it**; they can dismantle it or ignore it. No item, recipe, customer, shop, building or price in this document involves people as goods.
- **Fake documents are clearly fictional** (invented seals, names and formats of the fictional city of Port Mizzle).
- The theme is **declared in the Steam content survey** and considered for **PEGI/ESRB** ratings.
- **Satire targets institutions, hypocrisy and power** (politicians, media, corporations), never groups of people for who they are. Customer archetypes are occupations and habits only.
- **All parties, politicians and outlets are fictional.** No real parties, people, brands or gun models.
- Drug use and its harm are never glamorised in UI text; consequences (Neighbourhood Condition, headlines) are planned post-MVP.

---

## 11. Data for the engineer

Suggested files under `game/data/economy/` (JSON or `.tres`):

| File | Contents |
| --- | --- |
| `items.json` | id, label key, price, shops, type (consumable/fixture/weapon/ammo), stack size, icon |
| `recipes.json` | product id, station, inputs, time (s), yield, unlock |
| `market.json` | P_base, k[p], τ, clamps, zone demand table (§2.2), rival bases (§2.4) |
| `customers.json` | archetypes (§3.2), order timer per band, zone customer targets (§3.3) |
| `density.json` | NPC density per band (§4), police by Wanted level |
| `buildings.json` | building id, block, services, prices (§5) |
| `weapons.json` | §6 table |

**Save data to add:** `bulk_stock`, pot states (seed, fertilized, time left), fixtures, saturation per zone/product, `D[p]`, faction reputations, regular-customer IDs, weapons and ammo, HP, debt deadline and grace flag.

**Suggested signals:** `plant_ready(pot_index)`, `price_changed(zone_id, product_id)`, `order_created(order)`, `reputation_changed(faction_id, value)`, `player_died()`, `player_busted()`.
