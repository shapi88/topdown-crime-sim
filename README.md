# Top-Down Crime Sim

> **Docs v0.3 (2026-12-13):** all in-game names are now English (city Port Mizzle, district Old Docks; see `docs/narrative/STORY_BIBLE.md` §12). Sprint 2 design: [economy & market](docs/design/SYSTEM_ECONOMY_MARKET.md), [democracy](docs/design/SYSTEM_DEMOCRACY.md), [scope](docs/design/SPRINT2_SCOPE.md).

**Top-Down Crime Sim** is a 2D top-down crime and management game built in **Godot 4.3**, targeting **Steam** on **Windows** and **macOS**. It mixes the arcade top-down driving, urban chaos, wanted levels and factions of *GTA 2* with the production, packaging, distribution and empire-building loop of *Schedule I*. You start with nothing in a damp warehouse in **Old Docks**, the poorest and most chaotic district of the rainy, neon-lit port city of **Port Mizzle**, a city that has turned itself into a cartoon "theme park of virtue", full of mascots and parades. From there you produce and package product, race through streets and alleys to make deliveries under police pressure, and grow a small survival operation into a criminal empire paid in the city's fictional currency, the **Woke Coin** (`WKC`). Later districts such as Downtown are planned for after the MVP.

## Features and core loop

