# Plano de Testes — Sprint 1 (MVP: Bairro 1 — Docas Velhas)

**Projeto:** Top-Down Crime Sim (GTA 2 × Schedule I)  
**Motor:** Godot 4.3  
**Responsável:** QA & Lançamento Steam  
**Alvos de Build:** Windows Desktop (`x86_64`) e macOS (`Universal`)  

---

## 1. Objetivo do Sprint 1

Validar que o protótipo jogável do **Bairro 1 (Docas Velhas)** cumpre o mínimo viável de diversão, estabilidade e exportação multiplataforma, garantindo que:

1. O projeto abre e corre em **Godot 4.3** sem erros de script, nós partidos ou recursos em falta.
2. O loop base (*andar a pé → conduzir → produzir/vender → ver progresso no HUD*) funciona de ponta a ponta sem bloqueios.
3. O pipeline de CI (`.github/workflows/build-executables.yml`) gera executáveis funcionais para **Windows** e **macOS** a partir da branch `main`.

---

## 2. Critérios de Aceitação e Casos de Teste (MVP)

### 2.1 Arranque, Integridade do Projeto e Performance

| ID | Área | Caso de Teste | Critério de Aceitação | Prioridade |
| --- | --- | --- | --- | --- |
| `TC-S1-001` | Arranque | Abrir `game/project.godot` em Godot 4.3 e lançar a cena principal | Zero erros no Debugger/Output; zero caminhos `res://` quebrados (validado com case-sensitivity Linux). | Blocker |
| `TC-S1-002` | Performance | Jogar 5 minutos contínuos no Bairro 1 (a pé + carro) em 1920×1080 | Frame rate estável ≥ 60 FPS; sem spikes de frame time > 33 ms ao entrar/sair de veículos ou atualizar HUD. | Crítico |
| `TC-S1-003` | Resoluções | Testar janela em 1280×720, 1920×1080 e ecrã inteiro | HUD permanece legível, ancorado corretamente e sem cortes ou sobreposições. | Maior |

### 2.2 Movimento a Pé e Mapa (Docas Velhas)

| ID | Área | Caso de Teste | Critério de Aceitação | Prioridade |
| --- | --- | --- | --- | --- |
| `TC-S1-010` | Movimento | Deslocação em 8 direções (WASD / setas) | Velocidade diagonal normalizada (não anda ~41% mais rápido na diagonal); resposta imediata sem deslize involuntário. | Crítico |
| `TC-S1-011` | Colisões | Caminhar contra edifícios, passeios, obstáculos e limites do mapa | Jogador desliza suavemente nas paredes; impossível atravessar edifícios, sair do mapa ou ficar preso em cantos. | Blocker |
| `TC-S1-012` | Câmara | Seguir jogador a pé por ruas e esquinas | Câmara top-down suave, sem jitter em subpixels nem perda de visibilidade do jogador. | Maior |

### 2.3 Condução Arcade 2D (Game Feel GTA 2)

| ID | Área | Caso de Teste | Critério de Aceitação | Prioridade |
| --- | --- | --- | --- | --- |
| `TC-S1-020` | Entrar/Sair | Aproximar-se do carro, entrar, conduzir e sair (inclusive junto a paredes) | Transição limpa de controlo e câmara; ao sair junto a uma parede, o jogador nunca fica preso dentro da colisão do edifício ou do carro. | Blocker |
| `TC-S1-021` | Física Arcade | Acelerar, travar, marcha-atrás, virar a baixa/alta velocidade e fazer drift | Direção responsiva; drift controlável e divertido; carro não gira sobre o próprio eixo parado (salvo se intencional por design). | Crítico |
| `TC-S1-022` | Colisões | Colidir frontal e lateralmente contra edifícios em velocidade máxima | Sem tunelamento (atravessar paredes), sem vibração infinita da física e sem crash. | Crítico |

### 2.4 Core Loop Económico Mínimo (Schedule I)

| ID | Área | Caso de Teste | Critério de Aceitação | Prioridade |
| --- | --- | --- | --- | --- |
| `TC-S1-030` | Produção | Interagir com a estação de produção para gerar produto | Ciclo completo funciona; feedback visual/sonoro claro; produto entra no inventário/estado sem erros. | Blocker |
| `TC-S1-031` | Venda | Vender produto gerado no ponto de venda/cliente | Stock reduz na quantidade exata e dinheiro no HUD aumenta no valor definido no `GDD_MVP.md`. | Blocker |
| `TC-S1-032` | Edge Cases | Spammar tecla de interação (produção/venda) ou tentar vender com stock 0 | Sem duplicação de dinheiro/itens, sem valores negativos e sem erro de script. | Crítico |

### 2.5 Integração de Arte 2D, UI e Áudio

| ID | Área | Caso de Teste | Critério de Aceitação | Prioridade |
| --- | --- | --- | --- | --- |
| `TC-S1-040` | Arte 2D | Verificar sprites/tilesets 32×32 em `game/assets/art/` | Escala coerente entre jogador, carro e estradas; sem blur indesejado (filtro Nearest se pixel art) e sem transparências partidas. | Maior |
| `TC-S1-041` | Áudio | Verificar `AudioBus` e SFX (motor, colisão, venda, notificação, sirene) | Sons disparam no momento certo; sem clipping/distorção; ausência de erros de stream em falta; volume do motor para ao sair do carro. | Maior |
| `TC-S1-042` | Licenças | Confirmar origem dos assets em `docs/audio/` e `docs/art/` | Todos os ficheiros listados têm licença comercial limpa para distribuição na Steam. | Crítico |

