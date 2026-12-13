# City Guide — Porto-Bruma

> **Status:** v0 draft — pending Homolander review  
> **Owner:** Narrador (narrative) · **Date:** 2026-12-13  
> **Read with:** [GDD_MVP.md](../design/GDD_MVP.md) · [SYSTEM_INFLUENCE.md](../design/SYSTEM_INFLUENCE.md)
> **Language rule:** English text; proper names of places, factions and characters stay in Portuguese.
> **Scope rule:** MVP = Docas Velhas only. Everything else is marked **post-MVP**. All numbers are placeholders for the Game Designer to tune.

---

## 0. Purpose

A concrete description of the city for **2D Art** and **level design**. Docas Velhas (MVP) is specified down to tile-level suggestions. Other districts are **post-MVP** and specified at a "blockout and mood" level so Art can plan a coherent visual language.

**Fixed facts from the GDD (do not change):** tile 32×32 px; Sprint 1 map 64×48 tiles (expandable to 128×96); road widths Avenue 4 tiles, Street 3, Alley 2, Sidewalk 1; pure top-down with 2.5D roofs and a thin south facade; palette from ART_DIRECTION.md.

**Colour rule reminder (ART_DIRECTION §4):** green = economy/product, amber = light/heat, red = danger, blue = police. District palettes below therefore use **teal, rust, concrete, violet and warm white** for identity. *Violet (#6A4C93 family) for politics/Influence UI is a PROPOSAL for Art, not an existing swatch.*

---

## 1. Porto-Bruma at a glance

```text
                              N
        Quinta das Neblinas        Alto do Farol
        (rich suburbs, NW)         (media quarter, NE)
              \                      /
               \   Colina da Assembleia
                \  (Parliament + Government, N-centre, raised)
                 \        |
                  +-------+--------- Cinzeira
   Docas Velhas --|  BAIXA (centre) |   (industrial, E)
   (SW, harbour)  |  City Hall,     |   Os Correntes
   MVP            |  finance        |
                  +-----------------+
   ~~~~~~~~~~~~~~~~~~~ ESTUARY (south edge, open to the sea) ~~~~~~~~~~~~~~
```

- **Water:** the estuary runs along the whole south edge. Docas Velhas is the only district with working quays; Baixa has a promenade ("Marginal da Baixa"); Cinzeira has dead slipways.
- **Rain and fog:** "Bruma" means mist. Fog bands drift across all districts; the further north-west, the cleaner and brighter the air.
- **Transit spine:** **Avenida da Estação** (Station Avenue in the GDD) is the south-north spine from Docas Velhas to Baixa. Post-MVP, the player leaves Docas Velhas by this avenue (and a bridge, see §3.1 note).
- **Vertical gradient:** the richer and more political, the higher the ground. Docas Velhas is at sea level; Colina da Assembleia is literally on a hill.
- **Official branding:** every district has the same teal-and-white municipal signage from **AMEI** and the **Plano Maré Justa**; the "Cidade Consciente" logo (a lighthouse inside a speech bubble) appears everywhere, in decreasing states of repair as you go south.

| District | Position | Scope | Controlled by | Heat profile | Gameplay role |
| --- | --- | :---: | --- | :---: | --- |
| **Docas Velhas** | SW, harbour | **MVP** | Dock Syndicate (south), Os Ferrugem (north), PMP (east) | Medium | Start, production, delivery loop, debt |
| **Baixa** | Centre | post-MVP | Downtown Cartel, Câmara, AMEI | High | City Hall tier, laundering fronts, M1–M2 |
| **Cinzeira** | East | post-MVP | Os Correntes (text-only faction) | Medium-high | Os Correntes arc; document warehouses; industrial supply |
| **Colina da Assembleia** | North-centre | post-MVP | Parliament, ACU, Government | Very high (visible law) | Tier 3–4 politics; laws; ministers |
| **Alto do Farol** | North-east | post-MVP | Grupo Farol | Low street Heat, high Exposure | Media M3–M5 |
| **Quinta das Neblinas** | North-west | post-MVP | Gated community boards, NGO retreats | Low | Rich customers; high margin; Exposure risk from "neighbours" |

*Heat profiles are qualitative. Any numeric change (e.g. Heat per sale multipliers per district) is a **PROPOSAL — needs Game Designer approval**.*

---

## 2. District 1 — DOCAS VELHAS (MVP)

> "The poorest and most chaotic part of the city" — GDD §5.1. A harbour whose cranes still turn, only because nobody has found the correct form to stop them.

### 2.1 Position in the city
South-west corner of Porto-Bruma. Water on the whole south edge (southern edge of the map). Station Avenue leaves the map on the east (post-MVP exit to Baixa). The north edge is bounded by blocks of social housing and a flyover (non-playable) that cuts it off from Quinta das Neblinas.

### 2.2 Layout (from GDD §6.2) with suggested tile positions
> Positions are **suggestions** for the level designer on the 64×48 Sprint 1 map (x = column 0–63, y = row 0–47, origin top-left). Art/LD may shift them as long as the relative layout and road widths of the GDD stay.

```text
 y=0   NORTH — Workers' Quarter  (customers, Os Ferrugem)
 y~4   [Housing]==North St==[Square]==Alley==[Garage]==[Crooked Anchor]
 y~12     ||(Alley 2t)        ||(Ave 4t)       ||(St 3t)      ||(Ave 4t)
 y~22  [Warehouse 4B]==Central St==[Roundabout]===[PMP STATION]===+
         (HIDEOUT)            ||                  (high risk)      ||
 y~34  [Containers]==Quay Ave==[Dock Supplier]==[Cranes / South Quay]
 y~44  ~~~~~~~~~~~~~~~~~~~ WATER / ESTUARY ~~~~~~~~~~~~~~~~~~~~~~~~
        x=0..14        x=15..30           x=31..46        x=47..63
```

| POI | Zone | Suggested tiles (x, y) | Size | Notes |
| --- | --- | --- | --- | --- |
| **Armazém 4B** (Warehouse 4B, hideout) | West-centre | (4–13, 20–27) | ~10×8 | Production + Packaging stations, stock safe, parking; 2 exits: Central St (south-east door) and North Alley (north door, 2-tile alley) |
| **Fornecedor do Cais** (Dock Supplier) | South-centre | (22–28, 33–38) | ~7×6 | Raw materials; close to 4B to cut early dead time |
| **Contentores** (Containers) | South-west | (2–14, 33–40) | stacked blocks | Stacks form a maze; loose crates to loot at police risk |
| **Cais Sul / Guindastes** (South Quay / Cranes) | South-east | (40–60, 33–42) | long quay | Dock Syndicate base; Mestre Rui's crane |
| **Rotunda** (Roundabout) | Centre | (30–34, 21–25) | r ≈ 3 | Central traffic knot; where all routes cross |
| **Esquadra da PMP** (PMP Station) | East-centre | (44–52, 20–27) | ~9×8 | Restricted zone: instant Level 2 (GDD §4.1) |
| **Praça** (Square) | North-centre | (22–30, 3–10) | ~9×8 | Customer hub; benches; fountain without water; the Painel Participativo (suggestion box) |
| **Bairro Operário** (Workers' Quarter / Housing) | North-west | (3–14, 3–10) | 3–4 blocks | 6–8 drop-off points across the north; Os Ferrugem tags |
| **Garagem** (Garage) | North-centre-east | (36–44, 3–9) | ~8×6 | Cold Body Shop access point later; car parts, oil, rusty ramp |
| **Taberna Âncora Torta** (Crooked Anchor tavern) | North-east | (50–58, 3–9) | ~8×6 | Tio Brito's tavern. *In-world Portuguese name proposed; the GDD uses "Crooked Anchor".* |

**Roads (GDD widths):**
- **Avenida da Estação (Station Avenue, 4 tiles):** runs north-south along the east side, past the PMP station; fastest, most patrolled.
- **Quay Ave / Avenida do Cais (4 tiles):** south, parallel to the water.
- **Central St / Rua Central (3 tiles):** east-west spine from 4B to the Roundabout.
- **North St / Rua do Norte (3 tiles):** east-west through the Workers' Quarter.
- **Alleys (2 tiles):** between 4B and the Quarter, around the Square and through the Containers; they block patrol cars.

### 2.3 Zones, mood and architecture

| Zone | Architecture | Palette (from ART_DIRECTION) | Mood | Street props |
| --- | --- | --- | --- | --- |
| **Cais Sul / Cranes** | Rusted portal cranes, corrugated warehouses, concrete bollards, wooden piers | Docks/wood (#563A26, #7A5436), Rust (#6C3628, #944C36), water (#122638, #1A384E) | Heavy, cold, wet | Crates, bollards, tied boats, a **dead crane with an AMEI banner "Obras de Valorização — Fase 4/11"** |
| **Contentores** | Stacks of rust and industrial-teal containers, some painted over with *municipal murals* | Rust + industrial teal (#1C4A58, #2A6C7C) | Claustrophobic, maze-like | Containers with "Reservado para Reflexão Comunitária" stickers; sealed forms in plastic sleeves |
| **Bairro Operário (Quarter)** | 3–4 storey brick tenements, metal roofs, laundry, window air-conditioners | Brick (#5C2E2A, #804038), roofs (#30323A, #444852), amber windows | Dense, lived-in, noisy | Laundry lines, mattresses, satellite dishes, wall posters of the Plano ("Cidade Consciente 2030") |
| **Praça** | Cracked square with a dry fountain, kiosk and soup kitchen | Cracked concrete (#585D66, #9298A2), warm lamps | Social, exposed (witnesses!) | **Painel Participativo** (padlocked suggestion box: "Resultados em 2031"), benches, the Cozinha Solidária cart, an unfinished **"Ciclovia Inclusiva"** painted in teal and ending at a wall |
| **Esquadra da PMP / Station Avenue** | Brutalist concrete station, barriers, cameras | Concrete + police blue accents (#2E7CF6, #1C2C4E) | Controlled, bright | Barriers, patrol cars, a banner "Polícia de Proximidade: Escutamos Mais, Prendemos Melhor" |
| **Garagem** | Open-front garage, oil stains, lifts | Rust + asphalt | Gritty, mechanical | Tyres, compressor, hand-painted sign |
| **Taberna Âncora Torta** | Corner tavern, two storeys, anchor sign hanging crooked | Wood + amber | Warm refuge | Anchor sign askew, rain-soaked awning, empty shot glasses, a framed "Selo de Virtude" nobody has ever seen hung straight |
| **Armazém 4B** | Sheet-metal warehouse, rolling garage door, makeshift workbench | Metal roof (#444852), green accents for product (#42E880) only on interactives | Private, nervous | Lab tools (row 3 tileset), a leaking skylight, a faded "FECHADO — AUDITORIA DE CONFORMIDADE" notice |

### 2.4 Satire in the environment (Art can carry the jokes)
- **AMEI teal** (#2A6C7C family) is the colour of institutions: banners, stickers, "Selo de Virtude" decals on shutters. A shuttered shop with a fresh seal reads as "Fechado mas Certificado".
- **Phase banners:** public works are marked "Fase X/11" with years that don't arrive ("Conclusão: 2031").
- **Murals:** committee-painted murals with slogans such as "Co-Criamos o Futuro" painted over graffiti, then re-tagged by Os Ferrugem.
- **Signs:** "Ecoponto Reflexivo" (a bin with a sign and no bin), "Painel Participativo", "Linha Verde da Consciência" (tip line phone number on a PMP poster).
- **Never** use signage that jokes about identity groups. The satire is paper, process and slogans.

### 2.5 Control, Heat and gameplay role

| Zone | Controlled by | Heat (qualitative) | Sales hotspot? | Unlocks / role |
| --- | --- | :---: | :---: | --- |
| South Quay / Cranes | Dock Syndicate | Low–Medium (cameras by the "militarized" gate) | No | Raw materials; Syndicate reputation; Mestre Rui |
| Containers | Neutral | Low | No | Looting crates (police risk); escape maze |
| Workers' Quarter | Os Ferrugem (north) | Medium; rival interference without reputation | **Yes** — 6–8 fixed drop-offs | M2 deliveries; Rato's corner tax |
| Square | Neutral | Medium (many civilians) | **Yes** | Customer hub; Dona Ilda; Painel Participativo |
| Station Avenue / PMP | PMP | **High** | Risky | Fastest route, instant Level 2 in the station (GDD §4.1) |
| Garage | Neutral | Low | No | Cold Body Shop (GDD §3.3) |
| Tavern | Tio Brito | None (safe interior) | No | Mission hub; debt payment |
| Warehouse 4B | Player | None (out-of-sight entry) | No | Production, packaging, upgrades |

**Night variant:** neon on the Square and Tavern, amber lamps along Station Avenue, deeper water blues, rival (Ferrugem) bikes in the north. Night adds +20% to deliveries (GDD §2).

**Missing in the GDD layout (flag for Level Design):** "Militarized Quay" and "bridges" are mentioned in §4 but not located in §6 (see QUESTS.md §7, C4). *Suggestion:* a fenced "Cais Militarizado" at the far east of the South Quay and one road bridge over a canal on Station Avenue at the north-east.

**PROPOSALS for Docas Velhas (new points; Art/LD only if approved):**
1. **Balcão Municipal de Proximidade** — a small AMEI satellite counter kiosk next to the Square (teal facade). Needed for the "Doze Carimbos" stamp quest (post-MVP-lite). *PROPOSAL — needs Game Designer approval.*
2. **Mural wall** by Os Ferrugem near the Quarter that changes after story beats. *Art-only.*

---

## 3. Post-MVP districts

> Everything below is **post-MVP**. Layouts are blockouts only.

### 3.1 BAIXA (centre) — District 2

**Position:** north of Docas Velhas along Avenida da Estação; centre of the map. A grid of wide avenues (4-tile) with promenades facing the estuary ("Marginal da Baixa").

**Landmarks:**
- **Câmara Municipal** — a neo-classical building with a glass annex ("Anexo da Escuta") in AMEI teal.
- **Torre AMEI** — a 14-storey glass tower with a giant lighthouse-in-speech-bubble logo on the roof (top-down: logo visible as a roof decal).
- **Bolsa da Baixa / Financial Center** — Downtown Cartel's turf; "Sequeira & Associados" brass plate.
- **Espuma Fina** (laundromat), **Chapa & Pintura** (body shop), **Maré Alta** (restaurant) — the three fronts from SYSTEM_INFLUENCE §3.2, each with a visible street frontage.
- **Redacção do Correio da Bruma** — a small old newspaper building in a side street; **Bruma Sem Filtro** operates from a co-working space above a coffee chain.

**Architecture:** 5–8 storey stone and glass buildings, wide avenues, bus lanes, bike lanes (teal), tree pits with dying trees ("Árvore em Fase Piloto").
**Palette:** pale concrete, steel grey, teal (AMEI), warm white interior lights; **no amber except street lamps**; very little rust.
**Mood:** bright, clean, surveilled; the opposite of the docks, but the same garbage in different bins.
**Street props:** plastic planters, "Consulta Pública" kiosks, empty bike docks, overflowing "Ecoponto Reflexivo", queue barriers outside AMEI.

**Control:** Downtown Cartel (finance), Câmara, AMEI. **PMP** has a visible presence.
**Gameplay role:** Tier 2 contacts (inspector, councillors); front businesses; media M1–M2; high-value customers (consultants, junior managers).
**Heat:** high (cameras, many patrols) — *PROPOSAL numeric.* **Unlocks:** reached after M4 "Dockmaster" and the Cartel envoy.

### 3.2 CINZEIRA (east) — District 3 (industrial; Os Correntes)

**Position:** east of Baixa, along the estuary's industrial shore, separated from Baixa by a canal. Connected to Docas Velhas by Avenida da Estação extension.

**Landmarks:**
- **Estaleiro Seco** — dead slipways and a half-built "Cais Novo" (future rigged contract).
- **Armazéns Correntes** — a block of locked **document warehouses and offices** (empty interiors in the dismantle arc).
- **Escritórios "Correntes Talento & Logística, Lda."** — a glass-fronted office with a "Selo de Virtude" in the window.
- **Fábrica de Gelo** — abandoned ice factory (Harbor Ice supply flavour).

**Architecture:** sheet-metal industrial blocks, chimneys, tall fences, long straight roads.
**Palette:** industrial teal + rust + dark concrete; sodium amber light at night.
**Mood:** quiet, empty, deliberately uncomfortable. Few civilians; **no victims visible, ever**.
**Control:** Os Correntes (text-only faction). **No Correntes NPCs appear on screen**; their presence is signs, locked doors, documents, newspaper headlines.
**Gameplay role:** Os Correntes arc (investigate → sabotage → hand over evidence — all in empty locations); industrial supply; hidden document stash. **PROPOSAL:** no sales hotspots (to avoid any association of the player's customers with the faction).
**Heat:** medium-high; the PMP is "monitoring".

### 3.3 COLINA DA ASSEMBLEIA (north-centre) — Tier 3 and 4

**Position:** the highest ground, north of Baixa. A road spirals up from Baixa to a plaza.
**Landmarks:** **Palácio da Assembleia** (Parliament: rotunda with a copper dome), **Ministério da Coesão, Equidade e Narrativa** (a modernist block with a huge "Equidade" sign, one letter always off), **Sede da Unidade Anticorrupção (ACU)** (grey stone), **Praça da Concórdia** (plaza with a statue of an unspecified "Cidadão Consciente", faceless by design).
**Architecture:** monumental stone, stairways, columns, flagpoles; the higher, the more symmetrical.
**Palette:** pale stone, violet accents for Influence UI (proposal), copper and teal; amber only for lamps.
**Mood:** ceremonial, hushed, theatrical.
**Control:** Parliament, ACU, Government. **Gameplay role:** Tier 3–4 contacts, law votes, elections (campaign funding events), the Minister. **Heat:** very high visibility; the player cannot sell product here (no hotspots) — only deals through the phone.
**Street props:** velvet ropes, protesters' "Painel de Consulta" tents, press scrums, security gates.

### 3.4 ALTO DO FAROL (north-east) — Media quarter

**Position:** north-east, on a smaller hill with a working lighthouse at the tip.
**Landmarks:** **Torre Farol** (HQ of Grupo Farol; a lighthouse-shaped tower with a rotating lamp), **Estúdios BrumaTV**, **Rádio Estuário FM** (a studio with a giant antenna), the **Correio da Bruma** printing plant.
**Architecture:** studio blocks, satellite dishes, billboards.
**Palette:** cool grey with big colour billboards (fine for top-down: roof billboards in teal, magenta and warm white).
**Mood:** performative, always lit; "ON AIR" signs.
**Control:** Grupo Farol. **Gameplay role:** media M3–M5; buying Grupo Farol (M5). **Heat:** low street Heat, high Exposure risk (cameras and press).
**Street props:** outside-broadcast vans, billboards "Farol Verde — Escolhas Conscientes", flash-lit red carpets.

### 3.5 QUINTA DAS NEBLINAS (north-west) — Rich suburbs

**Position:** north-west hills, far from the docks. Wide curved streets and walls.
**Landmarks:** **Retiro Horizonte Plural** (NGO retreat with a lake), **Clube Equidade** (golf club with an "inclusive" mini-course), gated villas, **Mercado Orgânico da Quinta** (Saturday market).
**Architecture:** low modernist houses, glass, hedges, solar panels.
**Palette:** greens (note colour rule: **green is reserved for economy/product**, so Art should use desaturated olive/sage here, not the neon product green), warm white, light wood.
**Mood:** quiet, spotless, unreal.
**Control:** gated community boards, NGO networks. **Gameplay role:** rich customers (high margin, high Exposure risk through "neighbours"), laundering through galas. **Heat:** low street Heat.

---

## 4. Transitions and navigation
- **Docas Velhas → Baixa:** Avenida da Estação (4 tiles), PMP checkpoint on the way.
- **Baixa → Cinzeira:** Ponte do Canal (canal bridge).
- **Baixa → Colina da Assembleia:** the Rampa da Concórdia (spiral road).
- **Baixa → Alto do Farol:** Avenida do Farol.
- **Baixa → Quinta das Neblinas:** Via das Neblinas (gated at the top).
- Fast travel and phone map are PROPOSALS; not defined in the GDD.

## 5. Art checklist for Docas Velhas (priority)
1. Tiles listed in the Sprint 1 atlas; add **AMEI teal decals** (banner, seal sticker, phase sign) as an object layer.
2. Props: suggestion box (Painel Participativo), unfinished bike lane decals, "Ecoponto Reflexivo" sign, committee mural, PMP banner.
3. Landmark silhouettes readable at 2× zoom (cranes, tavern sign, PMP station, dry fountain).
4. Night lighting pass for Tavern, Square and Station Avenue.
5. Do not use green, amber, red or blue for decoration outside their semantic roles.
