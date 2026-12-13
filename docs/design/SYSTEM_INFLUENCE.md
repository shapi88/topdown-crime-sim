# Sistema: Rede de Influência (Corrupção & Poder Político)

> **Versão:** 0.1 (Design — Fase 4, fora do Sprint 1)  
> **Responsável:** Game Designer & Narrativa  
> **Ligado a:** [`GDD_MVP.md`](./GDD_MVP.md) (Secção 9) · Sistema de Procura (Heat 0–100) · Economia · Facções  
> **Estado:** Aprovado pelo Homolander para a Fase 4. Não implementar antes do fecho do MVP.  
> **v0.2:** Adicionado o subsistema Controlo dos Media (§8) e reforçadas as regras de conteúdo (§6) com as notas de QA.

---

## 1. Visão & Objetivo de Design

A **Rede de Influência** é o "segundo império" do jogador: depois de dominar a rua com produção e distribuição, Vasco passa a comprar **pessoas com poder**. O dinheiro sujo deixa de servir só para upgrades e passa a comprar **regras do jogo** (menos patrulhas, leis mais brandas, imunidade temporária).

**Pilares:**
1. **Dinheiro → Poder → Dinheiro:** cada nível converte capital em vantagens sistémicas que aceleram o loop principal.
2. **Poder tem custo contínuo:** políticos comprados exigem pagamentos recorrentes (Lealdade) e geram atenção (Exposição). Quanto mais alto, mais caro e mais frágil.
3. **Queda espetacular possível:** uma rede mal gerida colapsa em cadeia (escândalo → informador → rusga). Isto cria tensão de late-game, não só números a subir.
4. **Escolhas com peso:** decisões morais mudam reputação, facções disponíveis e o final.

---

## 2. Visão Geral dos 4 Níveis

| Nível | Nome | Desbloqueio | Investimento Inicial | Custo Recorrente (por dia in-game) | Ganho Principal | Exposição Base / Contacto |
| :---: | --- | --- | ---: | ---: | --- | :---: |
| **1** | **Rua** | Fim do MVP (Dono das Docas) | 500 WKC / agente | 75 WKC / agente | −Heat, avisos de rusga | +2 / dia |
| **2** | **Câmara Municipal** | 3 agentes comprados + 25.000 WKC capital | 8.000 WKC / contacto | 600 WKC / contacto | Lavagem via negócios de fachada, −patrulhas por zona | +5 / dia |
| **3** | **Parlamento** | 2 contactos na Câmara + 1 fachada ativa + 150.000 WKC lavados | 60.000 WKC / deputado ou lobista | 4.000 WKC / contacto | Leis que alteram a economia, esquema de documentos falsos | +10 / dia |
| **4** | **Governo** | 3 leis aprovadas + Exposição < 40 | 400.000 WKC (ministro) | 25.000 WKC | Imunidade temporária, contratos viciados, operações contra rivais | +18 / dia |

> **Nota de escala:** 1 dia in-game = 8 min reais (GDD §2). Os valores pressupõem que, na Fase 4, o jogador fatura 5.000–20.000 WKC/dia nos bairros 2–4. Os números são alvos iniciais para afinar com o QA.

---

## 3. Detalhe por Nível

### 3.1 Nível 1 — Rua (Polícias de Patrulha)

**Fantasia:** "O agente Sousa olha para o lado quando passas."

| Ação | Custo | Efeito |
| --- | ---: | --- |
| Comprar agente de patrulha (até 5 por bairro) | 500 WKC + 75 WKC/dia | A patrulha dele ignora vendas a nível 0; o Heat ganho na sua rota é reduzido em **−30%** |
| Suborno de emergência (durante perseguição Nv. 1) | 200 WKC | Limpa o Nível 1 instantaneamente se o agente comprado estiver perto |
| Aviso de rusga | Incluído | Mensagem no telemóvel 60 s antes de uma rusga ao esconderijo; dá tempo para mudar o stock |

