# Sprint 2 Scope

> **Version:** 0.1 · English  
> **Owner:** Game Designer & Narrative (scope proposal; final cut by the producer)  
> **Linked to:** [`SYSTEM_ECONOMY_MARKET.md`](./SYSTEM_ECONOMY_MARKET.md) · [`SYSTEM_DEMOCRACY.md`](./SYSTEM_DEMOCRACY.md) · [`GDD_MVP.md`](./GDD_MVP.md) v0.3 · [`NARRATIVE_REVIEW_v0.2.md`](./NARRATIVE_REVIEW_v0.2.md)  
> **Changelog:** v0.1 (2026-12-13) — first version, from Homolander's v0.1.0 feedback (8 points) and the producer's task split.

**Sprint goal:** Old Docks feels alive and has a real economy: you buy materials, grow and cook, sell into a market that reacts, among traffic and many customers, and you can save. Politics is a small but playable slice. Release target: **v0.2.0**.

**Scope rule:** if something is at risk, cut from the bottom of each table ("Stretch") first. Nothing post-MVP enters without the producer's approval.

---

## 1. Per system: in Sprint 2 vs later

| # | System (feedback point) | In Sprint 2 | Stretch (cut first) | Later (post-MVP) |
| --- | --- | --- | --- | --- |
| 1 | **Production with materials** | 8 materials/fixtures (§1.2 of ECONOMY); pots (2 free, max 8); grow timers; fertilizer; grow lamps; workbench recipes; bulk vs doses; packaging | Workbench queue of 1 batch | Mixes with effects, wholesale bulk sales, plant spoilage |
| 2 | **Supply and demand** | Price formula with D, Z, S, C, E, N; saturation with decay; Rust Crew competition; 6 scheduler events (RE-01, RE-03, RE-05, RE-09, RE-25, RE-29; ECONOMY §2.5); counter-offers with visible odds | Down-arrow hint on saturated zones | Neighbourhood Condition meter, Premium Pink, Mizzle-gram feed |
| 3 | **More customers** | 6 archetypes; order timer per band; 12 customer cap; 3+ drop-offs per zone; Regulars after 5 deliveries | Syndicate orders in the South Quay | Regular-customer storylines (P-15) |
| 4 | **Story missions** | M1–M4 updated to the new economy; M2b Corner Tax; M5 hook; debt deadline (5 days + 1 grace) and "The Estuary" soft-fail card | SQ-M4 Community Policing Day | All other side quests, Acts 2–4 |
| 5 | **Save / load** | `user://save.json` with atomic write, `.bak` and autosave (engineer's plan); schema v2 adds every field listed in ECONOMY §11 and DEMOCRACY §11 | Save slots (3) | Steam Cloud |
| 6 | **Traffic and NPC AI** | Pedestrians (cap 40) and civilian cars (cap 16) with NavigationAgent2D; density per band (ECONOMY §4); police by Wanted level | Ambulance and fire truck as moving obstacles | Traffic lights, accidents |
| 7 | **Buildings** | HPD Station (impound), Fire Hall (yard), Harbour Health Centre (heal, respawn), Dock Supplier, Chandlery & Hardware, Pill Pavilion, gun shop, Dock & Go (repair, coffee), Party Row + Megaphone Barn | Corner Mart, Pawn & Pals, Headline Hut (signs only) | Assembly Palace, TV studios, St. Gullible's, fire events, fuel (rejected) |
| 8 | **Democracy** | Polls, 1 election per 36-day cycle (first on game day 21), auto coalition, rented blocs, 5 laws, bought polls, airtime and attack ads, bury in committee, capture (≤ 79), Exposure lite | Attack ads | Coalition brokering, riders, Backlash, campaign finance, owned blocs (Tier 3), decrees |
| — | **Combat (producer)** | Fists, pistol, health (regen to 30), death and arrest rules (ECONOMY §6–7) | Shotgun | SMG (needs the Influence Street tier), faction shootouts |

**Risk note:** combat was post-MVP in GDD v0.2. With pistol, health, death and police gunfire it is the biggest new chunk in this sprint. Recommended order: pistol + health + death/arrest first; the shotgun only if traffic and save/load are done.

---

## 2. Dependencies for the engineer

| Order | Task | Depends on | Design reference | Notes |
| :---: | --- | --- | --- | --- |
| 1 | **Save/load v2** (atomic, `.bak`, autosave at 06:00 each in-game day and on entering 4B) | — | ECONOMY §11, DEMOCRACY §11 | Start now; add fields as systems land; the debt grace reload uses the day-5 autosave |
| 2 | **Traffic & NPC AI** (NavigationAgent2D, lane splines for cars, culling beyond 1.5 screens, staggered path updates) | 128×96 map blockout | ECONOMY §4 | Start now; QA perf target 60 FPS on MacBook Air |
| 3 | **Data files** (`game/data/economy/*.json`) and `bulk_stock` | — | ECONOMY §1, §11 | Keep existing IDs; add translation keys for new labels (short UI text) |
| 4 | **Shops** (generic shop scene + buy menu driven by `items.json`) | 3 | ECONOMY §1.2, §5 | One scene, three sign variants |
| 5 | **Pots & growing** (8 fixed pot slots, timers, lamps) | 3, 4 | ECONOMY §1.3 | Timers in in-game hours; saved |
| 6 | **Market** (price formula, saturation, competition, event modifiers) | 3 | ECONOMY §2 | Pure functions; unit-test the three worked examples |
| 7 | **Customer spawner & orders** (archetypes, bands, caps, drop-offs, counter-offers) | 2, 6 | ECONOMY §3 | Customers are flagged pedestrians from the traffic pool |
| 8 | **City-event scheduler** | 6 | ECONOMY §2.5 | 1 event per day max |
| 9 | **Heat/Wanted fixes** (thresholds 30/60/85, police speeds 100/115/130%) | — | GDD §4 | Small change in `GameState` |
| 10 | **Health, weapons, death & arrest** | 2 (police AI) | ECONOMY §6–7 | Pistol first |
| 11 | **Democracy slice** (`Assembly` autoload, phone app, Party Row) | 1, 6, 8 | DEMOCRACY §3–7 | Last; mostly UI and data |

---

## 3. Asset needs

### 3.1 Art (in addition to what is on `art/sprint2`)

| Asset | Status | Notes |
| --- | --- | --- |
| Production icons (seeds, pot, soil, fertilizer, grow lamp, baggies, flask) | ✓ done | Reagent = palette swap of the flask |
| 9 building blocks (3×3 tiles, 96×96) | ✓ done | Shop block needs **sign decals**: Dock Supplier, Chandlery & Hardware, Pill Pavilion, Corner Mart, Pawn & Pals, Headline Hut, Dock & Go, Lawful Arms & Paperwork Ltd. |
| Pot in 4 growth stages + lamp on/off (32×32) | **New** | For the Warehouse 4B interior |
| Workbench Lv. 2 sprite | **New** | Replaces the Sprint 1 station |
| Weapon icons: pistol, shotgun, SMG | **New icon needed** | ECONOMY §6 |
| Player weapon poses, muzzle flashes, tracers, casings, impacts, police aim/fire frames | **New** | ECONOMY §6 |
| HUD: HP bar, ammo counter, Exposure bar, order price arrow | **New** | Short labels, pixel UI |
| Customer variants (6 archetype palettes on the civilian base) | **New** | Occupations only, no identity markers |
| Party Row posters (5 parties × 3 cycle phases) and 5 mascot floats | **New** | Hopey the Sunrise, Old Salty, The Invisible Hand, Megaphone Mike, Dashboard Dave |
| Phone app screens: ASSEMBLY, shops, orders with counter-offer | **New** | Metal Slug 2-style UI |
| Election Night card, "The Estuary" card, hospital and HPD wake cards | **New** | Non-graphic |

### 3.2 Audio

| Asset | Status |
| --- | --- |
| Traffic ambience, shop bell and cash register, fire truck and ambulance sirens | Assigned by the producer |
| Plant/harvest foley, workbench bubbling loop, packaging rustle | **New** |
| Weapons: pistol, shotgun, SMG (3 variations each), reloads, empty click, impacts, police gunfire, fists | **New** |
| Low-health heartbeat, hospital wake chime, arrest sting | **New** |
| Price-hint blip on the phone, counter-offer accept/refuse stings | **New** |
| Parade brass band loop (mascot parades), rally megaphone crowd, Election Night jingle | **New** |

---

## 4. QA focus (input for the Sprint 2 test plan)

- **Save robustness:** kill the game during a save; corrupt `save.json` (the `.bak` must load); load a v1 save into v2 (migration with defaults).
- **Performance:** all caps (40 pedestrians, 16 cars, 6 police cars) + Wanted 3 chase on the MacBook Air: ≥ 60 FPS average, 1% low ≥ 50 FPS.
- **Economy:** the progression table in ECONOMY §9.2 within ±20%; debt paid between minutes 30 and 40 for a competent player.
- **Market:** the three worked examples in ECONOMY §2.6 reproduce exactly.
- **Democracy:** the worked examples in DEMOCRACY §4.4–4.5 and §6.3 reproduce exactly (use `debug_day_seconds`).
- **Content rules:** no human-trafficking content outside text-only references to The Chains; no real parties or people; "Woke Coin" is the only use of that word.

---

## 5. Content rules (mandatory)

- **Human trafficking exists only as the activity of the rival faction The Chains.** It is always off-screen and conveyed through text only. There are **no playable victims, no interactive victim NPCs and no explicit scenes**, and **the player never profits from it**; they can dismantle it or ignore it. Nothing about The Chains is in Sprint 2.
- **Fake documents are clearly fictional.**
- The theme is **declared in the Steam content survey** and considered for **PEGI/ESRB**.
- **Satire targets institutions, hypocrisy and power**, never groups of people for who they are.
- **All parties, politicians and outlets are fictional.** No real parties or real people.
