# City Guide — Port Mizzle (the Theme Park of Virtue)

> **Status:** v0.3 draft — pending Homolander review  
> **Owner:** Narrator (narrative) · **Date:** 2026-12-13  
> **Read with:** [GDD_MVP.md](../design/GDD_MVP.md) · [SYSTEM_INFLUENCE.md](../design/SYSTEM_INFLUENCE.md)
> **Language rule:** English only — all place, faction and character names are English (rename table in [STORY_BIBLE.md](./STORY_BIBLE.md) §12).
> **Scope rule:** MVP = Old Docks only. Everything else is marked **post-MVP**. All numbers are placeholders for the Game Designer to tune.

---

## 0. Purpose

A concrete description of the city for **2D Art** and **level design**. Old Docks (MVP) is specified down to tile-level suggestions. Other districts are **post-MVP** and specified at a "blockout and mood" level so Art can plan a coherent visual language.

**Fixed facts from the GDD (do not change):** tile 32×32 px; Sprint 1 map 64×48 tiles (expandable to 128×96); road widths Avenue 4 tiles, Street 3, Alley 2, Sidewalk 1; pure top-down with 2.5D roofs and a thin south facade; palette from ART_DIRECTION.md.

**Colour rule reminder (ART_DIRECTION §4):** green = economy/product, amber = light/heat, red = danger, blue = police. District palettes below therefore use **teal, rust, concrete, violet and warm white** for identity. *Violet (#6A4C93 family) for politics/Influence UI is a PROPOSAL for Art, not an existing swatch.*

---

## 1. Port Mizzle at a glance

```text
                              N
        Misty Meadows        Beacon Heights
        (rich suburbs, NW)         (media quarter, NE)
              \                      /
               \   Assembly Hill
                \  (Parliament + Government, N-centre, raised)
                 \        |
                  +-------+--------- The Cinders
   Old Docks --|  DOWNTOWN (centre) |   (industrial, E)
   (SW, harbour)  |  City Hall,     |   The Chains
   MVP            |  finance        |
                  +-----------------+
   ~~~~~~~~~~~~~~~~~~~ ESTUARY (south edge, open to the sea) ~~~~~~~~~~~~~~
```

- **Water:** the estuary runs along the whole south edge. Old Docks is the only district with working quays; Downtown has a promenade (the "Downtown Promenade"); The Cinders has dead slipways.
- **Rain and fog:** "Mizzle" is mist plus drizzle, and the city is named for it. Fog bands drift across all districts; the further north-west, the cleaner and brighter the air.
- **Transit spine:** **Station Avenue** (Station Avenue in the GDD) is the south-north spine from Old Docks to Downtown. Post-MVP, the player leaves Old Docks by this avenue (and a bridge, see §3.1 note).
- **Vertical gradient:** the richer and more political, the higher the ground. Old Docks is at sea level; Assembly Hill is literally on a hill.
- **Official branding:** every district has the same teal-and-white municipal signage from **MOVE** and the **Fair Tide Plan**; the "Conscious City" logo (a lighthouse inside a speech bubble, mascot-ified as **Lumi the Lighthouse**) appears everywhere, in decreasing states of repair as you go south.

| District | Position | Scope | Controlled by | Heat profile | Gameplay role |
| --- | --- | :---: | --- | :---: | --- |
| **Old Docks** | SW, harbour | **MVP** | Dock Syndicate (south), The Rust Crew (north), HPD (east) | Medium | Start, production, delivery loop, debt |
| **Downtown** | Centre | post-MVP | Downtown Cartel, City Hall, MOVE | High | City Hall tier, laundering fronts, M1–M2 |
| **The Cinders** | East | post-MVP | The Chains (text-only faction) | Medium-high | The Chains arc; document warehouses; industrial supply |
| **Assembly Hill** | North-centre | post-MVP | Parliament, ACU, Government | Very high (visible law) | Tier 3–4 politics; laws; ministers |
| **Beacon Heights** | North-east | post-MVP | Beacon Group | Low street Heat, high Exposure | Media M3–M5 |
| **Misty Meadows** | North-west | post-MVP | Gated community boards, NGO retreats | Low | Rich customers; high margin; Exposure risk from "neighbours" |

*Heat profiles are qualitative. Any numeric change (e.g. Heat per sale multipliers per district) is a **PROPOSAL — needs Game Designer approval**.*

### 1b. Theme-park layer (tone B: absurdist cartoon)

Port Mizzle is a **theme park of virtue**. Under the harbour-noir base map, every district carries a cheerful, exaggerated "civic campaign" layer that Art can add as an **object/overlay layer** (mascots, floats, banners, inflatables). Victor is the only "normal" thing in the picture.

| Element | Description | Where it appears |
| --- | --- | --- |
| **Lumi the Lighthouse** | Official city mascot of the Fair Tide Plan: a lighthouse in a speech bubble, with arms, thumbs-up, permanent smile | Posters, banners, roof decals, costume NPC at ribbon-cuttings |
| **Sally the Seal** | Literal seal mascot of the Virtue Seal programme; sells the stickers | Shutters, kiosks, MOVE Tower |
| **Officer Wagsworth** | Giant inflatable police dog of the Harbor Police "Community Policing" campaign | HPD Station, Station Avenue |
| **Clipboard Carl** | Walking clipboard mascot of the compliance audits | Warehouse 4B street, Garage, Downtown |
| **Parade of Pilots** | A recurring parade of floats, each a "pilot programme" that was never rolled out | Station Avenue, Downtown, Assembly Hill |
| **Ribbon-cutting stage** | A reusable prop: stage, giant scissors, ribbon and a politician who cuts it for things that are not finished | All districts |
| **Absurd civic campaigns** (posters) | "Hug a Form Day", "Walk Backwards for Equity Week", "Silent Shouting Day", "Say It Twice, Mean It Once" | Everywhere |

**Floats (for the Parade of Pilots; animated multi-tile props, 4–6 tiles long):** the Giant Suggestion Box ("Results in 2031"), the Inflatable Bike Lane (ends at a wall), the Eleven Phases Float (ten are empty), the Impact Report Tower (a stack of 80-page PDFs on a flatbed), the Participatory Panel Boat (a stage on a barge that goes nowhere).

**Signature gag per district (tone B):**
| District | Mascot / gag | Notes |
| --- | --- | --- |
| Old Docks | The Smiling Crane (dead crane with a cartoon face), the Giant Suggestion Box, inflatable Officer Wagsworth | MVP |
| Downtown | MOVE Tower with a roof-sized Lumi; the Conflict of Interest Commission's permanent scaffolding; ribbon-cutting stage | post-MVP |
| The Cinders | **No mascots, no parade floats, no gags in The Chains' areas** (serious tone). Other Cinders spots may keep gags (call centre, shipyard) | post-MVP |
| Assembly Hill | Statue of the Conscious Citizen with a moving ribbon; flag-handing mascots | post-MVP |
| Beacon Heights | Inflatable microphone mascot, "ON AIR" parade, red-carpet floats | post-MVP |
| Misty Meadows | Gala ice sculptures of Impact Reports; a golf course with an "inclusive" hole that has no hole | post-MVP |

### 1c. New locations from the trends briefing (13 Dec) — all PROPOSALS for Art/Level Design

| Location | District | Scope | Notes |
| --- | --- | :---: | --- |
| **Neighbourhood Service Counter** (rubber-stamp office) | Old Docks, Square | MVP | Ethel Stampwell's counter (SQ-M3). One window, one stamp, a coffee machine nobody may touch |
| **Conflict of Interest Commission (being installed)** | Downtown, next to City Hall | post-MVP | Permanent scaffolding, a sign "Opening Soon (Phase 1 of 11)", a plastic plant |
| **Official Truth Regulator (OTR)** | Downtown | post-MVP | Glass office that rates newspaper articles with smiley faces (flavour only, RE-22/RE-28) |
| **Pensions & Whatnot Ltd. call centre** | The Cinders | post-MVP | Rows of headset desks (text-only helpline; no characters of note) |
| **Citizen Service Centre (the Penthouse)** | Downtown, top of a tower | post-MVP | A luxury penthouse that City Hall bought; reachable only by a lift that costs 10 WKC a ride |
| **Fixed Bout Arena** | Old Docks, behind the South Quay warehouses | post-MVP | Informal fight nights (cartoon brawls, no blood); sponsored by the "Sports Integrity Foundation" |
| **"Sunshine Health Plan" office** | Downtown | post-MVP | Phantom-subscriber front (Paperwork vs Fraud) |
| **The Notary of the Corner** | Old Docks (post-MVP expansion) / Downtown | post-MVP | A kerbside stall with a stamp and a folding chair |
| **St. Gullible's General Hospital** | Downtown | post-MVP | The hospital whose waiting list rises when the player uses the ambulance route |
| **Clubland: "Club Equity"** | Downtown | post-MVP | Nightclub where Premium Pink is sold |

---

## 2. District 1 — OLD DOCKS (MVP)

> "The poorest and most chaotic part of the city" — GDD §5.1. A harbour whose cranes still turn, only because nobody has found the correct form to stop them.

### 2.1 Position in the city
South-west corner of Port Mizzle. Water on the whole south edge (southern edge of the map). Station Avenue leaves the map on the east (post-MVP exit to Downtown). The north edge is bounded by blocks of social housing and a flyover (non-playable) that cuts it off from Misty Meadows.

### 2.2 Layout (from GDD §6.2) with suggested tile positions
> Positions are **suggestions** for the level designer on the 64×48 Sprint 1 map (x = column 0–63, y = row 0–47, origin top-left). Art/LD may shift them as long as the relative layout and road widths of the GDD stay.

```text
 y=0   NORTH — Workers' Quarter  (customers, The Rust Crew)
 y~4   [Housing]==North St==[Square]==Alley==[Garage]==[Crooked Anchor]
 y~12     ||(Alley 2t)        ||(Ave 4t)       ||(St 3t)      ||(Ave 4t)
 y~22  [Warehouse 4B]==Central St==[Roundabout]===[HPD STATION]===+
         (HIDEOUT)            ||                  (high risk)      ||
 y~34  [Containers]==Quay Ave==[Dock Supplier]==[Cranes / South Quay]
 y~44  ~~~~~~~~~~~~~~~~~~~ WATER / ESTUARY ~~~~~~~~~~~~~~~~~~~~~~~~
        x=0..14        x=15..30           x=31..46        x=47..63
```

| POI | Zone | Suggested tiles (x, y) | Size | Notes |
| --- | --- | --- | --- | --- |
| **Warehouse 4B** (hideout) | West-centre | (4–13, 20–27) | ~10×8 | Production + Packaging stations, stock safe, parking; 2 exits: Central St (south-east door) and North Alley (north door, 2-tile alley) |
| **Dock Supplier** | South-centre | (22–28, 33–38) | ~7×6 | Raw materials; close to 4B to cut early dead time |
| **Containers** (Containers) | South-west | (2–14, 33–40) | stacked blocks | Stacks form a maze; loose crates to loot at police risk |
| **South Quay / Cranes** | South-east | (40–60, 33–42) | long quay | Dock Syndicate base; Foreman Rudy Rigg's crane |
| **Roundabout** (Roundabout) | Centre | (30–34, 21–25) | r ≈ 3 | Central traffic knot; where all routes cross |
| **HPD Station** | East-centre | (44–52, 20–27) | ~9×8 | Restricted zone: instant Level 2 (GDD §4.1) |
| **Square** | North-centre | (22–30, 3–10) | ~9×8 | Customer hub; benches; fountain without water; the Participatory Panel (suggestion box) |
| **Workers' Quarter** (Workers' Quarter / Housing) | North-west | (3–14, 3–10) | 3–4 blocks | 6–8 drop-off points across the north; The Rust Crew tags |
| **Garage** | North-centre-east | (36–44, 3–9) | ~8×6 | Cold Body Shop access point later; car parts, oil, rusty ramp |
| **The Crooked Anchor** (tavern) | North-east | (50–58, 3–9) | ~8×6 | Uncle Bertie Bonds's tavern (GDD: "Crooked Anchor"). |

