# Audio Direction — Top-Down Crime Sim (Sprint 1)

## 1. Sonic identity

A grimy, nocturnal port city with the dry humour of GTA 2 and the "underground business" tension of Schedule I. SFX are **arcade and readable** (players must understand what happened without looking), ambience is **dense but unobtrusive**, and music is **lo-fi / urban synth / instrumental hip-hop**, with in-car radio stations.

Principles:
1. **Feedback first:** every gameplay action (order, sale, collision, police) has a short, unmistakable sound.
2. **Nothing repeats identically:** random pitch (±5–8%) and volume (±2 dB) variation on every frequent SFX.
3. **The police rule the mix:** sirens and wanted-level cues take priority over music and ambience (ducking).
4. **Clean licensing:** only original assets or CC0 / documented commercial licences (see `game/assets/audio/LICENSES.md`).

## 2. AudioBus architecture (Godot 4.3)

File: `res://assets/audio/buses/default_bus_layout.tres`

```text
Master  (HardLimiter, ceiling -1 dB)
├── Music      (-6 dB)
│   └── Radio  (-4 dB, "car radio" BandPass, disabled by default)
├── SFX        (0 dB)
│   ├── Vehicles (-3 dB, Compressor)
│   └── Police   (-2 dB, all emergency sirens: police, fire, ambulance)
├── Ambience   (-10 dB)
└── UI         (-2 dB)
```

**Integration (Godot Engineer):** in `project.godot` set
`audio/buses/default_bus_layout="res://assets/audio/buses/default_bus_layout.tres"`
or, in an autoload, `AudioServer.set_bus_layout(load("res://assets/audio/buses/default_bus_layout.tres"))`.
Options sliders (Master/Music/SFX/Ambience) should use `AudioServer.set_bus_volume_db()` with `linear_to_db()`.

## 3. 2D positional audio

- World SFX (engines, collisions, sirens, footsteps) use `AudioStreamPlayer2D`; UI and phone notifications use `AudioStreamPlayer` (non-positional).
- Starting values (32×32 px tile scale): `max_distance = 900`, `attenuation = 1.5`, `panning_strength = 1.0`.
- Siren: `max_distance = 1600` so the player hears the police coming before seeing them.
- Cap simultaneous voices: `max_polyphony = 4` on collisions; NPC engines only play on screen plus a margin.

## 4. Anti-repetition variation

```gdscript
func play_varied(player: AudioStreamPlayer2D, pitch_range := 0.06, vol_range_db := 2.0) -> void:
    player.pitch_scale = randf_range(1.0 - pitch_range, 1.0 + pitch_range)
    player.volume_db = randf_range(-vol_range_db, 0.0)
    player.play()
```

Car engine: `pitch_scale = lerp(0.8, 2.2, speed / max_speed)`, with `volume_db` rising with throttle.

## 5. Sprint 1 SFX list (delivered)

| Event | File | Bus | Type | Notes |
| --- | --- | --- | --- | --- |
| New customer order (phone) | `sfx/sfx_order_notify.tres` | UI | One-shot | Double chime B5→E6, 0.36 s |
| Sale completed / cash | `sfx/sfx_sale_cash.tres` | UI | One-shot | Click + till jingle, 0.48 s |
| Car engine | `sfx/sfx_engine_loop.tres` | Vehicles | Loop | 50 Hz idle, pitch driven by speed |
| Vehicle collision | `sfx/sfx_car_collision.tres` | Vehicles | One-shot | Volume proportional to impact |
| Police siren | `sfx/sfx_police_siren_loop.tres` | Police | Loop | 640–1040 Hz wail, 1 s |

All are native `AudioStreamWAV` resources (16-bit, 22,050 Hz, mono), loadable directly with `preload("res://assets/audio/sfx/<name>.tres")`, with no import step. To regenerate or tweak: `python3 docs/audio/tools/generate_sfx.py --out-dir game/assets/audio/sfx`.

## 5b. Sprint 2 SFX list (delivered)

| Event | File | Bus | Type | Notes |
| --- | --- | --- | --- | --- |
| Entering a shop | `sfx/sfx_shop_door_bell.tres` | SFX | One-shot | Latch click + two brass bell strikes, 0.9 s |
| Buying supplies at a shop | `sfx/sfx_cash_register.tres` | SFX | One-shot | Key clacks, bell, drawer slide and thud, 0.85 s. Distinct from `sfx_sale_cash` (player selling) |
| Fire truck siren | `sfx/sfx_firetruck_siren_loop.tres` | Police | Loop | Slow mechanical wail 400–900 Hz, 2 s |
| Ambulance siren | `sfx/sfx_ambulance_siren_loop.tres` | Police | Loop | European two-tone hi-lo 436/580 Hz, 1 s |
| City traffic bed | `ambience/amb_traffic_loop.tres` | Ambience | Loop | Road rumble, passing cars, distant horns, 6 s @ 16 kHz |

Integration notes:
- The three sirens must be instantly distinguishable: police = fast wail, fire = slow buzzy wail, ambulance = hi-lo two-tone. Use `AudioStreamPlayer2D` with `max_distance = 1600` on each emergency vehicle.
- Shop sounds: door bell on the shop's entrance `Area2D` `body_entered`; cash register when a purchase succeeds. Positional (`AudioStreamPlayer2D`, `max_distance = 400`) so they stay local to the shop.
- Traffic bed: one non-positional `AudioStreamPlayer` on the Ambience bus with `volume_db` driven by local traffic density (e.g. -18 dB empty street to -6 dB on avenues). Individual NPC cars add their own `sfx_engine_loop` with `pitch_scale` 0.7–1.2 and `max_distance = 600`, only within the screen plus a margin, capped at 6 simultaneous engines.

## 6. Dynamic mix and wanted level

| Wanted level | Music | Ambience | Siren |
| --- | --- | --- | --- |
| 0 | Normal radio/zone track | 100% | — |
| 1 | Radio at -3 dB, tense percussion layer | 90% | Distant, occasional |
| 2 | Chase track replaces the radio | 70% | 1–2 positional sirens |
| 3 | Intense chase, low-pass on the radio | 50% | Several + helicopter (future sprint) |

Planned implementation: a `MusicDirector` autoload that listens for the wanted-level change signal and crossfades between stems (Godot 4.3 `AudioStreamSynchronized` / `AudioStreamInteractive`).

## 7. Clean shutdown

Stop every playing player and release streams before `get_tree().quit()` (handled by `GameState` on `NOTIFICATION_WM_CLOSE_REQUEST`), otherwise Godot logs "resources still in use at exit".

## 8. Audio roadmap

- **Sprint 2 (next):** footsteps (concrete/metal/water), car door, looping tyre skid, production/packaging (seeds, watering, grow lamp hum), Docas Velhas day/night ambience, UI buttons.
- **Sprint 3:** first radio station (3–4 original tracks + jingles), chase stems for wanted levels 1–3.
- **Pre-launch:** final mix pass, -16 LUFS integrated loudness target, testing on Steam Deck and headphones.
