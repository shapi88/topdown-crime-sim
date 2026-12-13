# Direção Sonora — Top-Down Crime Sim (Sprint 1)

## 1. Identidade sonora

Cidade portuária suja e noturna, com o humor seco do GTA 2 e a tensão de "negócio clandestino" do Schedule I. SFX **arcade e legíveis** (o jogador tem de perceber o que aconteceu sem olhar), ambiente **denso mas discreto**, música **lo-fi / synth urbano / hip-hop instrumental** com rádios no carro.

Princípios:
1. **Feedback primeiro:** cada ação de gameplay (pedido, venda, colisão, polícia) tem um som curto e inconfundível.
2. **Nada se repete igual:** variação aleatória de pitch (±5–8%) e volume (±2 dB) em todos os SFX frequentes.
3. **A polícia manda na mistura:** sirenes e sinais de procura têm prioridade sobre música e ambiente (ducking).
4. **Licenciamento limpo:** só assets originais ou CC0/licença comercial documentada (ver `game/assets/audio/LICENSES.md`).

## 2. Arquitetura de AudioBus (Godot 4.3)

Ficheiro: `res://assets/audio/buses/default_bus_layout.tres`

```text
Master  (HardLimiter, teto -1 dB)
├── Music      (-6 dB)
│   └── Radio  (-4 dB, BandPass "rádio de carro" desligado por defeito)
├── SFX        (0 dB)
│   ├── Vehicles (-3 dB, Compressor)
│   └── Police   (-2 dB)
├── Ambience   (-10 dB)
└── UI         (-2 dB)
```

**Integração (Engenheiro Godot):** em `project.godot` definir
`audio/buses/default_bus_layout="res://assets/audio/buses/default_bus_layout.tres"`
ou, num autoload, `AudioServer.set_bus_layout(load("res://assets/audio/buses/default_bus_layout.tres"))`.
Os sliders de opções (Master/Música/SFX/Ambiente) devem usar `AudioServer.set_bus_volume_db()` com `linear_to_db()`.

## 3. Som posicional 2D

- SFX do mundo (motores, colisões, sirenes, passos) usam `AudioStreamPlayer2D`; UI e notificações do telemóvel usam `AudioStreamPlayer` (não posicional).
- Valores iniciais (escala 32×32 px por tile): `max_distance = 900`, `attenuation = 1.5`, `panning_strength = 1.0`.
- Sirene: `max_distance = 1600` para o jogador ouvir a polícia a chegar antes de a ver.
- Limitar vozes simultâneas: `max_polyphony = 4` em colisões; motores de NPCs só tocam dentro do ecrã + margem.

## 4. Variação anti-repetição

```gdscript
func play_varied(player: AudioStreamPlayer2D, pitch_range := 0.06, vol_range_db := 2.0) -> void:
    player.pitch_scale = randf_range(1.0 - pitch_range, 1.0 + pitch_range)
    player.volume_db = randf_range(-vol_range_db, 0.0)
    player.play()
```

Motor do carro: `pitch_scale = lerp(0.8, 2.2, velocidade / velocidade_max)` e `volume_db` sobe com o acelerador.

## 5. Lista de SFX do Sprint 1 (entregues)

| Evento | Ficheiro | Bus | Tipo | Notas |
| --- | --- | --- | --- | --- |
| Novo pedido de cliente (telemóvel) | `sfx/sfx_order_notify.tres` | UI | One-shot | Duplo chime B5→E6, 0,36 s |
| Venda concluída / dinheiro | `sfx/sfx_sale_cash.tres` | UI | One-shot | Clique + tilintar de caixa, 0,48 s |
| Motor do carro | `sfx/sfx_engine_loop.tres` | Vehicles | Loop | Idle 50 Hz, pitch via velocidade |
| Colisão de veículo | `sfx/sfx_car_collision.tres` | Vehicles | One-shot | Volume proporcional ao impacto |
| Sirene policial | `sfx/sfx_police_siren_loop.tres` | Police | Loop | Wail 640–1040 Hz, 1 s |

Todos são recursos `AudioStreamWAV` nativos (16-bit, 22 050 Hz, mono), carregáveis diretamente com `preload("res://assets/audio/sfx/<nome>.tres")`, sem passo de importação. Para regenerar ou afinar: `python3 docs/audio/tools/generate_sfx.py --out-dir game/assets/audio/sfx`.

## 6. Mistura dinâmica e procura policial

| Nível de procura | Música | Ambiente | Sirene |
| --- | --- | --- | --- |
| 0 | Rádio/zona normal | 100% | — |
| 1 | Rádio a -3 dB, camada de percussão tensa | 90% | Distante, ocasional |
| 2 | Faixa de perseguição substitui o rádio | 70% | 1–2 sirenes posicionais |
| 3 | Perseguição intensa, low-pass no rádio | 50% | Várias + helicóptero (Sprint futuro) |

Implementação prevista: um autoload `MusicDirector` que escuta o sinal de mudança de procura e faz crossfade entre stems (`AudioStreamSynchronized` / `AudioStreamInteractive` do Godot 4.3).

## 7. Roadmap de áudio

- **Sprint 2:** passos (betão/metal/água), porta do carro, derrapagem em loop, produção/embalagem, ambiente das Docas Velhas (dia/noite), botões de UI.
- **Sprint 3:** primeira estação de rádio (3–4 faixas originais + jingles), stems de perseguição para procura 1–3.
- **Pré-lançamento:** passe de mistura final, loudness alvo de -16 LUFS integrado, teste em Steam Deck e auscultadores.
