# Test Plan — Sprint 2 (target: v0.2.0)

Owner: QA & Steam Launch. Engine: Godot 4.3 (Compatibility). Platforms: Windows x86_64, macOS Universal; Linux / Steam Deck as best-effort smoke.

Sprint 2 scope (from Homolander's v0.1.0 feedback): production supplies bought in shops, supply & demand pricing, many more clients, story missions, **save/load**, **traffic and NPC AI**, new buildings, democracy mechanic.

**Focus of this plan:** save robustness and performance with traffic and many NPCs. Gameplay systems (economy, democracy, missions) get functional cases here; balancing targets will be added once `SYSTEM_ECONOMY_MARKET.md` and `SYSTEM_DEMOCRACY.md` land.

All Sprint 1 cases (`TEST_PLAN_SPRINT1.md`) remain as the regression suite.

---

## 1. Entry criteria

- Branch builds green in CI (headless import with no `ERROR:` lines, both artifacts >= 10 MB, macOS zip contains a `.app`).
- Smoke test passes headless (existing suite + new save/traffic checks).
- Debug overlay available in dev builds: FPS, frame time, active NPC count, active vehicle count, nav agents, physics bodies (toggle key, stripped or hidden in release).

## 2. Save / load robustness

Reference design: `user://save.json`, atomic write (`save.json.tmp` -> rename), previous copy kept as `save.json.bak`, autosave on sale, on exiting a vehicle and every 2 minutes. Save contains a `version` field.

| ID | Case | Steps | Expected | Sev if fail |
|---|---|---|---|---|
| TC-S2-001 | Round trip | Play 5 min (cash, inventory, supplies, upgrades, wanted level 0, position, time of day). Save, quit, relaunch, load. | Every saved field identical; player spawns at saved position on a walkable tile, not inside geometry or a car. | S0 |
| TC-S2-002 | Autosave triggers | Make a sale; exit a car; wait 2 min idle. | `save.json` mtime updates on each trigger; no visible hitch > 50 ms. | S1 |
| TC-S2-003 | Kill during write | Script: start save then kill process (SIGKILL / Task Manager end task) at random points, 50 iterations. | Game always loads: either new save or `.bak`. Never a corrupt or empty `save.json` that blocks loading. | S0 |
| TC-S2-004 | Corrupt file | Truncate `save.json`, write invalid JSON, write empty file, write `{}`. | Falls back to `.bak` with a non-blocking message; if both bad, offers New Game. No crash, no silent wipe of `.bak`. | S0 |
| TC-S2-005 | Version migration | Load a save with an older `version` and with missing/extra keys. | Missing keys get defaults; unknown keys ignored; save re-written with current version. | S1 |
| TC-S2-006 | Steam Deck exit | On Deck (or Linux, SIGTERM then SIGKILL after 1 s): play, make a sale, press Exit game from Steam overlay. | Progress up to the last autosave is kept. | S1 |
| TC-S2-007 | Clean quit saves | Quit via pause menu, Alt+F4, Cmd+Q. | Save written before exit; exit code 0 (regression of TC-S1-044). | S1 |
| TC-S2-008 | Save during edge states | Save while: wanted level > 0, inside car, mid-production, mid-mission, shop UI open. | Defined behaviour per state (blocked with message, or saved and restored correctly). No duplicated or lost items/cash. | S1 |
| TC-S2-009 | Economy state persistence | Saturate a zone, trigger an event, save, reload. | Zone prices, saturation, demand and active events restore exactly; no price reset exploit. | S1 |
| TC-S2-010 | Democracy / mission state | Advance poll, change a law, progress a story mission; save/reload. | All restored; mission not restartable for duplicate rewards. | S1 |
| TC-S2-011 | Save/load exploit | Buy supplies, save, sell, reload; repeat. | No money or item duplication via save scumming paths (autosave order is correct). | S2 |
| TC-S2-012 | File location & size | Check `user://` path on Windows, macOS, Linux. | Expected OS path, no special chars issues (user names with accents/spaces), file < 1 MB after 2 h play. | S2 |
| TC-S2-013 | Cloud-ready layout | Inspect save folder. | Only save files in the save folder (no logs/cache) so it maps cleanly to Steam Cloud later. | S3 |

## 3. Performance with traffic and many NPCs

**Budget (release build, 1280x720 and 1920x1080, vsync on):**

- Target 60 FPS; 1% low >= 50 FPS; no frame > 33 ms during normal play.
- Reference machines: low-end Windows laptop (integrated GPU), Apple Silicon MacBook Air, Steam Deck (LCD) when available.
- Memory: < 1 GB RSS after 30 min, growth < 5% between minute 10 and minute 30 (no leaks).

| ID | Case | Steps | Expected | Sev if fail |
|---|---|---|---|---|
| TC-S2-020 | Baseline density | Spawn default density (designer target) of pedestrians, civilian cars, clients and police in Docas Velhas. Drive a full lap. | Meets budget. Record avg FPS, 1% low, max frame time. | S1 |
| TC-S2-021 | Stress x2 / x4 | Debug spawn 2x and 4x default density. | 2x still >= 50 FPS avg on low-end; 4x must not crash or freeze (degrade gracefully). Report the knee point. | S2 |
| TC-S2-022 | Despawn / culling | Drive away and back repeatedly for 10 min. | Agents outside the active radius are despawned or put to sleep; node count stays bounded (log every 30 s). | S1 |
| TC-S2-023 | Navigation cost | Profile with 100+ NavigationAgent2D. | Path requests are throttled or staggered; no frame spikes when many agents repath at once (e.g. after a crash blocks a road). | S1 |
| TC-S2-024 | Long session | 60 min idle-ish play with traffic. | No memory growth trend, no orphan nodes (`Performance.OBJECT_ORPHAN_NODE_COUNT` stable). | S1 |
| TC-S2-025 | Audio voices | Dense traffic + sirens + shops. | Voice limit respected, no crackle; engine loops of far cars culled. | S2 |
| TC-S2-026 | Autosave under load | Trigger autosave at 2x density. | Save hitch < 50 ms (consider thread or deferred write). | S2 |

## 4. Traffic and NPC AI behaviour

| ID | Case | Expected | Sev |
|---|---|---|---|
| TC-S2-030 | Cars follow lanes, stop at junctions, don't drive on sidewalks except when fleeing/crashed. | S2 |
| TC-S2-031 | No permanent jams: blocked cars reroute or despawn after N seconds off-screen. | S1 |
| TC-S2-032 | Pedestrians avoid cars, react to player driving on sidewalk (flee), no getting stuck on corners. | S2 |
| TC-S2-033 | Player can carjack a civilian car; civilian NPC reacts and police notice according to wanted rules. | S2 |
| TC-S2-034 | Spawns never happen on screen or inside geometry/other bodies. | S2 |
| TC-S2-035 | Emergency vehicles (police, fire, ambulance) get priority; traffic yields. | S3 |

## 5. Clients, shops and production supplies

| ID | Case | Expected | Sev |
|---|---|---|---|
| TC-S2-040 | Client spawner fills the map up to the target count and respects zone limits. | S1 |
| TC-S2-041 | Buying supplies: cash deducted once, items added once, cannot buy with insufficient cash, cannot exceed inventory capacity. | S0 |
| TC-S2-042 | Production consumes the exact supplies defined in the recipe; no production without supplies. | S1 |
| TC-S2-043 | Shop opening hours / closed shops behave as designed. | S3 |
| TC-S2-044 | All new UI strings through `tr()` (no raw keys in `en` or `pt_PT`), currency format `150 WKC`. | S2 |

## 6. Supply & demand (functional; balance targets TBD with Game Designer)

| ID | Case | Expected | Sev |
|---|---|---|---|
| TC-S2-050 | Repeated sales in one zone lower price per the saturation curve; price recovers over time. | S1 |
| TC-S2-051 | Prices stay within min/max bounds; no negative or zero prices; no overflow at large values. | S0 |
| TC-S2-052 | Events modify demand only for their duration and zone. | S2 |
| TC-S2-053 | No arbitrage loop that buys from a shop and sells to clients for unlimited profit without risk. | S1 |

Balance telemetry to log (dev builds): sales per zone, price per sale, saturation, cash per in-game hour. Targets from `SYSTEM_INFLUENCE.md` still apply (8–12 h to Level 4, network upkeep 40–60% of daily revenue).

## 7. Buildings, story missions and democracy (functional)

- TC-S2-060: Each building on the list is enterable or interactable as specced, with correct collision and no soft-locks at the door.
- TC-S2-061: Story missions: start, fail, retry, complete; rewards granted once; mission state survives save/load (see TC-S2-010).
- TC-S2-062: Democracy: poll values bounded 0–100%, elections resolve deterministically for a given state, laws apply and revert correctly.
- TC-S2-063: Content rule check: trafficking stays off-screen and text-only (Os Correntes); satire targets institutions, not groups of people. Flag anything to update in the Steam Mature Content Survey.

## 8. HUD / UI legibility (pixel art UI, Metal Slug 2 style)

Context: the UI moves to hand-drawn pixel art (dark outlines, bitmap fonts, metal panels with 9-slice). Pixel art must scale by **integer factors** with `nearest` filtering, so legibility depends on the resolution / scale pairing.

**Reference resolutions and expected integer scale** (assuming a 640x360 base UI canvas; adjust if Art picks another base):

| Target | Resolution | Expected UI scale | Notes |
|---|---|---|---|
| 720p | 1280x720 | x2 | Minimum supported desktop. |
| 1080p | 1920x1080 | x3 | Primary target. |
| 1440p | 2560x1440 | x4 | |
| Steam Deck | 1280x800 (7-inch screen, 16:10) | x2 + letterbox / extra vertical space | Held ~30–40 cm from eyes; strictest legibility case. |
| Odd sizes | 1366x768, 1600x900, 3440x1440 (ultrawide), windowed resize | Nearest lower integer scale | Must never use fractional scaling for pixel assets. |

| ID | Case | Expected | Sev |
|---|---|---|---|
| TC-S2-070 | Integer scaling: capture screenshots at each target; zoom 400%. | No uneven pixel sizes, no blur, no shimmering when the camera moves; 9-slice borders keep rivets/edges crisp. | S1 |
| TC-S2-071 | Text size: smallest bitmap glyph at each target. | Cap height >= 9 physical px on desktop at 720p; on Steam Deck >= 12 physical px (Valve Deck Verified asks for readable text without zoom). | S1 |
| TC-S2-072 | Critical HUD info (WKC cash, wanted level, minimap player arrow, phone notifications) readable at a glance at all targets. | Readable in under 1 s by a tester who has not seen the screen before; numbers up to `1.5 M WKC` / `12,500 WKC` never clipped. | S1 |
| TC-S2-073 | Contrast: warm saturated palette over busy tiles (day and night). | Text/background contrast >= 4.5:1 for body text, >= 3:1 for large numbers; outlines/shadows keep text legible over any tile. | S2 |
| TC-S2-074 | Colour-blind check (deuteranopia, protanopia, tritanopia simulation). | Wanted level and price up/down are not conveyed by colour alone (icons, shapes or arrows too). | S2 |
| TC-S2-075 | Safe area and aspect ratios: 16:9, 16:10 (Deck), 21:9, windowed. | HUD anchored to corners, nothing off-screen or overlapping the minimap/phone; no stretched art. | S1 |
| TC-S2-076 | Localisation fit: switch to `pt_PT` (longer strings). | No overflow or clipping in buttons, phone messages or pause/save menus; bitmap font has all PT glyphs (á à â ã ç é ê í ó ô õ ú) plus `,` `.` and `WKC`. | S1 |
| TC-S2-077 | Controller / Deck navigation of pause and save/load menus. | Full navigation with D-pad/stick and A/B; visible focus state on every button; on-screen glyphs match the active input device. | S1 |
| TC-S2-078 | Performance of the new UI: HUD with animated panels during dense traffic. | No extra frame-time cost > 1 ms vs. old HUD. | S3 |

Evidence: one screenshot per target per screen (HUD day, HUD night, pause, save/load) attached to the test run, plus a photo of the Steam Deck screen at arm's length when hardware is available.

## 9. Health, weapons, ammo and minimap (new HUD elements)

Scope for Sprint 2: minimal combat (2–3 weapons, damage, death -> hospital, weapon switch, reload, ammo pickups) and a dynamic minimap. Values (damage, prices, death penalty) come from the Game Designer; cases below check behaviour, not balance.

### 9.1 Health and death

| ID | Case | Expected | Sev |
|---|---|---|---|
| TC-S2-080 | Damage sources (bullets, car impact, run over, explosion if any) reduce health by the specced amount; HUD bar updates the same frame. | Health never below 0 or above max; bar matches internal value. | S1 |
| TC-S2-081 | Health pickups / hospital healing restore health up to max only. | No overheal unless specced. | S2 |
| TC-S2-082 | Death on foot and death inside a car. | Death sequence plays once; player respawns at hospital; specced penalty applied exactly once (cash %, drugs lost, wanted reset). No double penalty, no negative cash. | S0 |
| TC-S2-083 | Death during edge states: mid-sale, shop UI open, mid-production, mid-mission, while autosaving. | No soft-lock, no item/cash duplication, mission fails cleanly. | S1 |
| TC-S2-084 | Save/load of health, equipped weapon, magazine and reserve ammo. | Restored exactly; dying then loading the last save does not keep the penalty and the old inventory both. | S1 |
| TC-S2-085 | Invulnerability window after respawn (if specced) and no spawn-kill at hospital by police. | Player can always leave the hospital alive at wanted 0. | S2 |

### 9.2 Weapons and ammo

| ID | Case | Expected | Sev |
|---|---|---|---|
| TC-S2-090 | Fire until the magazine is empty. | Counter decrements by one per shot; at 0 the dry-fire sound plays and no projectile spawns. | S1 |
| TC-S2-091 | Reload with partial and empty magazine. | Magazine fills up to capacity from reserve only; reserve decreases by exactly the rounds moved; no reload when reserve is 0 or magazine is full. | S0 |
| TC-S2-092 | Interrupt reload (switch weapon, enter car, get hit, die, pause). | Ammo never lost or duplicated; reload either completes or cancels cleanly. | S1 |
| TC-S2-093 | Weapon switch (keyboard, wheel, controller bumpers). | Icon and ammo on HUD change the same frame; each weapon keeps its own magazine/reserve. | S2 |
| TC-S2-094 | Ammo pickups and gun shop purchases. | Reserve capped at max; cash deducted once; cannot buy ammo for a weapon not owned (unless specced). | S1 |
| TC-S2-095 | Shooting rules: rate of fire held at high and low FPS (30 / 60 / 144). | Same rounds per second regardless of frame rate (fire timing is not frame-bound). | S1 |
| TC-S2-096 | Shooting from inside a car (if supported) or blocked when not. | Behaviour matches spec; no projectiles hitting the player's own car. | S2 |
| TC-S2-097 | Police and wanted level react to shots as specced (firing near police raises wanted). | Consistent with wanted rules from Sprint 1. | S2 |
| TC-S2-098 | Projectile pool under stress (all weapons firing for 60 s with traffic at default density). | Performance budget from §3 holds; bullets freed on hit or timeout (no orphan growth). | S2 |

### 9.3 Dynamic minimap

| ID | Case | Expected | Sev |
|---|---|---|---|
| TC-S2-100 | Rotation / follow mode: walk and drive in all directions. | Player arrow always centred and pointing correctly; north indicator correct when rotating. | S1 |
| TC-S2-101 | Speed zoom: accelerate to top speed, brake to stop. | Zoom eases out with speed and back in when slow; no jitter or snapping; never zooms out past the specced limit. | S2 |
| TC-S2-102 | Markers: shops, clients, objectives, police, civilian cars. | Correct icon and position for each (within 1 minimap px); markers appear/disappear when entities spawn/despawn; no stale markers after despawn or death. | S1 |
| TC-S2-103 | Off-edge objectives. | Objective outside the minimap radius is clamped to the edge with a direction arrow. | S2 |
| TC-S2-104 | Streets drawn match the real map (spot-check 10 junctions). | No roads missing or offset; buildings and the drivable gas-station top match the tiles. | S2 |
| TC-S2-105 | Minimap cost: profile SubViewport or simplified draw at default and 2x density. | <= 1 ms per frame on the low-end reference machine; update rate may be throttled (e.g. 30 Hz) without visible stutter. | S1 |
| TC-S2-106 | Legibility at 720p / 1080p / 1440p / Steam Deck. | Icons distinguishable without colour alone (shape differs for police, client, shop, objective); readable at Deck x2 (see §8). | S1 |
| TC-S2-107 | Resolution / window resize and pause. | Minimap stays crisp at integer scale, keeps its anchor and freezes correctly on pause. | S2 |

### 9.4 HUD integration

- TC-S2-110: Health bar, weapon icon, ammo (magazine / reserve), WKC cash, wanted level, minimap and phone all visible together at 720p and on Steam Deck without overlap (S1).
- TC-S2-111: Numbers in the heavy bitmap font: ammo up to 3 digits per side, cash up to `999.9 M WKC`, never clipped (S2).
- TC-S2-112: Content: violence level (shooting, death, run-over pedestrians) recorded for the Steam Mature Content Survey and PEGI/ESRB questionnaire (S3, tracked in `STEAM_LAUNCH_CHECKLIST.md`).

## 10. Exit criteria for v0.2.0

**Blockers (must pass):** TC-S2-001, 003, 004, 041, 051, 082, 091, plus Sprint 1 blockers (TC-S1-001, 011, 020, 030, 031).

**Required:** HUD legibility cases TC-S2-070, 071, 072, 075, 076 pass at 720p, 1080p, 1440p and Steam Deck; all S1 cases pass or have an accepted workaround; performance budget met at default density on Apple Silicon and low-end Windows.

**Release artifacts:** headless smoke test of the `.pck` / `.exe` from the GitHub release (translation keys, boot without `ERROR`), then a manual play on a real Mac.

## 11. Bug report template

Same as Sprint 1 (severity S0–S3, build/commit, platform, steps, expected vs actual, frequency, logs, save file attached when relevant).
