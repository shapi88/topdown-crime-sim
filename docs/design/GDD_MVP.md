# GDD MVP — *Cais Cinzento* (Top-Down Crime Sim)

> **Versão:** 0.1 (Sprint 1 — MVP Bairro 1)  
> **Responsável:** Game Designer & Narrativa  
> **Motor / Alvo:** Godot 4.3 (2D Top-Down) · Steam (Windows x86_64 & macOS Universal)  
> **Referências de Design:** *GTA 2* (condução arcade top-down, caos urbano, nível de procura, facções) × *Schedule I* (produção, embalagem, gestão de clientes, upgrades e expansão de império).

---

## 1. Visão Geral & Pilares de Design

**High Concept:** Começa sem nada num armazém húmido das Docas Velhas, fabrica e embala mercadoria clandestina, rasga o asfalto em fugas arcade vistas de cima para entregar pedidos sob pressão policial e transforma uma operação de sobrevivência num império criminoso.

### Pilares do MVP
1. **Condução & Fuga Visceral (*GTA 2*):** Entrar num carro, fazer drift numa esquina estreita e despistar uma patrulha tem de ser divertido nos primeiros 30 segundos.
2. **Loop Tátil de Produção & Lucro (*Schedule I*):** Produzir, embalar, negociar entregas e reinvestir cada Woke Coin em melhorias visíveis cria ritmo viciante.
3. **Risco vs. Recompensa Constante:** Rotas rápidas passam pela esquadra; produtos de maior margem geram mais *Heat*; transportar demasiado stock de uma vez multiplica o risco de confisco.
4. **Escopo Fechado para Steam:** Um único bairro denso e rejogável (**Docas Velhas**) que prova todo o ciclo do jogo antes de escalar para a cidade completa.

---

## 2. Core Loop do MVP (Bairro 1: Docas Velhas)

```text
[1. ABASTECER] ──► [2. PRODUZIR & EMBALAR] ──► [3. RECEBER PEDIDOS]
       ▲                                                │
       │                                                ▼
[6. REINVESTIR] ◄── [5. ESCAPAR / ARREFECER] ◄── [4. DISTRIBUIR NA RUA]
```

### Detalhe de Cada Etapa
1. **Abastecer:** Comprar matérias-primas e embalagens no **Fornecedor do Cais** (ou recolher caixotes de contrabando soltos no cais com risco policial).
2. **Produzir & Embalar (Esconderijo — Armazém 4B):**
   - **Estação de Produção:** Converte matéria-prima em produto bruto (temporizador curto; no Sprint 1 pode começar com interação direta + barra de progresso).
   - **Estação de Embalagem:** Embala lotes em doses prontas para venda (+30% de valor comercial e venda instantânea na rua).
3. **Receber Pedidos (Telemóvel / Pager no HUD):**
   - Clientes nas Docas Velhas enviam pedidos periódicos (produto, quantidade, oferta em WKC, ponto de encontro no minimapa e tempo limite).
   - O jogador aceita ou recusa (recusar demais reduz lealdade do cliente; aceitar sem cumprir gera penalização ligeira).
4. **Distribuir (A pé ou de Carro):**
   - Deslocação até ao ponto de entrega; interação rápida com o cliente (1–2s) para trocar mercadoria por dinheiro vivo.
   - Entregas à noite pagam **+20% de bónus de risco**, mas há mais patrulhas nas avenidas.
5. **Escapar & Gerir Procura:**
   - Transações vistas pela polícia, atropelamentos ou colisões com carros patrulha aumentam o **Nível de Procura (1–3)**.
   - Cortar linha de visão por becos estreitos ou regressar ao esconderijo (quando não perseguido de perto) arrefece o alerta.
6. **Reinvestir & Progredir:**
   - Comprar upgrades no Armazém 4B (velocidade de produção, capacidade da mochila/bagageira, veículo mais rápido, redução de *Heat*) e acumular capital/reputação para liquidar a dívida do prólogo e dominar as Docas Velhas.

### Ciclo Dia / Noite (MVP)
- **Duração:** 1 dia in-game = **8 minutos reais** (5 min Dia / 3 min Noite).
- **Dia:** Mais trânsito civil, visibilidade total, menos patrulhas nos becos, procura estável.
- **Noite:** Iluminação de faróis/néon, **+20% no valor das entregas**, patrulhas mais atentas nas avenidas principais, maior atividade dos rivais (*Os Ferrugem*).