- **Ganho estimado:** −25 a −40% no Heat médio diário e quase zero confiscos por rusga.
- **Risco:** se um agente comprado for apanhado (evento de Exposição), passa a **testemunha** e aumenta o Heat base do bairro em +10 durante 3 dias.

### 3.2 Nível 2 — Câmara Municipal (Vereadores & Fiscais)

**Fantasia:** "A tua lavandaria tem licença, alvará e inspeções em dia."

| Contacto | Custo | Efeito |
| --- | ---: | --- |
| **Fiscal de Licenciamento** | 8.000 WKC + 600 WKC/dia | Permite abrir **negócios de fachada** sem inspeções aleatórias |
| **Vereador do Urbanismo** | 12.000 WKC + 900 WKC/dia | Escolhe 1 zona do bairro com **−40% de patrulhas** (obras, "reordenamento de trânsito") |
| **Vereador da Segurança** | 15.000 WKC + 1.100 WKC/dia | Atrasa as rusgas em +1 dia; reduz o Nível 3 de procura para 2 dentro do bairro |

**Negócios de Fachada (lavagem de dinheiro):**

| Fachada | Compra | Capacidade de Lavagem / dia | Taxa de "Limpeza" | Exposição extra |
| --- | ---: | ---: | :---: | :---: |
| Lavandaria "Espuma Fina" | 20.000 WKC | 3.000 WKC | 85% | +1/dia |
| Oficina "Chapa & Pintura" | 35.000 WKC | 6.000 WKC | 80% | +2/dia |
| Restaurante "Maré Alta" | 60.000 WKC | 12.000 WKC | 75% | +3/dia |

- O dinheiro sujo acima de **50.000 WKC não lavado** dá **+1 Exposição por cada 10.000 WKC** por dia ("estilo de vida suspeito").
- Dinheiro lavado é exigido para comprar contactos do Nível 3 e 4 (políticos não aceitam malas de notas).

### 3.3 Nível 3 — Parlamento (Deputados & Lobistas)

**Fantasia:** "Já não fugimos à lei. Escrevemos a lei."

| Contacto | Custo | Efeito |
| --- | ---: | --- |
| **Lobista** | 60.000 WKC + 4.000 WKC/dia | +25% de hipótese de aprovação de leis; desbloqueia o esquema de documentos |
| **Deputado da Bancada** | 90.000 WKC + 6.000 WKC/dia | Cada deputado dá 1 "voto" para aprovar leis |
| **Financiamento de Campanha** (evento eleitoral) | 50.000–200.000 WKC | Mantém os deputados no cargo após uma eleição |

**Leis Compráveis** (cada uma precisa de 2–3 votos e de um custo de aprovação):

| Lei | Custo de aprovação | Efeito no Jogo | Exposição ao aprovar |
| --- | ---: | --- | :---: |
| *Redução do Orçamento Policial* | 120.000 WKC | −20% de patrulhas em toda a cidade; Nível 3 chega 25% mais tarde | +15 |
| *Despenalização Parcial* | 150.000 WKC | Multa de detenção desce de 20% para 10%; confisco reduzido a 50% | +20 |
| *Benefício Fiscal Portuário* | 100.000 WKC | −25% no custo das matérias-primas compradas no Cais | +10 |
| *Lei das Concessões* | 180.000 WKC | Fachadas lavam +50% por dia | +18 |

**Esquema de Vistos & Documentos Falsos** (alto lucro, alto risco):
- **Requisito:** Lobista ativo + contacto num gabinete (evento de história).
- **Loop:** comprar "pacotes de documentação" (10.000 WKC) → processar via contacto (1 dia) → vender a redes de clientes empresariais por 25.000–40.000 WKC.
- **Risco:** cada lote dá **+8 Exposição** e tem **10% de hipótese** de despoletar uma investigação da Unidade Anticorrupção (UAC).
- **Restrição de conteúdo:** os documentos são vendidos a empresas de fachada, evasores fiscais e figuras do crime organizado (estilo "passaportes dourados"). **Nunca** envolvem a exploração ou o transporte de pessoas. Ver §6.

