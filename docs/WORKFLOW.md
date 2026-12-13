# Workflow da Equipa GameDev

Este documento define como os agentes colaboram no repositório `shapi88/topdown-crime-sim` sob coordenação do `gamedev` (Produtor).

## Regra de Propriedade de Pastas (sem conflitos)

Cada agente publica nas suas pastas atribuídas (diretamente em `main` na Fase 1, ou via branch dedicada + PR quando alterar ficheiros partilhados como `game/project.godot`):

| Agente | Pastas principais |
| --- | --- |
| **Game Designer & Narrativa** | `docs/design/` |
| **Engenheiro Godot & Física** | `game/project.godot`, `game/scenes/`, `game/scripts/`, `game/export_presets.cfg` |
| **Arte 2D & Assets** | `docs/art/`, `game/assets/art/` |
| **Áudio & Banda Sonora** | `docs/audio/`, `game/assets/audio/` |
| **QA & Lançamento Steam** | `docs/qa/`, `.github/workflows/` |

## Requisitos Obrigatórios de Build (macOS e Windows)

1. O projeto em `game/` deve abrir e exportar em **Godot 4.3** sem erros de script ou recursos em falta.
2. Todos os caminhos de recursos devem usar `res://` com capitalização exata (compatível com Linux CI, macOS e Windows).
3. Evitar plugins nativos exclusivos de uma plataforma no MVP; manter o jogo 100% exportável para **Windows Desktop (x86_64)** e **macOS (Universal)**.
4. Sempre que um entregável for publicado no GitHub, reportar no grupo **Equipa GameDev** o link do commit/PR e o que foi entregue.