---

## 3. Economia, Receitas & Curva de Progressão

> **Moeda:** Woke Coin (abreviatura `WKC`, escrita depois do valor: `150 WKC`). Moeda fictícia de Porto-Bruma; os valores mantêm-se.  
> **Alvo de Duração do MVP:** 30–45 minutos para ir de `150 WKC` iniciais até liquidar a dívida de `2.500 WKC` e desbloquear o estado "Dono das Docas".

### 3.1 Matérias-Primas & Consumíveis

| ID | Item | Custo (WKC) | Onde Obter | Uso |
| --- | --- | ---: | --- | --- |
| `mat_folha` | Sementes / Folha Bruta | 20 WKC | Fornecedor do Cais | Receita Tier 1 |
| `mat_solvente` | Solvente Industrial | 45 WKC | Fornecedor do Cais | Receita Tier 2 |
| `mat_cristal` | Reagente Portuário | 90 WKC | Sindicato do Cais (Rep. ≥ 20) | Receita Tier 3 |
| `mat_saco` | Pack de Embalagens (×5) | 15 WKC | Fornecedor do Cais | Embalar qualquer produto (3 WKC/un.) |

### 3.2 Tabela de Receitas & Produtos (MVP)

| ID | Produto | Tier | Ingredientes | Tempo Prod. | Preço Base (Granel) | Preço Embalado (+30%) | Margem Líquida (Embalado) | Heat por Venda | Desbloqueio |
| --- | --- | :---: | --- | :---: | ---: | ---: | ---: | :---: | --- |
| `prod_erva` | **Erva do Cais** | 1 | `1× mat_folha` | 8 s | 45 WKC | 60 WKC | **+37 WKC** | +5 | Início |
| `prod_ferrugem` | **Pó de Ferrugem** | 2 | `1× mat_folha` + `1× mat_solvente` | 14 s | 120 WKC | 155 WKC | **+87 WKC** | +12 | Upgrade Bancada Nv. 2 |
| `prod_gelo` | **Gelo de Porto** | 3 | `1× mat_solvente` + `1× mat_cristal` | 20 s | 240 WKC | 310 WKC | **+172 WKC** | +22 | Reputação Sindicato ≥ 20 |

*Nota para Sprint 1 (Protótipo Base):* Para acelerar o primeiro build jogável, o Engenheiro pode ativar apenas `prod_erva` na Estação 1 e manter os IDs de Tier 2/3 preparados na tabela de dados.

### 3.3 Upgrades do MVP (Armazém 4B & Logística)

| ID | Upgrade | Custo (WKC) | Efeito Mecânico |
| --- | --- | ---: | --- |
| `upg_mochila_1` | Mochila Reforçada | 250 WKC | Inventário a pé passa de 6 para 12 unidades |
| `upg_bancada_2` | Bancada Química Nv. 2 | 450 WKC | Desbloqueia *Pó de Ferrugem* e reduz tempo de produção em 25% |
| `upg_embalagem_2` | Seladora Rápida | 350 WKC | Embalagem instantânea em lotes de 5 doses |
| `upg_carro_furgao` | Carrinha "Baleia" (Comercial) | 800 WKC | Bagageira com 30 slots, maior resistência a colisões |
| `upg_carro_coupe` | Coupé "Faísca" (Desportivo) | 1.200 WKC | +35% velocidade máxima, drift ágil para fugas Nv. 2–3 |
| `upg_pintura` | Garagem de Chapa Fria | 900 WKC | Permite limpar Nível de Procura 1–2 no esconderijo por 150 WKC |
| `upg_corredor_1` | Corredor de Rua (NPC) | 1.500 WKC | Entrega automaticamente 1 lote de *Erva do Cais* a cada 60 s (fica com 20% de comissão) |

### 3.4 Curva de Progressão Esperada (Bairro 1)
- **Minutos 0–10 (Sobrevivência):** Começa com `150 WKC`, carro velho (Sedan "Sucata") e Armazém 4B. Faz 4–6 entregas de *Erva do Cais*, compra `upg_mochila_1`.
- **Minutos 10–25 (Escalada):** Desbloqueia `upg_bancada_2`, começa a vender *Pó de Ferrugem*, enfrenta as primeiras perseguições de Nível 1–2 e escolhe entre a Carrinha (volume) ou o Coupé (velocidade).
- **Minutos 25–45 (Domínio):** Atinge Reputação ≥ 20 com o Sindicato, vende *Gelo de Porto*, contrata o 1.º Corredor e liquida a dívida de `2.500 WKC` ao Tio Brito, concluindo o arco do MVP.

