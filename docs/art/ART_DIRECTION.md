# Direção Artística — Sprint 1 (Bairro 1: Docas Velhas)

Responsável: **Arte 2D & Assets**. Este documento é a referência visual única do MVP. Qualquer asset novo tem de respeitar estas regras.

## 1. Estilo e perspetiva

- **Top-down puro com leitura 2.5D**, inspirado em *GTA 2*: a câmara olha a direito para baixo; os edifícios mostram o telhado e apenas uma faixa de fachada virada a sul para dar volume.
- **Pixel art limpa**, contorno escuro de 1 px (`#101218`) em personagens, veículos e props; tiles de chão sem contorno.
- Tom: **noir industrial portuário** — asfalto frio, betão, ferrugem e contentores, cortado por luzes âmbar dos candeeiros e néon verde da economia "Schedule I" (produto, dinheiro, pontos de entrega).
- Legibilidade acima de detalhe: o jogador, polícia, carros e pontos interativos têm de se distinguir num ecrã de Steam Deck (1280×800) a 2× de zoom.

## 2. Escala e grelha

| Elemento | Tamanho | Notas |
| --- | --- | --- |
| Tile de mapa | **32×32 px** | `TileMapLayer` com `tile_size = Vector2i(32, 32)` |
| Personagem (a pé) | 32×32 por frame | Corpo ocupa ~14×18 px no centro |
| Carro ligeiro | **64×32** por frame | ~2 tiles de comprimento, 1 de largura |
| Ícone de HUD | 32×32 | Desenhado para escalar 1×, 2× ou 3× |
| Zoom de câmara recomendado | 2× (`Camera2D.zoom = Vector2(2, 2)`) | 3× em interiores |

## 3. Orientação dos sprites (importante para o Godot)

- **Todos os sprites de personagens e veículos estão virados para a DIREITA (+X).**
- Com `rotation = 0` o sprite aponta para +X; rodar o nó com `rotation = velocity.angle()` (ou `look_at`) dá a direção correta sem sprites extra.
- Frente do carro = luzes âmbar (direita); traseira = luzes vermelhas (esquerda).

## 4. Paleta oficial

| Grupo | Cores (hex) |
| --- | --- |
| Asfalto | `#1E2128` `#2A2E36` `#363B45` · marcas `#E8B838` (amarelo) `#DADEE4` (branco) |
| Betão / passeio | `#585D66` `#747A84` `#9298A2` · lancil `#3E424A` |
| Docas / madeira | `#563A26` `#7A5436` `#986C48` |
| Água do porto | `#122638` `#1A384E` `#36607C` |
| Telhados | `#30323A` `#444852` `#5C626E` |
| Ferrugem / tijolo | `#6C3628` `#944C36` `#B6684A` · `#5C2E2A` `#804038` |
| Teal industrial | `#1C4A58` `#2A6C7C` `#448E9E` |
| Néon produto/dinheiro | `#42E880` `#28A858` `#166236` |
| Âmbar (luz, procura) | `#FFC444` `#C27C1E` |
| Carmim (perigo, jogador) | `#E43A44` `#B02430` `#70141E` |
| Polícia | `#2E7CF6` `#1C2C4E` `#10182E` |
| Contorno / sombra | `#101218` · sombra `#0C0E14` a ~47% alfa |

Regra de cor: **verde = economia/produto**, **âmbar = luz e procura policial**, **vermelho = perigo/dano**, **azul = polícia**. Não usar estas cores fora desse significado.

## 5. Ficheiros do Sprint 1 (`game/assets/art/`)

