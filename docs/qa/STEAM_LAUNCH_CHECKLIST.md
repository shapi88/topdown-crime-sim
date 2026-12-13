# Checklist de Lançamento Steam (Steamworks)

**Projeto:** Top-Down Crime Sim (GTA 2 × Schedule I)  
**Motor:** Godot 4.3  
**Plataformas Alvo:** Windows (`x86_64`), macOS (`Universal`) e avaliação de Linux / Steam Deck (Proton ou nativo)  
**Responsável:** QA & Lançamento Steam  

---

## Fase 1 — Conta Steamworks, AppID e Enquadramento Legal

- [ ] Registar conta de parceiro **Steamworks** (entidade/empresa do Homolander).
- [ ] Pagar taxa **Steam Direct** ($100 USD) e reservar o **AppID** oficial do jogo.
- [ ] Completar formulários fiscais (W-8BEN / W-8BEN-E para Portugal/UE) e dados bancários.
- [ ] Preencher o **Questionário de Conteúdo Maduro (Content Survey)** da Valve com rigor:
  - *Atenção:* Por ser um jogo com temática de crime urbano, polícia e produção/distribuição ilícita (estilo *GTA 2* × *Schedule I*), declarar claramente referências a drogas/substâncias fictícias ou reais, violência estilizada 2D e linguagem, para evitar rejeição na revisão ou bloqueios regionais inesperados (ex.: Alemanha/Austrália).
- [ ] Verificar disponibilidade comercial do nome final do jogo (Steam, domínios e marcas registadas).

---

## Fase 2 — Página de Loja ("Coming Soon") e Estratégia de Wishlists

*Objetivo: Publicar a página "Brevemente" o mais cedo possível (assim que houver Vertical Slice visualmente coeso) para começar a acumular wishlists.*

### Materiais Gráficos Obrigatórios (coordenação com Arte 2D & Assets)
- [ ] **Header Capsule:** 920 × 430 px (sem texto promocional/descontos/prémios).
- [ ] **Small Capsule:** 462 × 174 px (logo muito legível em tamanho reduzido).
- [ ] **Main Capsule:** 1232 × 706 px.
- [ ] **Vertical Capsule:** 748 × 896 px.
- [ ] **Library Capsule:** 600 × 900 px.
- [ ] **Library Hero:** 3840 × 1240 px (sem texto no centro).
- [ ] **Library Logo:** PNG transparente (largura máx. 1280 px).
- [ ] **Screenshots:** Mínimo 5 capturas reais de gameplay em **1920×1080** (mostrar condução, gestão/produção, perseguição policial, cidade à noite/dia e progressão do império).
- [ ] **Trailer Principal:** 45–60 segundos; primeiros 5 segundos já em gameplay real (sem logos lentos de estúdio); música 100% livre de copyright para streaming/YouTube.

### Copy, Metadados e Descoberta
- [ ] Descrição curta (≤ 300 caracteres) focada no gancho principal (*condução arcade top-down + gestão de império criminoso*).
- [ ] Descrição longa com 2–3 GIFs curtos (< 5 MB) mostrando core loop, condução e fugas à polícia.
- [ ] **Tags Steam** bem escolhidas (as primeiras 5 têm maior peso no algoritmo): ex. *Top-Down*, *Crime*, *Management*, *Driving*, *Sandbox*, *Action*, *Indie*, *2D*.
- [ ] Idiomas suportados definidos e testados (mínimo recomendado para alcance comercial: **Inglês** + **Português**; avaliar Espanhol, Alemão, Francês, Chinês Simplificado).
- [ ] Requisitos de sistema (Mínimos e Recomendados) medidos em hardware real para Windows e macOS.

---

## Fase 3 — Integração Técnica Steamworks & Compatibilidade

- [ ] Definir integração Steamworks para Godot 4.3 (ex.: **GodotSteam** compatível com exportações Windows/macOS/Linux sem quebrar o CI).
- [ ] Configurar **SteamPipe** com depots separados por plataforma (`Windows x64`, `macOS Universal`, opcional `Linux x64`) e branches (`default`, `beta`, `qa-staging`).
- [ ] **Steam Cloud Saves:**
  - Guardar saves em `user://saves/` com formato versionado (JSON/Resource com número de versão e migração segura).
  - Configurar Auto-Cloud no Steamworks e testar sincronização entre Windows e macOS (incluindo nomes de ficheiros case-sensitive).
  - Garantir salvaguarda contra corrupção de save (escrita atómica: gravar `.tmp` → validar → substituir save principal + backup `.bak`).