---

## 4. Sistema de Procura Policial (Wanted Level 1–3)

O sistema combina um medidor interno de **Heat (0–100)** com **3 Estrelas/Níveis de Procura** visíveis no HUD.

### 4.1 Gatilhos de Heat / Procura

| Ação do Jogador | Efeito Imediato |
| --- | --- |
| Venda à vista de um agente/carro patrulha | Sobe imediatamente para **Nível 1** (ou +35 Heat) |
| Colisão forte com carro da polícia | Sobe para **Nível 1** (mínimo) ou **+1 Nível** |
| Atropelar civil / condução destrutiva repetida | +20 Heat por incidente |
| Venda de *Pó de Ferrugem* / *Gelo de Porto* em zona vigiada | +12 / +22 Heat acumulado |
| Entrar em zona restrita (Esquadra / Cais Militarizado) | **Nível 2** imediato |

### 4.2 Comportamento por Nível

| Nível | Título | Resposta Policial | Velocidade / Agressividade | Tempo de Arrefecimento (fora de visão) |
| :---: | --- | --- | --- | :---: |
| **0** | Limpo | Patrulhas seguem rotas fixas, ignoram o jogador se não houver infração | Normal | — |
| **1** | **Suspeito** | 1 carro patrulha persegue com sirene ligada; tenta encostar o jogador | Moderada (85% vel. do Coupé) | **15 segundos** |
| **2** | **Procurado** | 2 carros patrulha ativos + 1 bloqueio ligeiro na Avenida da Esquadra | Alta (95% vel. do Coupé); tenta manobras PIT | **30 segundos** |
| **3** | **Operação Relâmpago** | 3 carros rápidos + bloqueios nas pontes/saídas das Docas Velhas | Muito Alta (105% vel. Sedan); perseguição coordenada | **45 segundos** (ou Garagem de Chapa Fria) |

### 4.3 Como Escapar & Penalização de Detenção
- **Linha de Visão (LoS):** Enquanto nenhum carro/agente tiver linha de visão direta para o jogador, o temporizador de arrefecimento conta em decrescente (ícone de estrelas a piscar no HUD).
- **Esconderijos & Becos:** Becos de 2 tiles de largura bloqueiam carros patrulha largos; entrar no Armazém 4B só é permitido fora de linha de visão.
- **Detenção ("PRESO"):** Acontece se o jogador ficar imobilizado (a pé ou carro parado) junto a um agente durante **3 segundos seguidos**.
  - **Penalização:** Confisco do stock transportado no inventário/bagageira (o stock guardado no Armazém 4B fica seguro) + multa de **20% do dinheiro em mão** (mínimo `100 WKC`, nunca deixa o saldo negativo) + respawn à porta da Esquadra das Docas.

---

## 5. Mundo, Facções & Narrativa

### 5.1 Cenário: Porto-Bruma — Bairro 1: Docas Velhas
**Porto-Bruma** é uma metrópole portuária húmida, cheia de néon gasto, gruas enferrujadas, armazéns de chapa e avenidas molhadas onde os faróis refletem no asfalto. **Docas Velhas** é a zona mais pobre e caótica da cidade: o lugar perfeito para começar sem dar nas vistas aos tubarões da Baixa.

### 5.2 Facções

| Facção | Território (MVP) | Papel no Gameplay | Relação Inicial |
| --- | --- | --- | --- |
| **Sindicato do Cais** | Cais Sul & Armazéns Portuários | Controla a entrada de reagentes e matérias-primas. Cumprir entregas rápidas para membros do Sindicato sobe reputação e desbloqueia `mat_cristal` (*Gelo de Porto*) e descontos de 15%. | Neutra (0) |
| **Os Ferrugem** | Bairro Operário Norte & Becos | Gangue de rua jovem e barulhento. Rival direto no MVP: se o jogador vender demasiado na zona norte sem reputação, aparecem motas/carros rivais para intimidar clientes ou tentar roubar entregas. | Desconfiada (-10) |
| **Polícia Portuária (PMP)** | Avenida da Esquadra & Pontes | Força de autoridade. Faz patrulhas previsíveis de dia e operações mais apertadas à noite. | Hostil em flagrante |
| **Cartel da Baixa** *(Pós-MVP)* | Centro Financeiro (Bairro 2) | Mencionado nos diálogos como o próximo patamar; envia um emissário no final do MVP. | Desconhecida |