Most of the features below are **designed** in the design documents. The Sprint 1 prototype implements the base loop (see [Project status](#project-status)).

**Core loop:** supply → produce & package → receive orders → distribute → escape / cool down → reinvest.

- **Produce and package:** buy seeds, soil, pots, grow lamps, baggies and chemicals from the Dock Supplier and the shops on Shop Row, grow and cook product in your safehouse, Warehouse 4B, and package it into doses.
- **Deliver:** customers send orders with a product, quantity, offer in WKC, meeting point and time limit. Prices follow supply and demand per zone. Deliver on foot or by car.
- **Heat and wanted level:** deals seen by police, collisions with patrol cars and reckless driving raise **Heat** (0–100), shown as a wanted level of 1–3 stars. Breaking line of sight in narrow alleys or returning to the safehouse cools the alert down. Getting arrested costs your carried stock and a fine.
- **Arcade driving:** GTA 2-style top-down driving with acceleration, braking and reverse, speed-dependent steering, handbrake drifts with tyre marks, and collisions that damage the car (intact, damaged and critical visual states).
- **Day/night cycle:** one in-game day lasts 8 real minutes (5 minutes of day, 3 of night). Night deliveries pay a **+20% risk bonus**, but police patrols are more alert.
- **Upgrades and progression:** reinvest Woke Coin in upgrades such as a bigger backpack, a better workbench, faster packaging, a van or a sports coupé, a respray garage that clears wanted levels, and street runners. The goal of the MVP arc is to pay off a 2,500 WKC debt to Uncle Bertie Bonds within five in-game days.

**Planned for later phases (post-MVP):**

- **Influence Network:** after ruling the street, you buy people in power across four tiers: **Street** (patrol officers), **City Hall** (licensing inspectors and councillors), **Parliament** (MPs and lobbyists, laws that change the economy) and **Government** (a bought minister). Bought contacts need recurring payments to keep their **Loyalty**, and political activity raises a global **Exposure** meter. If Exposure gets out of control, the network can collapse in a chain reaction. **Moral choices** affect street reputation, public reputation and which of the **multiple endings** you reach.
- **Media Control:** once you have a political contact, you can buy journalists, from a local blog up to buying the media group "Beacon Group". Pay them in **money** or with a **promised post** that has a deadline. Bought outlets can **bury stories** to lower Exposure or publish scandals about rivals. A broken promise turns the journalist into a whistleblower, and incorruptible journalists investigate harder for every colleague you buy.
- **Democracy:** five fictional parties, a 100-seat Assembly, polls, elections and laws that change prices, police and shops. You can buy polls, airtime and votes.
- Some rival faction activity in the story is only referenced indirectly and stays off-screen.

## Project status

**Early development: Sprint 1 MVP (District 1: Old Docks).**

- **`main`** currently contains the design, art, audio and QA documentation, the Sprint 1 art and audio assets (`game/assets/`), the export presets and the CI workflow. It does **not** yet contain the Godot project itself (`game/project.godot`, scenes and scripts).
- The playable prototype (movement on foot, entering and driving cars, production station, sale point, HUD, wanted level, day/night cycle, pause menu and save/load) is on the branch [`feat/mvp-docas-velhas`](https://github.com/shapi88/topdown-crime-sim/tree/feat/mvp-docas-velhas).
- CI fixes (headless resource import, export template path and artifact checks) are on the branch [`ci/headless-import`](https://github.com/shapi88/topdown-crime-sim/tree/ci/headless-import).
- Neither branch has been merged into `main` yet.

## Download and play

Prebuilt executables are produced by the GitHub Actions workflow **"Build macOS & Windows Executables"** (`.github/workflows/build-executables.yml`):

1. Open the [Actions page](https://github.com/shapi88/topdown-crime-sim/actions) and select a successful run of **Build macOS & Windows Executables**.
2. At the bottom of the run page, under **Artifacts**, download **`TopDownCrimeSim-Windows`** or **`TopDownCrimeSim-macOS`**.
3. When published, builds will also be available on the [Releases](https://github.com/shapi88/topdown-crime-sim/releases) page. There are no releases yet.

> **Note:** the workflow only exports when `game/project.godot` exists, and that file is not on `main` yet. Until the prototype is merged, runs on `main` finish without producing artifacts.

GitHub serves each artifact as a zip file, so you need to unzip it first.

### Windows

1. Unzip the downloaded artifact, then unzip its contents if needed, to get **`TopDownCrimeSim.exe`** (64-bit).
2. Double-click `TopDownCrimeSim.exe`.
3. The build is not code-signed, so Windows SmartScreen may show "Windows protected your PC". Click **More info**, then **Run anyway**.

### macOS

1. Unzip the downloaded artifact to get **`TopDownCrimeSim-macOS.zip`**, then unzip that file to get the game's `.app`.
2. Move the `.app` to your **Applications** folder.
3. The app is not signed or notarised, so macOS Gatekeeper will block a normal double-click on first launch. Right-click (or Control-click) the app and choose **Open**, then confirm **Open**. Alternatively, try to open it, then go to **System Settings → Privacy & Security** and click **Open Anyway**.
4. The build is **universal** and runs on both Apple Silicon and Intel Macs.

## Build from source

**Requirements**

- [Godot 4.3](https://godotengine.org/download/archive/4.3-stable/) (**standard** build, not the .NET build)
- The matching **Godot 4.3 export templates** (in the editor: *Editor → Manage Export Templates → Download and Install*)
- Git

**Run in the editor**

```bash
git clone https://github.com/shapi88/topdown-crime-sim.git
cd topdown-crime-sim
# The playable prototype is on this branch until it is merged into main:
git checkout feat/mvp-docas-velhas
```

Open Godot 4.3, import `game/project.godot`, and press **Run** (F5).

**Export from the command line**

These are the same steps the CI uses (`godot` is the Godot 4.3 executable; its name depends on your install):

```bash
cd game

# Import resources first (needed on a fresh checkout)
godot --headless --import

mkdir -p ../builds/windows ../builds/macos

# Windows Desktop (x86_64)
godot --headless --export-release "Windows Desktop" "../builds/windows/TopDownCrimeSim.exe"

# macOS (universal)
godot --headless --export-release "macOS" "../builds/macos/TopDownCrimeSim-macOS.zip"
```

## Controls

Controls of the Sprint 1 prototype (defined in `game/scripts/autoload/game_state.gd`; the pause menu shows the same list):

| Action | Keyboard | Controller |
| --- | --- | --- |
| Move / steer | `WASD` / Arrow keys | Left stick / D-pad |
| Accelerate | `W` / Up arrow | `RT` / `A` |
| Brake / reverse | `S` / Down arrow | `LT` / `B` |
| Handbrake (drift) | `Space` | `RB` |
| Interact | `E` | `X` |
| Enter / exit car | `F` | `Y` |
| Reset car | `R` | `Select` |
| Quick save / quick load | `F5` / `F9` | — |
| Pause | `Esc` | `Start` |

## Repository structure

```text
.
├── .github/workflows/
│   └── build-executables.yml   # CI: exports Windows (.exe) and macOS (.zip/.app) builds
├── docs/
│   ├── WORKFLOW.md             # Team workflow and folder ownership
│   ├── design/                 # GDD (MVP), economy & market, democracy, Influence Network & Media Control, Sprint 2 scope
│   ├── art/                    # Art direction, plus tools to generate the Sprint 1 art
│   ├── audio/                  # Audio direction, plus the SFX generator
│   └── qa/                     # Sprint 1 test plan, Steam launch checklist
├── game/
│   ├── assets/
│   │   ├── art/                # Tileset, character/NPC sprites, vehicles, HUD icons
│   │   └── audio/              # Audio bus layout, SFX, licence notes
│   ├── scenes/                 # Godot scenes (.tscn): world, entities, interactables, UI (prototype branch only)
│   ├── scripts/                # GDScript (.gd) and autoloads (prototype branch only)
│   ├── project.godot           # Godot 4.3 project file (prototype branch only)
│   └── export_presets.cfg      # Export presets: Windows Desktop (x86_64), macOS (universal)
└── README.md
```

## Team and workflow

The project is developed by the **GameDev Team**:

- **gamedev**: Producer & Project Director (coordination, integration, reviews, repository management)
- **Game Designer & Narrative**: GDD, core loop, economy, districts, factions, story and missions (`docs/design/`)
- **Narrator**: story bible, city, quests and random events (`docs/narrative/`)
- **Godot Engineer & Physics**: Godot 4 project, 2D physics and driving, AI, production/inventory, saves and export (`game/project.godot`, `game/scenes/`, `game/scripts/`, `game/export_presets.cfg`)
- **2D Art & Assets**: art direction, tilesets, sprites, vehicles, HUD and Steam store art (`docs/art/`, `game/assets/art/`)
- **Audio & Soundtrack**: SFX, ambience, dynamic music/radio and audio buses (`docs/audio/`, `game/assets/audio/`)
- **QA & Steam Launch**: testing, balancing, Windows/macOS/Steam Deck compatibility and the Steamworks checklist (`docs/qa/`, `.github/workflows/`)

Each role works in its assigned folders. See [docs/WORKFLOW.md](docs/WORKFLOW.md) for the folder ownership rules and build requirements, and the rest of [docs/](docs/) for the design, art, audio and QA documents.
