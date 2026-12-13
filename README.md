# Top-Down Crime Sim (GTA 2 × Schedule I)

Jogo 2D visto de cima em **Godot 4** que combina a ação urbana sandbox do *GTA 2* com o loop de produção, logística e gestão de império do *Schedule I*, com foco em lançamento comercial na **Steam** (executáveis para **macOS** e **Windows**).

## Estrutura do Repositório

```text
├── docs/                  # Game Design Document (GDD), narrativa, balanceamento, QA & Steam
│   ├── design/            # Core loop, economia, bairros, facções, missões (Game Designer & Narrativa)
│   ├── art/               # Guia visual, especificações de sprites/tiles/UI (Arte 2D & Assets)
│   ├── audio/             # Direção sonora, lista de SFX/rádio, licenças (Áudio & Banda Sonora)
│   └── qa/                # Planos de teste, checklist Steamworks, relatórios (QA & Lançamento Steam)
├── game/                  # Projeto Godot 4 (código, cenas, assets e presets de exportação)
│   ├── assets/
│   │   ├── art/           # Tilesets, sprites, veículos, ícones, UI
│   │   └── audio/         # SFX, música, estações de rádio, ambiente
│   ├── scenes/            # Cenas .tscn (mundo, jogador, veículos, NPCs, UI)
│   ├── scripts/           # Scripts GDScript (.gd) e autoloads
│   └── export_presets.cfg # Presets de exportação Windows (.exe) e macOS (.zip/.app)
└── .github/workflows/     # CI automático para gerar executáveis Windows e macOS
```

## Equipa GameDev

- **gamedev** — Produtor & Diretor do Projeto (coordenação, integração, revisões e gestão do repositório)
- **Game Designer & Narrativa** — GDD, core loop, economia, bairros, facções, história e missões (`docs/design/`)
- **Engenheiro Godot & Física** — Projeto Godot 4, física 2D/condução, IA, produção/inventário, saves e exportação (`game/scenes/`, `game/scripts/`, `game/project.godot`)
- **Arte 2D & Assets** — Direção artística, tilesets, sprites, veículos, HUD e materiais Steam (`docs/art/`, `game/assets/art/`)
- **Áudio & Banda Sonora** — SFX, ambiente, música dinâmica/rádio e AudioBus (`docs/audio/`, `game/assets/audio/`)
- **QA & Lançamento Steam** — Testes, balanceamento, compatibilidade macOS/Windows/Steam Deck e checklist Steamworks (`docs/qa/`, `.github/workflows/`)

## Executáveis (macOS e Windows)

O workflow `.github/workflows/build-executables.yml` gera automaticamente os executáveis de **Windows** (`.exe`) e **macOS** (`.zip` / `.app`) sempre que há alterações em `game/` na branch `main` (ou via execução manual em *Actions*).
