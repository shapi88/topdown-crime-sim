# Test Plan — Sprint 1 (MVP: District 1 — Docas Velhas)

**Project:** Top-Down Crime Sim (GTA 2 × Schedule I)  
**Engine:** Godot 4.3  
**Owner:** QA & Steam Launch  
**Build targets:** Windows Desktop (`x86_64`) and macOS (`Universal`)  

---

## 1. Sprint 1 Goal

Validate that the playable prototype of **District 1 (Docas Velhas)** meets the minimum bar for fun, stability and cross-platform export, ensuring that:

1. The project opens and runs in **Godot 4.3** with no script errors, broken nodes or missing resources.
2. The base loop (*walk → drive → produce/sell → see progress on the HUD*) works end to end with no blockers.
3. The CI pipeline (`.github/workflows/build-executables.yml`) produces working **Windows** and **macOS** executables from the `main` branch.

---

## 2. Acceptance Criteria and Test Cases (MVP)

### 2.1 Startup, Project Integrity and Performance

| ID | Area | Test Case | Acceptance Criteria | Priority |
| --- | --- | --- | --- | --- |
| `TC-S1-001` | Startup | Open `game/project.godot` in Godot 4.3 and run the main scene | Zero errors in Debugger/Output; zero broken `res://` paths (validated with Linux case sensitivity). | Blocker |
| `TC-S1-002` | Performance | Play 5 continuous minutes in District 1 (on foot + car) at 1920×1080 | Stable ≥ 60 FPS; no frame time spikes > 33 ms when entering/exiting vehicles or updating the HUD. | Critical |
| `TC-S1-003` | Resolutions | Test windowed 1280×720, 1920×1080 and fullscreen | HUD stays readable, correctly anchored, with no clipping or overlap. Large money values use the short form (e.g. `1.5 M WKC`) and never get cut off at 1280×720 or 1280×800 (Steam Deck). | Major |

### 2.2 On-Foot Movement and Map (Docas Velhas)

| ID | Area | Test Case | Acceptance Criteria | Priority |
| --- | --- | --- | --- | --- |
| `TC-S1-010` | Movement | 8-direction movement (WASD / arrows) | Normalised diagonal speed (not ~41% faster diagonally); immediate response with no unintended sliding. | Critical |
| `TC-S1-011` | Collisions | Walk into buildings, sidewalks, obstacles and map edges | Player slides smoothly along walls; impossible to pass through buildings, leave the map or get stuck in corners. | Blocker |
| `TC-S1-012` | Camera | Follow the player on foot through streets and corners | Smooth top-down camera, no sub-pixel jitter, player always visible. | Major |

### 2.3 Arcade 2D Driving (GTA 2 Game Feel)

| ID | Area | Test Case | Acceptance Criteria | Priority |
| --- | --- | --- | --- | --- |
| `TC-S1-020` | Enter/Exit | Approach the car, enter, drive and exit (including next to walls) | Clean handover of control and camera; when exiting next to a wall the player never ends up inside the building or car collision. | Blocker |
| `TC-S1-021` | Arcade physics | Accelerate, brake, reverse, turn at low/high speed and drift | Responsive steering; drift is controllable and fun; the car does not spin in place when stopped (unless intended by design). | Critical |
| `TC-S1-022` | Collisions | Hit buildings head-on and sideways at top speed | No tunnelling through walls, no endless physics jitter and no crash. | Critical |

### 2.4 Minimum Economy Core Loop (Schedule I)

| ID | Area | Test Case | Acceptance Criteria | Priority |
| --- | --- | --- | --- | --- |
| `TC-S1-030` | Production | Interact with the production station to make product | Full cycle works; clear visual/audio feedback; product enters inventory/state without errors. | Blocker |
| `TC-S1-031` | Sales | Sell the produced product at the sale point/customer | Stock drops by the exact amount and the HUD money rises by the value defined in `GDD_MVP.md` (shown as `<value> WKC`). | Blocker |
| `TC-S1-032` | Edge cases | Spam the interact key (production/sale) or try to sell with 0 stock | No money/item duplication, no negative values and no script errors. | Critical |

### 2.5 2D Art, UI, Audio and Localisation Integration

| ID | Area | Test Case | Acceptance Criteria | Priority |
| --- | --- | --- | --- | --- |
| `TC-S1-040` | 2D art | Check 32×32 sprites/tilesets in `game/assets/art/` | Consistent scale between player, car and roads; no unwanted blur (Nearest filter) and no broken transparency. | Major |
| `TC-S1-041` | Audio | Check the `AudioBus` layout and SFX (engine, collision, sale, notification, siren) | Sounds fire at the right moment; no clipping/distortion; no missing stream errors; engine sound stops when exiting the car. | Major |
| `TC-S1-042` | Licences | Confirm asset sources in `docs/audio/` and `docs/art/` | Every listed file has a clean commercial licence for distribution on Steam. | Critical |
| `TC-S1-043` | Localisation | Play with English as default and switch to PT-PT (when available) | Every HUD, prompt, notification and menu string goes through `tr()`; no raw translation keys or hard-coded Portuguese text visible in English. | Major |
| `TC-S1-044` | Clean exit | Close the window (Alt+F4 / Cmd+Q) and use "Quit" from the pause menu with engine and siren playing | Process exits with code 0 and no "resources still in use at exit" error. | Major |

