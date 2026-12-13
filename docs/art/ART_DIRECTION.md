# Art Direction — Sprint 1 (District 1: Docas Velhas)

Owner: **Arte 2D & Assets**. This document is the single visual reference for the MVP. Every new asset must follow these rules.

## 1. Style and perspective

- **Pure top-down with a 2.5D read**, inspired by *GTA 2*: the camera looks straight down; buildings show their roof plus a thin south-facing facade strip for volume.
- **Clean pixel art** with a 1 px dark outline (`#101218`) on characters, vehicles and props; ground tiles have no outline.
- Tone: **industrial harbour noir** — cold asphalt, concrete, rust and shipping containers, cut through by amber street lights and the neon green of the "Schedule I" economy (product, money, drop-off points).
- Readability over detail: the player, police, cars and interactive points must stand out on a Steam Deck screen (1280×800) at 2× zoom.

## 2. Scale and grid

| Element | Size | Notes |
| --- | --- | --- |
| Map tile | **32×32 px** | `TileMapLayer` with `tile_size = Vector2i(32, 32)` |
| Character (on foot) | 32×32 per frame | Body takes ~14×18 px in the centre |
| Car | **64×32** per frame | ~2 tiles long, 1 tile wide |
| HUD icon | 32×32 | Drawn to scale at 1×, 2× or 3× |
| Recommended camera zoom | 2× (`Camera2D.zoom = Vector2(2, 2)`) | 3× for interiors |

## 3. Sprite orientation (important for Godot)

- **All character and vehicle sprites face RIGHT (+X).**
- With `rotation = 0` the sprite points to +X; rotating the node with `rotation = velocity.angle()` (or `look_at`) gives the correct heading with no extra sprites.
- Car front = amber headlights (right); rear = red tail lights (left).

## 4. Official palette

| Group | Colours (hex) |
| --- | --- |
| Asphalt | `#1E2128` `#2A2E36` `#363B45` · markings `#E8B838` (yellow) `#DADEE4` (white) |
| Concrete / sidewalk | `#585D66` `#747A84` `#9298A2` · curb `#3E424A` |
| Docks / wood | `#563A26` `#7A5436` `#986C48` |
| Harbour water | `#122638` `#1A384E` `#36607C` |
| Roofs | `#30323A` `#444852` `#5C626E` |
| Rust / brick | `#6C3628` `#944C36` `#B6684A` · `#5C2E2A` `#804038` |
| Industrial teal | `#1C4A58` `#2A6C7C` `#448E9E` |
| Product / money neon | `#42E880` `#28A858` `#166236` |
| Amber (light, wanted level) | `#FFC444` `#C27C1E` |
| Crimson (danger, player) | `#E43A44` `#B02430` `#70141E` |
| Police | `#2E7CF6` `#1C2C4E` `#10182E` |
| Outline / shadow | `#101218` · shadow `#0C0E14` at ~47% alpha |

Colour rule: **green = economy/product**, **amber = light and police heat**, **red = danger/damage**, **blue = police**. Do not use these colours outside that meaning.

## 5. Sprint 1 files (`game/assets/art/`)

| File | Size | Contents |
| --- | --- | --- |
| `tiles/docas_velhas_tileset.tres` | 256×128 (8×4 tiles) | See atlas map below |
| `sprites/player_topdown.tres` | 128×32 (4 frames, `hframes = 4`) | 0 idle · 1–2 walk · 3 carrying crate |
| `sprites/npc_client.tres` | 64×32 (2 frames) | 0 idle · 1 ordering/walking |
| `sprites/npc_police.tres` | 64×32 (2 frames) | Patrol (2-frame loop) |
| `vehicles/car_sedan_player.tres` | 192×32 (3 frames, `hframes = 3`) | 0 intact · 1 damaged · 2 critical (smoke/fire) |
| `vehicles/car_police.tres` | 128×32 (2 frames) | Red / blue siren (alternate at ~4 FPS) |
| `ui/hud_icons.tres` | 160×32 (5 icons) | 0 cash · 1 product · 2 active star · 3 inactive star · 4 phone with notification |

### Sprint 1 delivery format: `.tres` instead of `.png`

So that CI does not depend on the PNG import step, every Sprint 1 asset is published as a native Godot `ImageTexture` resource (`.tres` with the RGBA8 image embedded, no mipmaps), with the name and folder shown above. Example: `preload("res://assets/art/vehicles/car_sedan_player.tres")` returns a 192×32 `Texture2D` ready for `Sprite2D.texture` with `hframes = 3`. The source PNGs will be added later as editable sources, without changing sizes or atlas coordinates.

### Tileset atlas map (atlas coordinates `Vector2i(column, row)`)