---

## 3. Validação do Workflow CI de Executáveis (Windows e macOS)

### 3.1 Auditoria Técnica Atual (`.github/workflows/build-executables.yml` e `game/export_presets.cfg`)

Estado atual verificado no repositório:
- **Trigger:** `push` em `main` com alterações em `game/**` ou no próprio workflow, mais `workflow_dispatch` manual.
- **Container:** `barichello/godot-ci:4.3` em `ubuntu-latest`.
- **Presets definidos em `game/export_presets.cfg`:**
  - `Windows Desktop` (`x86_64`, `binary_format/embed_pck=true`) → `builds/windows/TopDownCrimeSim.exe`
  - `macOS` (`universal`, `codesign=0`, `notarization=0`) → `builds/macos/TopDownCrimeSim-macOS.zip`

### 3.2 Pontos de Atenção Identificados no CI (A Validar no Primeiro Build Real)

1. **Importação Headless de Recursos (Risco Alto):**  
   O workflow chama diretamente `godot --headless --verbose --export-release ...` sem um passo prévio de importação (`godot --headless --import`). Assim que `game/assets/art/` (PNG) e `game/assets/audio/` (WAV/OGG) existirem no repositório, o primeiro export num runner limpo (sem `.godot/imported/`) pode falhar ou omitir recursos se a importação prévia não correr.  
   - *Ação QA:* Assim que `game/project.godot` entrar em `main`, validar os logs do job `Export Godot 4 (Windows & macOS)`. Se houver falhas de importação, abrir PR para adicionar `godot --headless --import` antes dos exports.
2. **Validação de Artifacts Não Vazios:**  
   Atualmente o workflow faz upload da pasta `builds/windows/` e `builds/macos/` sem validar que os ficheiros `.exe` e `.zip` existem e têm tamanho > 0 bytes. Recomendado adicionar um step de verificação após o export.
3. **macOS Gatekeeper no MVP:**  
   Como `codesign/codesign=0` e `notarization/notarization=0`, os binários de Sprint 1 são válidos para testes internos (no macOS pode ser necessário remover quarentena via `xattr -cr TopDownCrimeSim.app` ou abrir com clique direito → *Abrir*). Assinatura Apple Developer e notarização entram na fase pré-Steam.
4. **Windows `.pck` embutido:**  
   `embed_pck=true` facilita a partilha de 1 único `.exe` durante os sprints. Para a Steam (SteamPipe), avaliar antes do lançamento manter `.pck` separado se os updates ficarem grandes, para otimizar patches diferenciais.

### 3.3 Checklist de Smoke Test aos Binários do CI

Sempre que o workflow gerar novos artifacts em `main`:
- [ ] Workflow concluiu com estado **verde** sem erros críticos nos logs do Godot.
- [ ] Artifact `TopDownCrimeSim-Windows` contém `TopDownCrimeSim.exe` e arranca no Windows 10/11 sem DLLs em falta.
- [ ] Artifact `TopDownCrimeSim-macOS` contém `TopDownCrimeSim-macOS.zip` com `.app` Universal que arranca em Apple Silicon (M1–M4) e Intel.
- [ ] Em ambos os sistemas: cena principal carrega, input responde, condução funciona, 1 ciclo produção→venda completa e o jogo fecha de forma limpa (sem processos órfãos).

---

## 4. Protocolo de Reporte de Bugs e Severidade

### Níveis de Severidade
- **S0 — Blocker:** Crash no arranque, export CI partido, corrupção de save ou bloqueio total do core loop. Impede fecho do sprint.
- **S1 — Crítico:** Quebra major de gameplay (ex.: jogador preso fora do mapa, dinheiro infinito/negativo, carro impossível de controlar).
- **S2 — Maior:** Funcionalidade funciona mas com degradação séria (ex.: HUD cortado em 720p, SFX ausente ou em loop infinito, quedas de FPS).
- **S3 — Menor:** Detalhe visual/sonoro pequeno, typo, desalinhamento ligeiro de UI.

### Template de Bug Report (GitHub Issues / Grupo Equipa GameDev)

```markdown
### [S1] Título curto e objetivo do bug
- **Build / Commit:** `<sha>` (Editor Godot 4.3 / Windows .exe / macOS .app)
- **Área:** Física / Condução / Economia / UI / Áudio / CI
- **Frequência:** Sempre / Intermitente (ex.: 3 em 5)

**Passos de Reprodução:**
1. ...
2. ...
3. ...

**Resultado Obtido:**
...

**Resultado Esperado:**
...

**Causa Provável / Notas Técnicas:**
(Opcional — ficheiro, cena ou sinal suspeito)
```

---

## 5. Critério de Saída de QA — Sprint 1 (Definition of Done)

O Sprint 1 só é dado como validado por QA quando:
- [ ] 100% dos casos de teste **Blocker** (`TC-S1-001`, `TC-S1-011`, `TC-S1-020`, `TC-S1-030`, `TC-S1-031`) passam.
- [ ] Zero bugs **S0** abertos e todos os **S1** corrigidos ou explicitamente adiados pelo `gamedev` (Produtor).
- [ ] Build automática do GitHub Actions gera artifacts válidos para **Windows** e **macOS** a partir de `main`.
- [ ] Smoke test confirmado nos binários exportados.