---

## 3. CI Executable Workflow Validation (Windows and macOS)

### 3.1 Current Technical Audit (`.github/workflows/build-executables.yml` and `game/export_presets.cfg`)

State verified in the repository:
- **Trigger:** `push` to `main` with changes in `game/**` or the workflow itself, plus manual `workflow_dispatch`.
- **Container:** `barichello/godot-ci:4.3` on `ubuntu-latest`.
- **Presets in `game/export_presets.cfg`:**
  - `Windows Desktop` (`x86_64`, `binary_format/embed_pck=true`) → `builds/windows/TopDownCrimeSim.exe`
  - `macOS` (`universal`, `codesign=0`, `notarization=0`) → `builds/macos/TopDownCrimeSim-macOS.zip`

### 3.2 CI Risks (To Validate on the First Real Build)

1. **Headless resource import (high risk):**  
   The original workflow calls `godot --headless --verbose --export-release ...` with no prior import step (`godot --headless --import`). On a clean runner (no `.godot/imported/`) the export can fail or omit resources.  
   - *Status:* Fixed in branch `ci/headless-import` (PR pending). Art and audio are currently native `.tres` resources, which need no import, but the step protects future PNG/OGG assets.
2. **Export templates path:**  
   In GitHub Actions containers `HOME` is `/github/home`, while the `godot-ci` image installs templates under `/root`. Without copying them the export fails with "No export template found". Fixed in `ci/headless-import`.
3. **Non-empty artifact validation:**  
   Godot can exit with code 0 even when an export fails. `ci/headless-import` checks that the `.exe` and `.zip` exist, are at least 10 MB, and that the `.zip` contains a `.app`.
4. **macOS Gatekeeper during the MVP:**  
   With `codesign/codesign=0` and `notarization/notarization=0`, Sprint 1 binaries are for internal testing only (macOS may require `xattr -cr TopDownCrimeSim.app` or right-click → *Open*). Apple Developer signing and notarisation come in the pre-Steam phase.
5. **Embedded Windows `.pck`:**  
   `embed_pck=true` makes sharing a single `.exe` easy during sprints. Before launch, evaluate a separate `.pck` for SteamPipe if updates get large, to keep patches small.

### 3.3 Smoke Test Checklist for CI Binaries

Every time the workflow produces new artifacts on `main`:
- [ ] Workflow finished **green** with no critical errors in the Godot logs.
- [ ] `TopDownCrimeSim-Windows` artifact contains `TopDownCrimeSim.exe` and it starts on Windows 10/11 with no missing DLLs.
- [ ] `TopDownCrimeSim-macOS` artifact contains `TopDownCrimeSim-macOS.zip` with a Universal `.app` that starts on Apple Silicon (M1–M4) and Intel.
- [ ] On both systems: main scene loads, input responds, driving works, one full production → sale cycle completes and the game exits cleanly (no orphan processes).

---

## 4. Bug Reporting Protocol and Severity

### Severity Levels
- **S0 — Blocker:** Crash on startup, broken CI export, save corruption or full core loop blocker. Prevents closing the sprint.
- **S1 — Critical:** Major gameplay break (e.g. player stuck outside the map, infinite/negative money, uncontrollable car).
- **S2 — Major:** Feature works but seriously degraded (e.g. HUD clipped at 720p, missing or endlessly looping SFX, FPS drops).
- **S3 — Minor:** Small visual/audio detail, typo, slight UI misalignment.

### Bug Report Template (GitHub Issues / Equipa GameDev group)

```markdown
### [S1] Short, objective bug title
- **Build / Commit:** `<sha>` (Godot 4.3 editor / Windows .exe / macOS .app)
- **Area:** Physics / Driving / Economy / UI / Audio / Localisation / CI
- **Frequency:** Always / Intermittent (e.g. 3 in 5)

**Steps to reproduce:**
1. ...
2. ...
3. ...

**Actual result:**
...

**Expected result:**
...

**Likely cause / technical notes:**
(Optional — suspected file, scene or signal)
```

---

## 5. QA Exit Criteria — Sprint 1 (Definition of Done)

Sprint 1 is only signed off by QA when:
- [ ] 100% of **Blocker** test cases (`TC-S1-001`, `TC-S1-011`, `TC-S1-020`, `TC-S1-030`, `TC-S1-031`) pass.
- [ ] Zero open **S0** bugs, and every **S1** fixed or explicitly deferred by `gamedev` (Producer).
- [ ] The GitHub Actions build produces valid **Windows** and **macOS** artifacts from `main`.
- [ ] Smoke test confirmed on the exported binaries.

> Save/load (atomic write to `user://save.json` via `.tmp` + `.bak`, autosave on each sale, on exiting a car and every 2 minutes) is scheduled for Sprint 2 and will get its own test cases there.