### 5.3 Sinopse do Prólogo
**Vasco "Mãos-Limpas" Mendes**, ex-despachante aduaneiro, foi usado como bode expiatório quando um contentor de químicos desapareceu no Cais Sul. Sem emprego e com uma dívida de **2.500 WKC** ao agiota **Tio Brito**, Vasco recebe um ultimato de sete dias — e uma chave enferrujada do **Armazém 4B**, uma arrecadação abandonada com uma bancada improvisada e um velho sedan à porta. Se não conseguir pôr o produto na rua, fugir à PMP e afastar *Os Ferrugem*, vai acabar no fundo do estuário.

### 5.4 Personagens-Chave do MVP
- **Vasco Mendes (Protagonista):** Pragmático, sarcástico, conhece cada atalho das docas.
- **Tio Brito (Credor / Contacto Inicial):** Dono da tasca "Âncora Torta". Dá os primeiros contactos de clientes e cobra a dívida de `2.500 WKC`.
- **Mestre Rui (Sindicato do Cais):** Encarregado das gruas; vende matéria-prima sem fazer perguntas a quem paga a horas.
- **Rato (Líder local dos Ferrugem):** Jovem ambicioso que tenta cobrar "taxa de esquina" ao jogador a meio do MVP.

### 5.5 Missões de Onboarding (Arco do MVP)
1. **M1 — *Primeiro Lote*:** Ir ao Fornecedor do Cais, comprar `mat_folha` e `mat_saco`, produzir e embalar 3 doses de *Erva do Cais* no Armazém 4B.
2. **M2 — *Entrega Quente*:** Entrar no carro, aceitar 2 pedidos pelo telemóvel e entregá-los no Bairro Operário antes do tempo expirar.
3. **M3 — *Calor nas Costas*:** Uma entrega à noite é interrompida por uma patrulha (Nível 1 forçado). Despistar a polícia pelos becos e regressar ao Armazém 4B.
4. **M4 — *Dono do Cais*:** Comprar a Bancada Nv. 2, atingir Reputação 20 com o Sindicato e entregar `2.500 WKC` ao Tio Brito — desbloqueando o estatuto de **Dono das Docas** e o gancho narrativo para o Bairro 2.

---

## 6. Level Design — Bairro 1: Docas Velhas

### 6.1 Dimensões & Métricas Técnicas (Alinhamento Godot / Arte)
- **Escala Base:** `32 × 32 px` por tile.
- **Dimensão Protótipo Sprint 1:** `64 × 48 tiles` (`2048 × 1536 px`) — compacto o suficiente para ação imediata, expansível para `128 × 96` no Sprint 2.
- **Largura das Vias:**
  - **Avenida Principal:** `4 tiles` (128 px) — permite ultrapassagens, drift largo e bloqueios policiais.
  - **Ruas Secundárias:** `3 tiles` (96 px) — fluxo normal de trânsito.
  - **Becos / Atalhos:** `2 tiles` (64 px) — passagem apertada para carro compacto ou fuga a pé; bloqueia perseguições em grupo.
  - **Passeios:** `1 tile` (32 px) em torno dos quarteirões para circulação segura de peões/clientes.

### 6.2 Esquema Top-Down das Docas Velhas (Referência de Layout)

```text
                NORTE (Bairro Operário — Clientes & Os Ferrugem)
    +--------------------------------------------------------------------+
    | [Habitações] ==Rua Norte== [Praça] ==Beco== [Oficina] == [Tasca]   |
    |      ||                       ||               ||           ||     |
    |   (Beco 2t)                (Av. 4t)         (Rua 3t)     (Av. 4t)  |
    |      ||                       ||               ||           ||     |
    | [Armazém 4B] ==Rua Central== [Rotunda] === [ESQUADRA PMP] ===+     |
    | (ESCONDERIJO)                 ||           (Alto Risco!)     ||    |
    |      ||                       ||                             ||    |
    | [Contentores] ==Av. Cais== [Fornecedor] == [Gruas / Cais Sul]==    |
    +~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~+
                            ÁGUA / ESTUÁRIO (Limite Sul)
```