| Row | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| **0 Roads** | asphalt | vertical road | horizontal road | crosswalk V | crosswalk H | worn asphalt/oil | parking line | manhole cover |
| **1 Ground** | sidewalk | curb N | curb S | curb W | curb E | cracked concrete | wooden pier | harbour water |
| **2 Buildings** | concrete roof | metal sheet roof | roof with AC unit | brick facade | facade with windows | garage door (lab) | rust container | teal container |
| **3 Props** | street lamp | dumpster | crates | fire hydrant | production bench | drop-off point | police barrier | tree |

Suggested collisions: all of row 2 (buildings/containers) and water (7,1) block movement; row 3 props have a transparent background and go on an object `TileMapLayer` above the ground, with collision on the crates, dumpster, fire hydrant and barrier.

## 6. Importing into Godot 4.3

- **Texture filter: Nearest** (`rendering/textures/canvas_textures/default_texture_filter = Nearest`), otherwise pixel art gets blurry.
- No mipmaps; lossless compression for any future PNGs.
- Spritesheets: use `Sprite2D` with `hframes` (e.g. player `hframes = 4`) or `AnimatedSprite2D` with `SpriteFrames` cut at 32×32 / 64×32.
- Paths are always lowercase and exact (`res://assets/art/vehicles/car_police.tres`), because of CI on Linux/macOS.

## 7. Day/night cycle and lighting (planned)

- The map base is designed for **night**: use `CanvasModulate` (~`#5A6488` at night, white during the day).
- Street lamps, amber windows, green neon and sirens get `PointLight2D` with soft gradient textures (Sprint 2 delivery).

## 8. Upcoming art deliverables

1. Sprint 2: 6-frame walk cycle, varied NPCs (3 palettes), delivery van, 2D light textures, tyre marks, smoke/explosion particles, road edge and lane tiles for 4-tile avenues and 2-tile alleys, and the Woke Coin glyph (a W with two horizontal strokes, at 8×8 and 16×16) next to "WKC" in the HUD.
2. Sprint 3: interiors (lab and safehouse), full HUD (minimap, client phone, production menu).
3. Pre-launch: Steam store art (header 920×430, main capsule 1232×706, small capsule 462×174, vertical 748×896, library 600×900 and hero 3840×1240).

> Status: the Sprint 1 assets are **functional prototype art**, coherent enough to test gameplay and to be replaced gradually without changing sizes or atlas coordinates.

## 9. Sprint 2 files (branch `art/sprint2`)

Same rules as Sprint 1: `.tres` `ImageTexture`, Nearest filter, every moving sprite faces right (+X). Generator: `docs/art/tools/generate_sprint2_assets.py` (imports the Sprint 1 palette).

| File | Size | Layout | Notes |
|---|---|---|---|
| `tiles/buildings_civic.tres` | 288×96 | 3 blocks of 96×96 (3×3 tiles) | Police station, fire station (2 bay doors), hospital (helipad) |
| `tiles/buildings_commerce.tres` | 288×96 | 3 blocks of 96×96 | Grow shop (production materials), gun shop, gas station (canopy + 3 pumps) |
| `tiles/buildings_power.tres` | 288×96 | 3 blocks of 96×96 | Party HQ, TV station (dishes + mast), parliament (dome + columns) |
| `tiles/city_lanes_tileset.tres` | 256×64 | 8×2 tiles | Row 0: dashed white H/V, double yellow H/V, crosswalk H/V, stop line E/S. Row 1: curb edges N/S/W/E, corners NW/NE/SW/SE |
| `ui/production_icons.tres` | 256×32 | `hframes = 8` | 0 seeds, 1 pot, 2 soil, 3 fertilizer, 4 grow lamp, 5 baggies, 6 jar, 7 Woke Coin |
| `ui/woke_coin_16.tres` | 16×16 | single | Inline WKC glyph for HUD text |
| `sprites/npc_civilians.tres` | 128×128 | `hframes = 4`, `vframes = 4` | 4 pedestrian variants (rows); frames: idle, step, idle, step (walk loop) |
| `vehicles/car_civilian.tres` | 192×96 | `hframes = 3`, `vframes = 3` | 3 colours (rows: teal, silver, green) × 3 damage states |
| `vehicles/car_taxi.tres` | 192×32 | `hframes = 3` | 3 damage states |
| `vehicles/van_whale.tres` | 240×32 | `hframes = 3` | "Whale" van, 80 px long, 3 damage states |
| `vehicles/truck_fire.tres` | 192×32 | `hframes = 2` | 96 px long, 2 siren frames |
| `vehicles/ambulance.tres` | 160×32 | `hframes = 2` | 80 px long, 2 siren frames (red/blue) |

**Building blocks:** each 96×96 block is the roof (top 72 px) plus the street-facing facade (bottom 24 px, with the sign and the door). Place the facade on the sidewalk side; the door's centre (x = 48, y = 84 inside the block) is the suggested interaction/entrance point. They can be used as `Sprite2D` with `region_rect` or as a 3×3 TileMap pattern; collision covers the whole block except the gas station forecourt (top 70 px are drivable).

