# City Guide — Port Mizzle (the Theme Park of Virtue)

> **Status:** v0.2 draft — pending Homolander review  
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
| **Official Truth Regulator (OTR)** | Downtown | post-MVP | Glass office that rates newspaper articles with smiley faces |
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
0. **Tone B overlay (STORY_BIBLE §2.6):** Lumi the Lighthouse banner, Officer Wagsworth inflatable, the Smiling Crane, 2 parade floats and about 20 signage decals as an overlay layer above the noir base. Victor remains normal-proportioned.
1. Tiles listed in the Sprint 1 atlas; add **MOVE teal decals** (banner, seal sticker, phase sign) as an object layer.
2. Props: suggestion box (Participatory Panel), unfinished bike lane decals, "Reflective Recycling Point" sign, committee mural, HPD banner.
3. Landmark silhouettes readable at 2× zoom (cranes, tavern sign, HPD station, dry fountain).
4. Night lighting pass for Tavern, Square and Station Avenue.
5. Do not use green, amber, red or blue for decoration outside their semantic roles.