### 6.3 Pontos de Interesse (POIs)
1. **Armazém 4B (Oeste-Centro):** Esconderijo do jogador, Estação de Produção, Estação de Embalagem, cofre de stock e garagem de estacionamento. Tem 2 saídas (Rua Central + Beco Norte) para evitar emboscadas.
2. **Fornecedor do Cais (Sul-Centro):** Compra de matérias-primas; próximo do Armazém 4B para reduzir tempo morto no início.
3. **Bairro Operário & Praça (Norte):** 6–8 pontos fixos de entrega de clientes, ligados por becos que servem de rotas de fuga.
4. **Avenida da Esquadra (Este):** Via mais rápida entre o Sul e o Norte, mas com spawn e patrulha constante da PMP — decisão clássica de risco vs. velocidade.
5. **Tasca "Âncora Torta" (Nordeste):** Ponto de encontro com o Tio Brito para avançar missões e pagar a dívida.

---

## 7. Escopo MVP vs. Pós-MVP (Realismo para Steam)

| Funcionalidade | MVP (Sprint 1–2 / Demo Jogável) | Pós-MVP (Early Access / Lançamento Steam) |
| --- | --- | --- |
| **Mapa** | 1 Bairro (Docas Velhas) | 3–4 Bairros (Baixa, Zona Industrial, Subúrbios Ricos) |
| **Produtos** | 3 produtos (Tier 1–3) + Embalagem | Misturas personalizadas com efeitos nos clientes (tipo *Schedule I*) |
| **Veículos** | 3 veículos (Sedan, Carrinha, Coupé) + Carro Polícia | 12+ veículos, motas, dano visual por zonas, personalização |
| **Combate** | Atropelamento/colisão + fuga (foco condução) | Armas de fogo top-down estilo *GTA 2*, tiroteios entre facções |
| **Gestão** | 1 Esconderijo + 1 Corredor automático | Múltiplas propriedades, lavagem de dinheiro, rede de distribuidores |
| **Polícia** | Níveis 1–3 | Níveis 1–5 (SWAT, helicóptero com holofote) |
| **Áudio** | SFX core + 1 faixa ambiente/ação dinâmica | 3 estações de rádio nos carros com locutores satíricos |

---

## 8. Notas de Integração para a Equipa (Sprint 1)

- **@Engenheiro Godot & Física:**
  - Priorizar no protótipo base: movimento a pé (`CharacterBody2D`), entrar/sair do carro (`E`), condução arcade com derrapagem controlada, 1 estação funcional de produção/venda no Armazém 4B, contador de `WKC`, inventário simples e `WantedLevel` (0–3) ligado ao HUD.
  - Guardar dados de produtos/upgrades em `Resource` (`.tres`) ou JSON em `game/data/` usando os IDs da Secção 3 para facilitar o balanceamento.
- **@Arte 2D & Assets:**
  - Tile base `32×32 px`, estética industrial neo-noir tipo *GTA 2* (asfalto escuro, marcações amarelas/brancas, telhados com leve profundidade 2.5D, luzes quentes nos candeeiros).
  - Prioridade Sprint 1: tiles de estrada/passeio/parede/água, sprite do Vasco, Sedan "Sucata", Carro Patrulha PMP e ícones de HUD (`WKC`, estrela de procura, produto, telemóvel).
- **@Áudio & Banda Sonora:**
  - SFX prioritários: notificação de pedido (pager/telemóvel), caixa registadora/venda, motor/aceleração, derrapagem/colisão e sirene policial com efeito posicional 2D.
- **@QA & Lançamento Steam:**
  - Validar no Sprint 1 que o loop completo (comprar/produzir → conduzir → vender → subir dinheiro → testar procura policial) fecha sem bloqueios e exporta limpo em Windows x86_64 e macOS Universal.

---

## 9. Sistemas Pós-MVP (Documentos Ligados)

| Sistema | Fase | Documento | Resumo |
| --- | :---: | --- | --- |
| **Rede de Influência** (corrupção & poder político) | 4 | [`SYSTEM_INFLUENCE.md`](./SYSTEM_INFLUENCE.md) | 4 níveis (Rua → Câmara → Parlamento → Governo), medidor global de Exposição, Lealdade por contacto, escolhas morais e finais. O jogador nunca lucra com tráfico de pessoas. |