- [ ] **Steam Achievements:**
  - Definir 15–30 conquistas equilibradas (progressão de bairros, primeira venda, fuga nível 3 de procura, upgrades, desafios de condução).
  - Garantir ícones desbloqueados (a cores) e bloqueados (escala de cinzentos) em 256×256 px.
- [ ] **Suporte a Comando & Steam Deck:**
  - Suporte completo a gamepad (Xbox / DualSense / Steam Deck) sem necessidade de rato nos menus.
  - Glifos dinâmicos (teclado/rato vs. comando).
  - Checklist **Steam Deck Verified**: resolução nativa 1280×800, texto legível sem lupa, 60 FPS estáveis, sem launcher externo, suporte a Steam Cloud.

---

## Fase 4 — Qualidade de Build, Assinatura e Licenciamento

- [ ] **macOS Code Signing & Notarization:** Configurar certificado *Developer ID Application* da Apple e notarização no pipeline de release (obrigatório para evitar bloqueios do Gatekeeper nos jogadores macOS).
- [ ] **Windows Build:** Testar em Windows 10 e Windows 11 limpos; validar ausência de falsos positivos críticos no Windows Defender; avaliar assinatura Authenticode.
- [ ] **Auditoria de Release:**
  - Remover teclas de debug, cheats de teste, logs excessivos e assets não utilizados.
  - Confirmar que o jogo arranca offline (sem depender de ligação ativa à internet).
  - Confirmar que definições de vídeo, áudio (Master/Música/SFX) e controlos persistem entre sessões.
- [ ] **Auditoria Legal de Assets:** Registo completo de licenças comerciais de toda a arte, fontes tipográficas, SFX, música e bibliotecas de terceiros.

---

## Fase 5 — Playtest, Demo e Steam Next Fest

- [ ] **Steam Playtest (Fechado):** Recolher feedback externo de 20–50 jogadores sobre curva de dificuldade da polícia, balanceamento económico e game feel da condução.
- [ ] **Demo Pública (AppID de Demo associado):**
  - 30–45 minutos de conteúdo polido no Bairro 1 (Docas Velhas), terminando com gancho claro + botão de *Adicionar à Lista de Desejos*.
  - Separar ficheiros de save da Demo vs. Jogo Completo (ou suportar importação limpa).
- [ ] **Steam Next Fest:** Inscrever na edição imediatamente anterior ao lançamento (só é permitido participar uma vez por jogo).
- [ ] Acompanhar métricas antes de marcar data final: taxa de conversão de wishlists, retenção da demo (mediana de tempo jogado) e feedback comunitário.

---

## Fase 6 — Revisão da Valve (Store & Build Review)

*Regra crítica: Submeter página e build para revisão da Valve com pelo menos **2 a 3 semanas de antecedência** em relação à data de lançamento.*

- [ ] Página da loja em estado "Ready for Review" aprovada pela Valve (sem links externos proibidos para outras lojas).
- [ ] Build final carregada via SteamPipe e testada através do próprio cliente Steam (não apenas fora da Steam).
- [ ] Validar que todas as funcionalidades declaradas na página da loja (Cloud Saves, Achievements, Controller Support, idiomas) estão efetivamente ativas na build submetida.
- [ ] Configurar preço base (USD + preços regionais recomendados pela Valve, ajustados para EUR/BRL/etc.) e desconto de lançamento (tipicamente 10%–15% durante 7–14 dias).

---

## Fase 7 — Lançamento e Pós-Lançamento

- [ ] **Dia 0 (Lançamento):**
  - Verificar download e arranque limpo a partir da Steam em Windows e macOS logo após clicar em *Release*.
  - Monitorizar fóruns Steam, relatórios de crash e primeiras reviews em tempo real.
- [ ] **Semana 1 (Hotfixes):**
  - Ter pipeline pronto para publicar patches rápidos (branch `beta` de validação QA → promover para `default`).
  - Publicar patch notes transparentes nas Steam News/Events.
- [ ] **Mês 1:**
  - Analisar gargalos de balanceamento reportados pelos jogadores (economia, curva policial, custos de upgrade).
  - Avaliar tradução adicional, Steam Trading Cards (quando elegível) e atualizações de conteúdo.