### 3.4 Nível 4 — Governo (Ministro Comprado)

**Fantasia:** "O ministro atende as tuas chamadas antes das do primeiro-ministro."

| Benefício | Custo de Uso | Cooldown | Efeito |
| --- | ---: | :---: | --- |
| **Imunidade Temporária** | 50.000 WKC | 3 dias | O Nível de Procura fica bloqueado em 0 durante 1 dia in-game (8 min reais) |
| **Contrato Público Viciado** | 30.000 WKC de "comissão" | 2 dias | Rende 120.000–200.000 WKC lavados (obras no porto, frotas, segurança privada) |
| **Operação contra Rival** | 80.000 WKC | 5 dias | A polícia faz uma rusga a um território de facção rival; o território fica disputável |
| **Arquivamento de Processo** | 100.000 WKC | 1 por campanha | Remove uma investigação ativa da UAC e −30 de Exposição |

- **Custo recorrente:** 25.000 WKC/dia. Atrasar 2 dias seguidos põe o ministro em **modo "Desconfiado"**.
- **Fim de jogo:** chegar ao Nível 4 com Exposição < 40 durante 7 dias desbloqueia o final **"O Estado Sou Eu"** (ver §5.3).

---

## 4. Sistemas de Equilíbrio

### 4.1 Exposição (0–100) — Medidor Global

A Exposição é o "Heat político" e soma-se ao Heat de rua do GDD. Mede quanto a imprensa, a UAC e a opinião pública sabem.

**Fontes de Exposição:**
- Custo base diário por contacto ativo (tabela §2).
- Leis aprovadas, lotes de documentos, contratos viciados (valores acima).
- Dinheiro sujo não lavado acima de 50.000 WKC.
- Detenções do jogador ou de corredores (+5 cada).
- Escândalos aleatórios (+10 a +25).

**Redução de Exposição:**
- Decaimento natural de **−3/dia** sem novas ações políticas.
- Doações a causas públicas (fachada de benfeitor): 10.000 WKC = −5.
- Comprar o silêncio de um jornalista: 15.000 WKC = −10 (mas risco de chantagem).
- Sacrificar um contacto (entregá-lo à UAC): −20, mas perde-se o contacto e a Lealdade de toda a rede cai −15.

**Curva de Exposição & Consequências:**

| Exposição | Estado | Consequências |
| :---: | --- | --- |
| **0–19** | Invisível | Nenhuma |
| **20–39** | Rumores | Artigos no jornal da cidade; +10% de custo nos novos contactos |
| **40–59** | Investigação | A UAC abre um processo; 5%/dia de hipótese de um contacto do Nv. 1–2 ser detido; o Nível 4 fica bloqueado |
| **60–79** | Escândalo | 15%/dia de hipótese de perder um contacto do Nv. 2–3; leis aprovadas podem ser revogadas (1 por semana); Heat base +15 em todos os bairros |
| **80–100** | Colapso | Evento **"Operação Mãos Sujas"**: rusga a todas as fachadas, congelamento de 50% do dinheiro lavado e perda de todos os contactos com Lealdade < 50 |

**Curva-alvo por nível** (jogador competente, sem descontrolo):

| Nível | Exposição média esperada | Pico típico |
| :---: | :---: | :---: |
| 1 — Rua | 5–15 | 25 |
| 2 — Câmara | 15–30 | 40 |
| 3 — Parlamento | 30–50 | 65 |
| 4 — Governo | 40–60 (requer gestão ativa) | 80 |

A ideia é que **cada nível empurre o jogador para cima da curva**, obrigando-o a gastar em controlo de Exposição. No Nível 4 a tensão é constante.

### 4.2 Lealdade (0–100) — Por Contacto

Cada político ou agente tem a sua Lealdade, visível na **Agenda** (menu do telemóvel).