**Roads (GDD widths):**
- **Station Avenue (Station Avenue, 4 tiles):** runs north-south along the east side, past the HPD station; fastest, most patrolled.
- **Quay Ave / Quay Avenue (4 tiles):** south, parallel to the water.
- **Central St / Central Street (3 tiles):** east-west spine from 4B to the Roundabout.
- **North St / North Street (3 tiles):** east-west through the Workers' Quarter.
- **Alleys (2 tiles):** between 4B and the Quarter, around the Square and through the Containers; they block patrol cars.

### 2.3 Zones, mood and architecture

| Zone | Architecture | Palette (from ART_DIRECTION) | Mood | Street props |
| --- | --- | --- | --- | --- |
| **South Quay / Cranes** | Rusted portal cranes, corrugated warehouses, concrete bollards, wooden piers | Docks/wood (#563A26, #7A5436), Rust (#6C3628, #944C36), water (#122638, #1A384E) | Heavy, cold, wet | Crates, bollards, tied boats, a **dead crane with a MOVE banner "Works of Enhancement — Phase 4 of 11"** and a smiling cartoon crane mascot painted on its cab |
| **Containers** | Stacks of rust and industrial-teal containers, some painted over with *municipal murals* | Rust + industrial teal (#1C4A58, #2A6C7C) | Claustrophobic, maze-like | Containers with "Reserved for Community Reflection" stickers; sealed forms in plastic sleeves |
| **Workers' Quarter** | 3–4 storey brick tenements, metal roofs, laundry, window air-conditioners | Brick (#5C2E2A, #804038), roofs (#30323A, #444852), amber windows | Dense, lived-in, noisy | Laundry lines, mattresses, satellite dishes, wall posters of the Fair Tide Plan ("Conscious City 2030") with Lumi the Lighthouse giving a thumbs-up |
| **Square** | Cracked square with a dry fountain, kiosk and soup kitchen | Cracked concrete (#585D66, #9298A2), warm lamps | Social, exposed (witnesses!) | **Participatory Panel** (padlocked suggestion box: "Results in 2031"), benches, the Square Soup Kitchen cart, an unfinished **"Inclusive Bike Lane"** painted in teal and ending at a wall |
| **HPD Station / Station Avenue** | Brutalist concrete station, barriers, cameras | Concrete + police blue accents (#2E7CF6, #1C2C4E) | Controlled, bright | Barriers, patrol cars, a banner "Community Policing: We Listen More, We Arrest Better" beside a giant inflatable police-dog mascot (**Officer Wagsworth**) |
| **Garage** | Open-front garage, oil stains, lifts | Rust + asphalt | Gritty, mechanical | Tyres, compressor, hand-painted sign |
| **The Crooked Anchor** | Corner tavern, two storeys, anchor sign hanging crooked | Wood + amber | Warm refuge | Anchor sign askew, rain-soaked awning, empty shot glasses, a framed "Virtue Seal" nobody has ever seen hung straight |
| **Warehouse 4B** | Sheet-metal warehouse, rolling garage door, makeshift workbench | Metal roof (#444852), green accents for product (#42E880) only on interactives | Private, nervous | Lab tools (row 3 tileset), a leaking skylight, a faded "CLOSED — COMPLIANCE AUDIT IN PROGRESS" notice |

### 2.4 Satire in the environment (Art can carry the jokes)
- **MOVE teal** (#2A6C7C family) is the colour of institutions: banners, stickers, "Virtue Seal" decals on shutters. A shuttered shop with a fresh seal reads as "Closed but Certified".
- **Phase banners:** public works are marked "Phase X of 11" with years that don't arrive ("Completion: 2031").
- **Murals:** committee-painted murals with slogans such as "We Co-Create the Future" painted over graffiti, then re-tagged by The Rust Crew.
- **Signs:** "Reflective Recycling Point" (a sign with no bin), "Participatory Panel", "Conscience Hotline" (tip line phone number on an HPD poster).
- **Never** use signage that jokes about identity groups. The satire is paper, process and slogans.

### 2.5 Control, Heat and gameplay role

| Zone | Controlled by | Heat (qualitative) | Sales hotspot? | Unlocks / role |
| --- | --- | :---: | :---: | --- |
| South Quay / Cranes | Dock Syndicate | Low–Medium (cameras by the "militarized" gate) | No | Raw materials; Syndicate reputation; Foreman Rudy Rigg |
| Containers | Neutral | Low | No | Looting crates (police risk); escape maze |
| Workers' Quarter | The Rust Crew (north) | Medium; rival interference without reputation | **Yes** — 6–8 fixed drop-offs | M2 deliveries; Ratchet's corner tax |
| Square | Neutral | Medium (many civilians) | **Yes** | Customer hub; Mrs. Ida Ladle; Participatory Panel |
| Station Avenue / HPD | HPD | **High** | Risky | Fastest route, instant Level 2 in the station (GDD §4.1) |
| Garage | Neutral | Low | No | Cold Body Shop (GDD §3.3) |
| Tavern | Uncle Bertie Bonds | None (safe interior) | No | Mission hub; debt payment |
| Warehouse 4B | Player | None (out-of-sight entry) | No | Production, packaging, upgrades |

**Night variant:** neon on the Square and Tavern, amber lamps along Station Avenue, deeper water blues, rival (The Rust Crew) bikes in the north. Night adds +20% to deliveries (GDD §2).

**Missing in the GDD layout (flag for Level Design):** "Militarized Quay" and "bridges" are mentioned in §4 but not located in §6 (see QUESTS.md §7, C4). *Suggestion:* a fenced "Militarized Quay" at the far east of the South Quay and one road bridge over a canal on Station Avenue at the north-east.

**PROPOSALS for Old Docks (new points; Art/LD only if approved):**
1. **Neighbourhood Service Counter** — a small MOVE satellite counter kiosk next to the Square (teal facade). Needed for the "The Stamp" quest (QUESTS SQ-M3). *PROPOSAL — needs Game Designer approval.*
2. **Mural wall** by The Rust Crew near the Quarter that changes after story beats. *Art-only.*

---

## 3. Post-MVP districts

> Everything below is **post-MVP**. Layouts are blockouts only.

### 3.1 DOWNTOWN (centre) — District 2

**Position:** north of Old Docks along Station Avenue; centre of the map. A grid of wide avenues (4-tile) with promenades facing the estuary ("Downtown Promenade").

**Landmarks:**
- **City Hall** — a neo-classical building with a glass annex ("Listening Annex") in MOVE teal.
- **MOVE Tower** — a 14-storey glass tower with a giant lighthouse-in-speech-bubble logo on the roof (top-down: logo visible as a roof decal).
- **Downtown Exchange / Financial Center** — Downtown Cartel's turf; "Sleekman & Associates" brass plate.
- **Fine Foam** (laundromat), **Panel & Paint** (body shop), **High Tide** (restaurant) — the three fronts from SYSTEM_INFLUENCE §3.2, each with a visible street frontage.
- **The Mizzle Courier newsroom** — a small old newspaper building in a side street; **Mizzle Unfiltered** operates from a co-working space above a coffee chain.

**Architecture:** 5–8 storey stone and glass buildings, wide avenues, bus lanes, bike lanes (teal), tree pits with dying trees ("Tree — Pilot Phase").
**Palette:** pale concrete, steel grey, teal (MOVE), warm white interior lights; **no amber except street lamps**; very little rust.
**Mood:** bright, clean, surveilled; the opposite of the docks, but the same garbage in different bins.
**Street props:** plastic planters, "Public Consultation" kiosks, empty bike docks, overflowing "Reflective Recycling Points", queue barriers outside MOVE.

**Control:** Downtown Cartel (finance), City Hall, MOVE. **HPD** has a visible presence.
**Gameplay role:** Tier 2 contacts (inspector, councillors); front businesses; media M1–M2; high-value customers (consultants, junior managers).
**Heat:** high (cameras, many patrols) — *PROPOSAL numeric.* **Unlocks:** reached after M4 "Dockmaster" and the Cartel envoy.

### 3.2 THE CINDERS (east) — District 3 (industrial; The Chains)

**Position:** east of Downtown, along the estuary's industrial shore, separated from Downtown by a canal. Connected to Old Docks by Station Avenue extension.

**Landmarks:**
- **Dry Shipyard** — dead slipways and a half-built "New Quay" (future rigged contract).
- **Chain Warehouses** — a block of locked **document warehouses and offices** (empty interiors in the dismantle arc).
- **Chain Link Talent & Logistics Ltd. offices** — a glass-fronted office with a "Virtue Seal" in the window.
- **Ice Factory** — abandoned ice factory (Harbor Ice supply flavour).

**Architecture:** sheet-metal industrial blocks, chimneys, tall fences, long straight roads.
**Palette:** industrial teal + rust + dark concrete; sodium amber light at night.
**Mood:** quiet, empty, deliberately uncomfortable. Few civilians; **no victims visible, ever**.
**Control:** The Chains (text-only faction). **No Chains NPCs appear on screen**; their presence is signs, locked doors, documents, newspaper headlines.
**Gameplay role:** The Chains arc (investigate → sabotage → hand over evidence — all in empty locations); industrial supply; hidden document stash. **PROPOSAL:** no sales hotspots (to avoid any association of the player's customers with the faction).
**Heat:** medium-high; the HPD is "monitoring".

### 3.3 ASSEMBLY HILL (north-centre) — Tier 3 and 4

**Position:** the highest ground, north of Downtown. A road spirals up from Downtown to a plaza.
**Landmarks:** **Assembly Palace** (Parliament: rotunda with a copper dome), **Ministry of Cohesion, Equity and Narrative** (a modernist block with a huge "EQUITY" sign, one letter always off), **Anti-Corruption Unit (ACU) headquarters** (grey stone), **Concord Plaza** (plaza with a statue of an unspecified "Conscious Citizen", faceless by design).
**Architecture:** monumental stone, stairways, columns, flagpoles; the higher, the more symmetrical.
**Palette:** pale stone, violet accents for Influence UI (proposal), copper and teal; amber only for lamps.
**Mood:** ceremonial, hushed, theatrical.
**Control:** Parliament, ACU, Government. **Gameplay role:** Tier 3–4 contacts, law votes, elections (campaign funding events), the Minister. **Heat:** very high visibility; the player cannot sell product here (no hotspots) — only deals through the phone.
**Street props:** velvet ropes, consultation tents ("Panel of Panels"), press scrums, security gates.

### 3.4 BEACON HEIGHTS (north-east) — Media quarter

**Position:** north-east, on a smaller hill with a working lighthouse at the tip.
**Landmarks:** **Beacon Tower** (HQ of Beacon Group; a lighthouse-shaped tower with a rotating lamp), **MizzleTV Studios**, **Estuary FM** (a studio with a giant antenna), the **The Mizzle Courier** printing plant.
**Architecture:** studio blocks, satellite dishes, billboards.
**Palette:** cool grey with big colour billboards (fine for top-down: roof billboards in teal, magenta and warm white).
**Mood:** performative, always lit; "ON AIR" signs.
**Control:** Beacon Group. **Gameplay role:** media M3–M5; buying Beacon Group (M5). **Heat:** low street Heat, high Exposure risk (cameras and press).
**Street props:** outside-broadcast vans, billboards "Green Beacon — Conscious Choices", flash-lit red carpets.

### 3.5 MISTY MEADOWS (north-west) — Rich suburbs

**Position:** north-west hills, far from the docks. Wide curved streets and walls.
**Landmarks:** **Plural Horizons Retreat** (NGO retreat with a lake), **Equity Club** (golf club with an "inclusive" mini-course), gated villas, **Estate Organic Market** (Saturday market).
**Architecture:** low modernist houses, glass, hedges, solar panels.
**Palette:** greens (note colour rule: **green is reserved for economy/product**, so Art should use desaturated olive/sage here, not the neon product green), warm white, light wood.
**Mood:** quiet, spotless, unreal.
**Control:** gated community boards, NGO networks. **Gameplay role:** rich customers (high margin, high Exposure risk through "neighbours"), laundering through galas. **Heat:** low street Heat.

---

## 4. Transitions and navigation
- **Old Docks → Downtown:** Station Avenue (4 tiles), HPD checkpoint on the way.
- **Downtown → The Cinders:** Canal Bridge (canal bridge).
- **Downtown → Assembly Hill:** the Concord Ramp (spiral road).
- **Downtown → Beacon Heights:** Beacon Avenue.
- **Downtown → Misty Meadows:** Misty Way (gated at the top).
- Fast travel and phone map are PROPOSALS; not defined in the GDD.

## 5. Art checklist for Old Docks (priority)
0b. **New v0.3 MVP-ambient POIs** (§6.10): Fire Hall, clinic, Shop Row, Dock & Go, Party Row, Megaphone Barn, Listening Booths.
0. **Tone B overlay (STORY_BIBLE §2.6):** Lumi the Lighthouse banner, Officer Wagsworth inflatable, the Smiling Crane, 2 parade floats and about 20 signage decals as an overlay layer above the noir base. Victor remains normal-proportioned.
1. Tiles listed in the Sprint 1 atlas; add **MOVE teal decals** (banner, seal sticker, phase sign) as an object layer.
2. Props: suggestion box (Participatory Panel), unfinished bike lane decals, "Reflective Recycling Point" sign, committee mural, HPD banner.
2b. **Smart Inclusive Recycling Booth** (RE-41, MVP): one 2×2-tile prop at the Roundabout, a painted tin shack in MOVE teal with a cracked QR-code screen, a lid welded shut and a brass plaque reading "300,000 WKC — Green Transition Infrastructure". Blocks line of sight like any cover prop. Ribbon-cutting variant: red ribbon, two mascots and a three-piece brass band.
3. Landmark silhouettes readable at 2× zoom (cranes, tavern sign, HPD station, dry fountain).
4. Night lighting pass for Tavern, Square and Station Avenue.
5. Do not use green, amber, red or blue for decoration outside their semantic roles.

---

## 6. Civic and commercial buildings catalogue (v0.3)

> Art/level-design-ready. Positions for Old Docks are **suggested tiles on the 64×48 Sprint 1 map**; positions for other districts are relative blockout sizes (placeholder tiles). MVP = only Old Docks, and only the rows marked **MVP**. Everything else is **post-MVP**. Tone B (absurdist cartoon): each building gets a mascot or signage gag. **Default mascot intensity: medium** (a mascot per institution; Homolander's final choice pending).
>
> **Free space in Old Docks used by these POIs** (no overlap with existing POIs): clinic (15–21,12–18), Fire Hall (36–42,12–18), Party Row (15–21,3–10), Shop Row (15–29,20–23), Megaphone Barn (45–53,11–17), Dock & Go (58–63,12–17), gun shop (35–41,28–32), relay mast (58–61,34–36), Headline Hut (30–32,9–10).

### 6.1 Police stations
| Building | District | Scope | Position / footprint | Landmark look | Mascot / signage gags | Controlled by | Gameplay role |
| --- | --- | :---: | --- | --- | --- | --- | --- |
| **HPD Station (Old Docks)** | Old Docks | **MVP** (already in GDD) | East-centre, tiles (44–52, 20–27), ~9×8 | Brutalist concrete block, barriers, cameras, blue roof light, two garage bays | Inflatable **Officer Wagsworth** on the roof; banner "Community Policing: We Listen More, We Arrest Better"; a "Complaints Box" bolted shut | Harbor Police (HPD) | Restricted zone (instant Level 2); respawn point after BUSTED; patrol spawns; Commissioner Percy Pressley's voice on the radio |
| **Listening Booth** | Old Docks, Downtown | **MVP** (2 booths) | Kerb-side, 2×2 tiles each, on Station Avenue and the Square | Glass phone-booth with a cartoon ear on the roof | Sign "Tell Us Everything. We Will Do Nothing, Respectfully." | HPD | Cosmetic; officers stand here (line-of-sight blockers); RE-07 tip line source |
| **Community Policing Tower (HPD HQ)** | Downtown | post-MVP | Centre, near City Hall, ~10×10 | Glass-and-concrete tower with a giant ear-shaped balcony | Digital banner: "Crime Index: Excellent (We Stopped Counting)" | HPD / Commissioner Pressley | Tier 1–2 officer contacts; Heat at 3 stars cluster; press conferences |

### 6.2 Fire stations
| Building | District | Scope | Position / footprint | Landmark look | Mascot / signage gags | Controlled by | Gameplay role |
| --- | --- | :---: | --- | --- | --- | --- | --- |
| **Old Docks Fire Hall** | Old Docks | **MVP** (ambient + Captain Chip Burnside's chain) | North-centre-east, tiles (36–42, 12–18), ~7×7 | Red-brick hall with two garage doors and a hose-drying tower; one fire truck outside | The truck has no water pressure and a banner "Fire Safety Certified (Pressure Pending)"; a mascot **Sparky the Safety Salamander** on the door | Municipal Fire Service (Captain Burnside) | Mission giver (CB chain); fire-drill event RE-30; the truck is a moving obstacle (Sprint 2 stretch); the yard is a cool-down spot (Wanted cool-down ×1.5 out of line of sight) |
| **Central Fire Station** | Downtown | post-MVP | West of City Hall, ~9×8 | Neo-classical hall with a brass pole and a fireboat on the promenade | Fireboat "Splash" with a banner "Now Accepting Water Applications" | Municipal Fire Service | Ambient; fire events; a rigged equipment contract (Tier 4 flavour) |

### 6.3 Hospitals and clinics
| Building | District | Scope | Position / footprint | Landmark look | Mascot / signage gags | Controlled by | Gameplay role |
| --- | --- | :---: | --- | --- | --- | --- | --- |
| **Harbour Health Centre (clinic)** | Old Docks | **MVP** (ambient + Dr. Penny Plaster's chain) | North-west-centre, tiles (15–21, 12–18), ~7×7 | Low white block with a long queue outside; one open window; a plastic-plant waiting room | Sign "Waiting Time: Ask Again Later"; mascot **Bandy the Band-Aid** | Municipal Health Service | Mission giver (PP chain); shows the **Neighbourhood Condition** consequence (queue length, closed shutters); flavour for drug consequences |
| **St. Gullible's General Hospital** | Downtown | post-MVP | Centre-east, ~14×12, with an ambulance bay | Tall pale-blue tower with a roof helipad painted as a smile | Banner "We Care (Waiting List: 6 Hours)"; vending machine that dispenses forms | Municipal Health Service / Plural Horizons Foundation (donor wing) | Hospital Waiting List counter (P-20); rigged hospital contract (A4-3); Siren Express (A3-9) |

### 6.4 Shops (several kinds)
| Building | District | Scope | Position / footprint | Landmark look | Mascot / signage gags | Controlled by | Gameplay role |
| --- | --- | :---: | --- | --- | --- | --- | --- |
| **Corner Mart** | Old Docks (Shop Row) | **MVP** | Central Street, tiles (15–18, 20–23), ~4×4 | Narrow shop with a fruit crate outside and a flickering sign | Sign "Open 24 Hours (Subject to Form 3-C)" | Independent (a family-run shop; the owner is not a satire target) | Customer hub; sells snacks and "cover" items (flavour); Sally the Seal sticker in the window |
| **Pawn & Pals** | Old Docks (Shop Row) | **MVP** | Central Street, tiles (19–22, 20–23), ~4×4 | Dark shop with a caged window of clocks and trumpets | Sign "We Buy Anything Except Your Paperwork" | Independent | Sells stolen-ish gear (flavour); where the player can sell loot (crates) — PROPOSAL; fence for loose crates |
| **Chandlery & Hardware** | Old Docks (Shop Row) | **MVP** | Central Street, tiles (23–26, 20–23), ~4×4 | Rope, anchors and a giant hammer on the roof | A "Safety Gear Inspected by Clipboard Carl" poster | Dock Syndicate (via Foreman Rudy Rigg) | Raw materials alternative (small); upgrade parts for the Garage (flavour) |
| **Pill Pavilion (pharmacy)** | Old Docks (Shop Row) | **MVP** | Central Street, tiles (27–29, 20–23), ~3×4 | Green-cross sign (neutral white/teal, not product green), a ramp | Sign "Queue Here to Take a Number to Join the Queue" | Independent / Municipal Health Service | Supplies for the clinic (Dr. Penny Plaster's chain); customer hub |
| **Headline Hut (newsagent)** | Old Docks (Square edge) | **MVP** | Square, tiles (30–32, 9–10), ~3×2 kiosk | Kiosk with newspapers pinned like laundry | Today's headline in a giant speech bubble | Independent | Shows the daily headline (P-01); place for newspaper-themed events |
| **Crusty Compliance (bakery)** | Downtown | post-MVP | Side street, ~4×4 | Bakery with a queue that moves backwards | Sign "Bread Safe-Certified (Crust Under Review)" | Independent | Customer hub; front-business candidate |
| **Second-Hand Virtue (thrift shop)** | Downtown | post-MVP | Side street, ~5×4 | Racks of slogan T-shirts and mascots' heads | Sign "Sustainable, Ethical, and Slightly Damp" | Plural Horizons Foundation franchise | Customer hub; donations for Exposure (existing donation rule) |
| **Gadget Gazebo (electronics)** | Downtown | post-MVP | Arcade, ~5×4 | Glass shop with a wall of screens | Sign "All Devices Come With a Privacy Policy Longer Than the Manual" | Independent | Phone/app upgrades (flavour); front-business candidate |
| **Stamp & Staple (stationery)** | Downtown (also a small branch in Old Docks post-MVP) | post-MVP | Next to the Neighbourhood Service Counter, ~4×4 | Window of rubber stamps and ink pads | Sign "Official Stamps Sold Here, Unofficially" | Independent | Paperwork vs Fraud hub (P-17): buys forms/stamps; sells blank forms |

### 6.5 Gas stations
| Building | District | Scope | Position / footprint | Landmark look | Mascot / signage gags | Controlled by | Gameplay role |
| --- | --- | :---: | --- | --- | --- | --- | --- |
| **Dock & Go** | Old Docks | **MVP** (Sprint 2: repair, patrol coffee, night customers; no fuel) | East edge by Station Avenue, tiles (58–63, 12–17), ~6×6 | Low canopy, four pumps, a shop window and a stack of oil drums | Pumps are decorative: taped-over nozzles with a sign "Fuel Temporarily Paused Pending Consultation". Service board: "Repair 80 WKC (Plus Inclusion Levy, Waived)" and "Coffee 20 WKC"; mascot **Penny the Pump** | Independent (owner: Pete Pumper) | Repair desk (80 WKC, restores the car); **Coffee with the patrol** (20 WKC, police cars on the minimap for 1 in-game hour); night customer hub (SYSTEM_ECONOMY_MARKET; P-30 accepted without fuel) |
| **Eco-Fuel Plus** | Downtown | post-MVP | North-west, ~7×7 | Hexagonal canopy with fake solar panels | Sign "Carbon Offset Included, Carbon Not Included" | Plural Horizons Foundation (partner) | Front-business candidate; high-margin customers |
| **Rust & Refuel** | The Cinders | post-MVP | Along the industrial road, ~6×6 | Rusty canopy with a faded sign, 24h | Sign "We Fill You Up (Don't Ask What)" | Independent | Night hub (not a sales hotspot for The Chains' areas); fuel stop |

### 6.6 Gun shop (grounded licensing satire)
| Building | District | Scope | Position / footprint | Landmark look | Mascot / signage gags | Controlled by | Gameplay role |
| --- | --- | :---: | --- | --- | --- | --- | --- |
| **Lawful Arms & Paperwork Ltd. (licensed gun shop)** | Old Docks (post-MVP expansion); a second branch in Downtown | post-MVP (GDD: firearms are post-MVP) | South of the Roundabout, tiles (35–41, 28–32), ~7×5 | Plain grey shop with barred windows, a wall of forms behind the counter, a registered safe | Banner "Safety First: 14-Day Cooling-Off Period (Pending Form 12-G)"; mascot **Safety Sam the Sensible Owl** teaching the mandatory briefing | Independent, licensed by the Anti-Corruption Unit's Licensing Desk | A grounded bureaucracy satire: licence, background check, waiting period, briefing, inspections. Gives firearms access only through the paperwork chain (GG chain in QUESTS). No glorification beyond GTA norms; no graphic content |

**Guardrails:** the shop is a *paperwork* joke (licence, waiting period, mandatory briefing, inspections). Tone stays grounded: no glamorised violence beyond GTA norms, no jokes about victims, no mascot celebrating violence (Safety Sam only teaches safe handling). GDD §7 says firearms are post-MVP, so the shop is **not** in the MVP build.

### 6.7 Party headquarters (one per party; see STORY_BIBLE §6.6)
| Building | District | Scope | Position / footprint | Landmark look | Mascot / signage gags | Controlled by | Gameplay role |
| --- | --- | :---: | --- | --- | --- | --- | --- |
| **Party Row (five party offices)** | Old Docks | **MVP** (ambient posters only) | Between the Workers' Quarter and the Square, tiles (15–21, 3–10) | Five small storefronts, doors half closed, window posters | Each office has its party mascot sticker and slogan; one is always "Closed for Consultation" | All five parties (shared) | Ambient; election posters swap by cycle; canvassers (RE-32) |
| **Megaphone Barn (People First Front HQ)** | Old Docks | **MVP** (ambient; party story post-MVP) | North-east, tiles (45–53, 11–17), ~9×7, a disused cannery | Rusty cannery with a huge speaker array on the roof | Slogan "They Lied To You. We Will Lie Better."; mascot **Megaphone Mike** | People First Front | HQ of the populist party in the poorest district (ironic); rally events in the Square |
| **Hope Tower (Fair Future Movement HQ)** | Downtown | post-MVP | Next to MOVE Tower, ~8×8 | Glass tower with a sunrise decal on the roof | Slogan "Everybody In, Terms and Conditions Apply"; mascot **Hopey the Sunrise** | Fair Future Movement | Sells Impact Grants, quota exemptions, Virtue Seals; party-flip hub |
| **Freedom Mall (Market Freedom League HQ)** | Downtown | post-MVP | Financial Center edge, ~12×8 | Glass shopping arcade where the party shop sells memberships | Slogan "Less Rules, More Fees"; mascot **The Invisible Hand** (a giant white glove) | Market Freedom League | Sells front licences and tax breaks; party-flip hub |
| **Heritage House (Heritage & Harbour Union HQ)** | Assembly Hill (foot) | post-MVP | Beside the Assembly Palace, ~8×8 | Old-stone mansion with a ship's wheel on the door | Slogan "Like It Used To Be (Terms Unspecified)"; mascot **Old Salty the Sea Parrot** | Heritage & Harbour Union | Sells police budget and harbour concessions; party-flip hub |
| **Data Pavilion (Efficient Solutions Party HQ)** | Assembly Hill | post-MVP | Across the Concord Plaza, ~8×8 | Glass dome full of dashboards and charts | Slogan "Data-Driven. Results Pending."; mascot **Dashboard Dave** (a smiling bar chart) | Efficient Solutions Party | Sells contract tenders and pilot programmes; party-flip hub |

### 6.8 TV stations
| Building | District | Scope | Position / footprint | Landmark look | Mascot / signage gags | Controlled by | Gameplay role |
| --- | --- | :---: | --- | --- | --- | --- | --- |
| **MizzleTV Studios** | Beacon Heights | post-MVP | Beacon Heights centre, ~12×10 | Studio block under a beacon-shaped antenna, a red-carpet courtyard | Giant inflatable microphone; "ON AIR" sign that is always on; mascot **Marty Microphone** | Beacon Group (Lionel Beaconsfield) | Mainstream channel (SYSTEM_INFLUENCE M4 "MizzleTV"); buyable; sets primetime narrative |
| **AlarmNews 24 ("The Glass Box")** | Downtown | post-MVP | Financial Center edge, ~9×8 | A glass studio on a street corner so passers-by see the anchors | Ticker: "BREAKING: Something Is Happening, Probably Terrible"; mascot **Siren Sally the Alarm Bell** | Clickbait Media (owner group tied to Dudley Clickbait's backers) | 24-hour outrage channel; its coverage raises polling volatility; buyable (PROPOSAL: alternative M4 target) |
| **Public Channel One (PC1)** | Assembly Hill | post-MVP | Beside the Ministry, ~10×8 | Neo-classical studio with a copper dome and a small audience seating | Banner "Your Money, Your Channel, Our Programme"; mascot **Penny Publicus the Coin** | The Government (Ministry of Cohesion, Equity and Narrative) | State broadcaster; cannot be bought — only influenced via the minister (Tier 4) or budget laws (PROPOSAL) |
| **Relay Mast and OB vans** | Old Docks | **MVP** (decor) | On the quay roof, tiles (58–61, 34–36), plus vans around events | Antenna mast with three station banners; outside-broadcast vans at ribbon-cuttings | Banner "Your Channel Is Our Channel Is Their Channel" | Public | Ambient; vans appear in RE-04 and RE-29; foreshadows the TV stations |

### 6.9 Parliament
| Building | District | Scope | Position / footprint | Landmark look | Mascot / signage gags | Controlled by | Gameplay role |
| --- | --- | :---: | --- | --- | --- | --- | --- |
| **Assembly Palace (Parliament)** | Assembly Hill | post-MVP | Top of Assembly Hill, ~20×16, behind Concord Plaza | Copper dome, a columned entrance, a long staircase and a lobby corridor; inside a **hemicycle** with 100 seats (placeholder) | Mascot **Quorum Quail** (a quail present only when a quorum is needed); a **Voting Board** with five huge colour buttons that never agree; the "Corridor of Handshakes" and **Coalition Café** where deals are struck; banner "Order Paper: 80 Pages, 3 Items" | Parliament (the Assembly): FFM, HHU, MFL, PFF and ESP; Speaker **Madam Speaker Hortense Gavel** (satirical, not an identity) | Tier 3–4: law votes, elections, committees, lobbying; see DEMOCRACY_NARRATIVE.md. Not a sales hotspot; all dealing by phone, meetings and events |

### 6.10 New MVP POIs summary (Old Docks, ambient unless stated)
| POI | Role in the MVP |
| --- | --- |
| Old Docks Fire Hall | Mission giver (Captain Chip Burnside), RE-30, moving obstacle (fire truck) |
| Harbour Health Centre | Mission giver (Dr. Penny Plaster); shows drug consequences |
| Shop Row (4 shops) + Headline Hut | Customer hubs, flavour, daily headline |
| Dock & Go gas station | Mission giver (Pete Pumper); repair desk; patrol coffee; night customers; no fuel |
| Party Row + Megaphone Barn | Ambient election posters; rally events (RE-32) |
| Relay mast and OB vans | Decor; event vans |
| Listening Booths | HPD line-of-sight cosmetics; tip-line source |

*MVP effort estimate (Art):* about 8 new buildings/props (Fire Hall, clinic, 4 shops, Headline Hut, Dock & Go, Party Row, Megaphone Barn). Everything else is post-MVP.