**Colour codes reused:** green = economy (grow shop), red = danger/emergency (guns, fire, hospital), blue = police and TV, amber = light/fuel, teal = politics (party HQ, parliament dome).

## 10. UI and HUD — Metal Slug 2 pixel style (branch `art/ui-pixel-ms2`)

**Reference:** detailed hand-drawn pixel art, 1 px dark outlines (`#0E0A0C`), hard shading in 3–5 tone ramps, warm saturated accents (yellow `#FFD43A`, orange `#F48A1E`, red `#E22E20`), steel panels with rivets and a coloured accent strip on top. Text is uppercase only (arcade style), always with a 1 px drop shadow.

**Base resolution:** 640×360, integer scaling only (2× 720p, 3× 1080p, 4× 1440p, 2× letterboxed on Steam Deck). World sprites and tiles stay 32 px at 1:1, and the UI is drawn at the same pixel density, so world and UI pixels never mix sizes.

**Mockups** (640×360 shown at 2×): `docs/art/ui/hud_mockup.svg`, `pause_menu_mockup.svg`, `save_load_mockup.svg`, plus `ui_asset_sheet.svg` (4×).

### HUD layout (640×360 coordinates)

| Element | Rect (x, y, w, h) | Content |
|---|---|---|
| Health | 6, 6, 140, 40 | Heart icon, 10 segments (10 HP each), "HP 70/100" |
| Wanted level | 150, 9, 75, 16 | 5 stars (on/off) |
| Money | 474, 6, 160, 30 | Woke Coin icon, big numbers, "WKC"; gain/loss pops below in green/red ("+90") |
| Minimap | 6, 244, 110, 110 (+ zone label 6, 228, 110, 18) | 94×94 screen, rotates with the player (player arrow fixed, pointing up/+X), "N" marker, zoom label (1×/2×) zooms out with speed |
| Weapon + ammo | 474, 314, 160, 40 | Weapon icon drawn at 2×, name, "magazine / reserve" in big numbers, one bullet pip per round in the magazine |
| Phone | 580, 120, 50, 86 | Slides in from the right when a client message arrives; green LCD, 6 chars per line |

### Files (`game/assets/art/ui/` and `game/assets/art/fonts/`, `.tres` ImageTexture)

| File | Size | Layout |
|---|---|---|
| `ui/panel_metal_9s.tres` | 24×24 | 9-slice, **margins 8 px** all sides (4 px frame + 4×4 rivets) |
| `ui/panel_metal_inset_9s.tres` | 24×24 | Same with a recessed dark centre for content, margins 8 px |
| `ui/button_9s.tres` | 72×16 | 3 states of 24×16 (normal, hover/focus, pressed), **margins 6 px** |
| `ui/hud_icons_ms2.tres` | 96×16 | `hframes = 6`: heart, star on, star off, Woke Coin, bullet, phone |
| `ui/weapon_icons.tres` | 128×16 | `hframes = 4`: 0 `wpn_fists`, 1 `wpn_pistol`, 2 `wpn_smg`, 3 `wpn_shotgun` — facing +X, shown at 2× in the HUD |
| `ui/minimap_icons.tres` | 80×8 | `hframes = 10`, each with its own silhouette so they read without colour: 0 player (arrow), 1 car (rectangle), 2 police (shield), 3 shop (bag), 4 client (circle), 5 objective (star), 6 hospital (cross), 7 gun shop (crosshair), 8 lab/safehouse (house), 9 politics (flag: party HQ, parliament, TV) |
| `fonts/font_text_6x10.tres` | 96×50 | Monospace 6×10 cells, 16 per row, white (tint with `modulate`). Charset order below |
| `fonts/font_numbers_8x12.tres` | 120×12 | Monospace 8×12 cells, pre-shaded yellow→orange with outline: `0123456789/,x-+` |

**Text font charset (row-major, 16 per row):** `ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789 .,:!?-+/'()%#><*ÁÀÂÃÉÊÍÓÔÕÚÇ`. Cell rows 0–1 hold accents, rows 2–8 the glyph and row 9 the cedilla, so every PT accent fits without changing line height. Lowercase input is mapped to uppercase (MS2 style); the font is in-house, so there are no licensing issues.

### Rules
- Gameplay colours keep their meaning: green = economy, yellow/amber = money and light, red = danger/health, blue = police.
- Minimum glyph size: 5×7 at 1× (10×14 at 720p). The phone and labels never go below that.
- Menus: one highlighted button (orange) plus a yellow `>` cursor for controller focus; the footer shows the controller buttons.

### Coherence with world art
The world art will be raised to the same level without changing sizes or atlas coordinates: darker outlines, 3–4 tone ramps per material, warmer and more saturated palette. Order: player, cars, the 9 Sprint 2 buildings, then Old Docks.