| Evento | Variação |
| --- | :---: |
| Pagamento recorrente em dia | +2 |
| Bónus/presente (10% do custo inicial) | +10 |
| Pagamento em falta (por dia) | −15 |
| Exposição ≥ 60 | −5/dia para todos |
| Outro contacto da rede foi detido | −10 |
| Ameaça/chantagem pelo jogador | +20 imediato, −2/dia permanente (medo, não lealdade) |

**Limiares:**
- **≥ 70 Leal:** benefícios a 100%; avisa o jogador de investigações.
- **40–69 Hesitante:** benefícios a 75%; pede aumentos (+20% do custo recorrente).
- **20–39 Desconfiado:** benefícios a 50%; 10%/dia de hipótese de exigir pagamento extra sob ameaça.
- **< 20 Informador:** passa a colaborar com a UAC. **+25 Exposição imediata**, e no dia seguinte há uma rusga a uma fachada ou ao esconderijo associado. O jogador pode tentar recuperá-lo com um pagamento de 3× o custo inicial, ou "cortar o laço" (escolha moral, §4.3).

### 4.3 Escolhas Morais

Cada escolha mexe em **Reputação de Rua**, **Reputação Pública** e no **Final** (contador interno de Consciência: −100 a +100).

| Situação | Opção A | Opção B | Opção C |
| --- | --- | --- | --- |
| Jornalista investiga a rede | **Subornar** (15.000 WKC, Exposição −10, Consciência 0) | **Intimidar** (Exposição −5, Consciência −15, risco de ela publicar tudo: +30) | **Dar-lhe uma pista sobre um rival** (Exposição −15, Consciência +5, facção rival hostil) |
| Contacto passou a informador | **Recuperá-lo** (3× custo) | **Entregá-lo à UAC** (Exposição −20, Lealdade da rede −15) | **Fazê-lo desaparecer da cidade** (bilhete só de ida + nova identidade; Consciência −10) |
| Rede rival de tráfico de pessoas descoberta (§6) | **Desmantelar** | **Denunciar à polícia** | **Ignorar** |
| Contrato viciado num hospital | **Aceitar** (+200.000 WKC, Consciência −25) | **Recusar** (Lealdade do ministro −10) | **Desviar só metade** (+100.000 WKC, Consciência −10) |

> **Nota de tom:** sem violência gráfica nestas escolhas. A consequência é sobretudo mecânica e narrativa (diálogos, jornal, final).

---

## 5. Integração com o Resto do Jogo

### 5.1 Ligação ao Sistema de Procura (GDD §4)
- **Heat diário efetivo** = Heat de rua × (1 − reduções da Rede) + (Exposição ÷ 10).
- Os níveis de procura continuam a ser 1–3 no MVP. Na Fase 4 sobem até 5 e a Rede de Influência é a principal forma de os conter.

### 5.2 Interface (para Arte 2D & Engenheiro)
- **App "Agenda" no telemóvel:** lista de contactos com retrato, nível, Lealdade (barra), próximo pagamento e botões *Pagar / Bónus / Pedir favor*.
- **Medidor de Exposição:** barra fina no HUD por baixo das estrelas de procura, só visível a partir do Nível 1 da Rede.
- **Jornal "Correio da Bruma":** ecrã de manchetes diário que comunica escândalos, leis aprovadas e eleições.

### 5.3 Finais (Influenciados pela Rede)
1. **"O Estado Sou Eu":** Nível 4, Exposição < 40 por 7 dias. Vasco governa a cidade a partir da sombra (Consciência ≤ 0).
2. **"Padrinho Benfeitor":** Nível 4 + Consciência ≥ 50 + rede de tráfico rival desmantelada. Vasco usa o poder para "limpar" a cidade à sua maneira.
3. **"Mãos Sujas":** Exposição chega a 100 com o Nível 3 ou 4 ativo. Vasco é julgado num mega-processo; epílogo na prisão ou em fuga.
4. **"Saída Limpa":** a qualquer momento após o Nível 2, o jogador pode vender a rede e fugir com o dinheiro lavado (pontuação baseada no total lavado).