| Ficheiro | Dimensões | Conteúdo |
| --- | --- | --- |
| `tiles/docas_velhas_tileset.png` | 256×128 (8×4 tiles) | Ver mapa abaixo |
| `sprites/player_topdown.png` | 128×32 (4 frames) | 0 parado · 1–2 andar · 3 a carregar caixa |
| `sprites/npc_client.png` | 64×32 (2 frames) | 0 parado · 1 a pedir/andar |
| `sprites/npc_police.png` | 64×32 (2 frames) | Patrulha (ciclo de 2 frames) |
| `vehicles/car_sedan_player.png` | 192×32 (3 frames) | 0 intacto · 1 danificado · 2 crítico (fumo/fogo) |
| `vehicles/car_police.png` | 128×32 (2 frames) | Sirene vermelha / azul (alternar a ~4 FPS) |
| `ui/hud_icons.png` | 160×32 (5 ícones) | 0 dinheiro · 1 produto · 2 estrela ativa · 3 estrela inativa · 4 telemóvel com notificação |

### Formato de entrega no Sprint 1: `.tres` em vez de `.png`

Para que o CI não dependa do passo de importação de PNG, cada asset do Sprint 1 está publicado como recurso `ImageTexture` nativo do Godot (`.tres` com a imagem RGBA8 embutida, sem mipmaps), com o mesmo nome e pasta da tabela acima. Exemplo: `preload("res://assets/art/vehicles/car_sedan_player.tres")` devolve uma `Texture2D` 192×32 pronta para `Sprite2D.texture` com `hframes = 3`. Os PNG originais entram depois como fonte editável, sem mudar dimensões nem coordenadas do atlas.

### Mapa do tileset (coordenadas de atlas `Vector2i(coluna, linha)`)

| Linha | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| **0 Estradas** | asfalto | estrada vertical | estrada horizontal | passadeira V | passadeira H | asfalto gasto/óleo | linha de estacionamento | tampa de esgoto |
| **1 Chão** | passeio | lancil N | lancil S | lancil O | lancil E | betão rachado | cais de madeira | água do porto |
| **2 Edifícios** | telhado betão | telhado chapa | telhado c/ AC | fachada tijolo | fachada c/ janelas | portão garagem (lab) | contentor ferrugem | contentor teal |
| **3 Props** | candeeiro | contentor lixo | caixotes | boca-de-incêndio | bancada de produção | ponto de entrega | barreira policial | árvore |

Colisões sugeridas: linha 2 inteira (edifícios/contentores) e água (7,1) bloqueiam; props da linha 3 têm fundo transparente e devem ir numa `TileMapLayer` de objetos por cima do chão, com colisão nos caixotes, contentor do lixo, boca-de-incêndio e barreira.

## 6. Importação no Godot 4.3

- **Filtro de textura: Nearest** (`Project Settings → Rendering → Textures → Default Texture Filter = Nearest`), senão a pixel art fica desfocada.
- Mipmaps desligados; compressão *Lossless*.
- Spritesheets: usar `Sprite2D` com `hframes` (ex.: jogador `hframes = 4`) ou `AnimatedSprite2D` com `SpriteFrames` cortadas a 32×32 / 64×32.
- Caminhos sempre em minúsculas e exatos (`res://assets/art/vehicles/car_police.png`), por causa do CI em Linux/macOS.

## 7. Ciclo dia/noite e iluminação (planeado)

- Base do mapa pensada para **noite**: usar `CanvasModulate` (~`#5A6488` à noite, branco de dia).
- Candeeiros, janelas âmbar, néon verde e sirenes recebem `PointLight2D` com texturas de gradiente suave (a entregar no Sprint 2).

## 8. Próximos entregáveis de arte

1. Sprint 2: animação de andar com 6 frames, NPCs variados (3 paletas), carrinha de entregas, texturas de luz 2D, marcas de pneu e partículas de fumo/explosão.
2. Sprint 3: interiores (laboratório e esconderijo), HUD completo (minimapa, telemóvel de clientes, menu de produção).
3. Pré-lançamento: arte da página Steam (header 920×430, main capsule 1232×706, small capsule 462×174, vertical 748×896, library 600×900 e hero 3840×1240).

> Estado: os PNG do Sprint 1 são **arte funcional de protótipo** (placeholder final-ish), suficientemente coerente para testar gameplay e ser substituída gradualmente sem mudar dimensões nem coordenadas do atlas.