### 5.4 Dados para o Engenheiro
Guardar em `game/data/influence/` como `Resource` (`.tres`) ou JSON:
- `contacts.json` (id, nível, custo inicial, custo diário, efeito, exposição/dia)
- `laws.json` (id, votos necessários, custo, efeito, exposição)
- `fronts.json` (id, custo, capacidade/dia, taxa de limpeza, exposição/dia)
- `moral_events.json` (id, gatilho, opções, efeitos)

**Autoload sugerido:** `InfluenceNetwork` com sinais `exposure_changed(value)`, `contact_loyalty_changed(id, value)`, `contact_turned_informant(id)`, `law_passed(id)`.

---

## 6. Restrições de Conteúdo (Steam & Classificação Etária)

Regras **obrigatórias** para todos os departamentos (narrativa, arte, áudio, código):

1. **O jogador nunca lucra com tráfico de pessoas.** Não existe produto, contrato, missão ou upgrade que lhe dê dinheiro com a exploração ou o transporte de pessoas.
2. **Tráfico de pessoas só existe como atividade da facção rival "Os Correntes"** (Bairro 3, pós-MVP), sempre apresentado como algo condenável.
3. **O jogador pode desmantelar ou ignorar essa rede:**
   - **Desmantelar** (arco de missões: investigar → sabotar → libertar e entregar provas): Reputação Pública +25, Consciência +30, a facção "Os Correntes" desaparece e é condição do final "Padrinho Benfeitor".
   - **Denunciar à polícia:** Reputação Pública +10, Consciência +15, mas expõe o jogador (+10 Exposição).
   - **Ignorar:** a facção cresce e controla mais território; Consciência −20; fecha o final "Padrinho Benfeitor".
4. **Sempre fora do ecrã.** O tráfico de pessoas é contado só por texto (relatórios, mensagens, manchetes do "Correio da Bruma", diálogos) e pelas consequências no mundo. **Não há vítimas jogáveis, não há vítimas como NPC interativo, não há cenas, cutscenes, sprites nem áudio que representem o ato ou o abuso.** O arco "Desmantelar" decorre em locais vazios (escritórios, armazéns de documentação) e termina com a entrega de provas, nunca com cenas de resgate explícitas.
5. **O esquema de documentos falsos é claramente fictício:** vistos de investimento, licenças e identidades da república fictícia de Porto-Bruma, com nomes, selos e formatos inventados. Nunca se usam documentos, instituições ou formatos reais, e o esquema é sempre fraude administrativa e financeira, nunca ligado à exploração de pessoas.
6. **Declaração de conteúdo:** o tema tem de ser declarado no questionário de conteúdo da Steam e considerado nas classificações PEGI/ESRB (a gerir pelo QA na checklist de lançamento).
7. A corrupção, as figuras políticas e os media são **ficcionais e satíricas** (cidade fictícia de Porto-Bruma). Sem partidos, políticos, jornalistas, meios de comunicação ou instituições reais.

---

## 7. Plano de Implementação (Fase 4)

| Etapa | Âmbito | Dependências |
| --- | --- | --- |
| 4.1 | Nível 1 (Rua) + medidor de Exposição + app Agenda | Sistema de Procura estável (MVP) |
| 4.2 | Nível 2 (Câmara) + negócios de fachada + dinheiro sujo vs. lavado | Bairro 2 (Baixa) |
| 4.3 | Nível 3 (Parlamento) + leis + esquema de documentos + eleições | Jornal "Correio da Bruma" |
| 4.4 | Nível 4 (Governo) + finais + escolhas morais completas | Arco narrativo da facção "Os Correntes" |

**Métricas de balanceamento para o QA:**
- Tempo médio para chegar ao Nível 4: **8–12 horas** de jogo.
- Percentagem de partidas que colapsam (Exposição 100) na primeira tentativa no Nível 3/4: alvo de **25–35%**. Deve ser possível, mas evitável.
- Custo recorrente total da rede no Nível 4: **40–60% da faturação diária**, para obrigar a escolhas.

---

## 8. Subsistema: Controlo dos Media

**Fantasia:** "Quem controla as manchetes controla a Exposição."

### 8.1 Requisito & Acesso
- Só fica disponível com **pelo menos 1 político comprado** (Nível 2 ou superior, ou seja, um contacto na Câmara Municipal). O político faz a ponte para os jornalistas; sem ele, não há contactos de media na Agenda.
- Cada jornalista comprado aparece na app **Agenda** com a sua própria Lealdade (regras de §4.2) e um indicador de prazo de promessa, se existir.

### 8.2 Formas de Suborno

| Forma | Custo inicial | Custo recorrente | Prazo | Vantagem | Risco |
| --- | --- | --- | --- | --- | --- |
| **Dinheiro** | Alto (tabela §8.3) | Sim, diário | Nenhum | Imediato e estável | Pesa no custo da rede; pagamento em falta baixa a Lealdade (−15/dia) |
| **Promessa de cargo** (assessoria, administração pública, cargo político) | 10–20% do custo em dinheiro | Nenhum até ao prazo | Sim (tabela §8.3) | Barata no início | Por cumprir no prazo = **Denunciante** (§8.5) |

**Cumprir uma promessa** exige ter o contacto político certo ativo no dia do prazo e pagar o **Custo de Nomeação** (o político "arranja" o cargo). Cumprida, o jornalista fica com Lealdade 80 e passa a custo recorrente reduzido (50% do valor em dinheiro).

### 8.3 Progressão por Nível de Media

| Nível | Meio | Requisito político | Suborno em dinheiro (inicial + diário) | Promessa de cargo: custo inicial / prazo / nomeação | Enterrar notícia | Publicar escândalo |
| :---: | --- | --- | --- | --- | --- | --- |
| **M1** | **Blogue local** "Bruma Sem Filtro" | 1 contacto Câmara | 3.000 WKC + 150 WKC/dia | 500 WKC / 5 dias / cargo de assessor municipal: 4.000 WKC | −5 Exposição (cooldown 1 dia) | Rival local: −10 Lealdade num contacto rival ou −5 reputação de facção |
| **M2** | **Jornal de bairro** "Correio da Bruma" | 1 contacto Câmara | 12.000 WKC + 600 WKC/dia | 2.000 WKC / 7 dias / cargo na junta: 15.000 WKC | −10 (cooldown 2 dias) | Vereador rival cai em 3 dias; facção perde 1 ponto de território |
| **M3** | **Rádio** "Rádio Estuário FM" | 1 deputado (Nível 3) | 45.000 WKC + 2.500 WKC/dia | 8.000 WKC / 10 dias / cargo em empresa pública: 60.000 WKC | −18 (cooldown 3 dias) | Revoga 1 lei de um rival ou anula 1 voto parlamentar inimigo |
| **M4** | **Canal de TV** "BrumaTV" | 2 deputados ou 1 lobista + 1 deputado | 150.000 WKC + 8.000 WKC/dia | 25.000 WKC / 14 dias / cargo de secretário de Estado: 200.000 WKC | −30 (cooldown 5 dias) | Derruba um político rival de qualquer nível; facção rival +Heat policial durante 3 dias |
| **M5 (Endgame)** | **Compra do Grupo de Media** "Grupo Farol" | Ministro comprado (Nível 4) | Compra única: 1.500.000 WKC + custos operacionais 20.000 WKC/dia | Não aplicável | **−3 Exposição/dia passiva** + "Enterrar" sem cooldown (máx. 1 por dia, −20) | Escândalos ilimitados (1 por dia); jornalistas incorruptíveis deixam de ter onde publicar dentro da cidade |

**Exposição gerada pelo próprio controlo dos media** (soma à base diária de §4.1):

| Nível | Exposição por contacto comprado | Exposição por escândalo publicado |
| :---: | :---: | :---: |
| M1 | +1/dia | +2 |
| M2 | +2/dia | +4 |
| M3 | +4/dia | +6 |
| M4 | +6/dia | +10 |
| M5 | +8/dia (compra visível ao público) | +5 |

> **Regra de design:** enterrar notícias tem de **compensar** quando bem usado (a redução por uso é sempre maior do que o custo diário em Exposição), mas os cooldowns impedem usá-lo como botão de "apagar tudo".

### 8.4 Jornalistas Incorruptíveis

- Cada bairro tem **1 jornalista incorruptível** (o primeiro é **Inês Valadares**, do "Correio da Bruma"). Não aceitam dinheiro nem promessas: a opção de suborno aparece bloqueada.
- **Fúria investigativa:** cada jornalista corrompido aumenta a força de investigação dos incorruptíveis.
  - Força = 1 + 0,5 × (n.º de jornalistas comprados).
  - Cada incorruptível ativo gera **+2 × Força** de Exposição por dia, e cada vez que o jogador usa "Enterrar notícia" há **10% × Força** de hipótese de ele publicar uma contra-reportagem (**+15 Exposição**, e a notícia enterrada volta).
- **Como lidar** (escolhas morais, Consciência como em §4.3):
  - **Dar-lhe uma história maior** sobre uma facção rival (por exemplo, a rede de "Os Correntes"): a Força desce 2 pontos durante 5 dias e a Consciência sobe +5.
  - **Desacreditar** com um escândalo fabricado num meio M3 ou superior: o jornalista fica neutralizado por 7 dias, a Consciência desce −15 e há 25% de hipótese de a manobra ser descoberta (+20 Exposição).
  - **Ignorar:** a pressão continua a crescer.
- Não há violência contra jornalistas no jogo: as opções são só de informação, descrédito e pressão económica.

### 8.5 Promessas Falhadas → Denunciante

- Se o prazo de uma promessa terminar sem nomeação, o jornalista passa a **Denunciante**:
  - **Exposição imediata:** M1 +10, M2 +18, M3 +30, M4 +45.
  - Publica uma reportagem sobre o político que fez a ponte (a Lealdade dele desce −25 e, com Exposição ≥ 60, esse político tem 50% de hipótese de ser detido).
  - Fica permanentemente bloqueado para suborno.
- **Aviso de prazo:** mensagem no telemóvel 2 dias antes e 1 dia antes do fim do prazo.
- **Adiar uma vez:** é possível pedir um adiamento de metade do prazo original, por 30% do Custo de Nomeação, com −10 de Lealdade.

### 8.6 Integração
- **HUD/UI:** separador **Media** na app Agenda, com os meios comprados, os cooldowns de "Enterrar/Publicar", os prazos das promessas (contagem decrescente a vermelho nas últimas 24 h) e a Força dos incorruptíveis.
- **Jornal diário:** as manchetes do "Correio da Bruma" (§5.2) mudam de tom consoante o jornal esteja comprado (manchetes favoráveis), neutro ou hostil.
- **Dados para o Engenheiro:** `game/data/influence/media_outlets.json` (id, nível, requisito, custos, cooldowns, efeitos) e `journalists.json` (id, meio, corruptível, prazo de promessa, custo de nomeação). Sinais sugeridos no autoload `InfluenceNetwork`: `story_buried(outlet_id, exposure_delta)`, `scandal_published(target_id)`, `promise_deadline_warning(journalist_id, days_left)`, `journalist_turned_whistleblower(journalist_id)`.
- **Finais:** possuir o "Grupo Farol" (M5) é uma condição alternativa do final "O Estado Sou Eu" (substitui o requisito de Exposição < 40 por "Exposição < 60 com o Grupo Farol").

### 8.7 Métricas de Balanceamento (QA)
- Primeiro jornalista comprado: por volta das **4–5 horas** de jogo (pouco depois do 1.º vereador).
- Compra do "Grupo Farol": **não antes das 12 horas**, e nunca é obrigatória para acabar o jogo.
- Pelo menos **1 em cada 3 promessas** deve sentir-se apertada no prazo quando o jogador tem 3 ou mais promessas ativas.
- Um jogador que corrompa 4 ou mais jornalistas sem gerir os incorruptíveis deve chegar à **Exposição 60** em menos de 5 dias in-game.
