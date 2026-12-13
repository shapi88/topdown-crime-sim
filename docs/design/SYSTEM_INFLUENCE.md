# Sistema: Rede de Influência (Corrupção & Poder Político)

> **Versão:** 0.1 (Design — Fase 4, fora do Sprint 1)  
> **Responsável:** Game Designer & Narrativa  
> **Ligado a:** [`GDD_MVP.md`](./GDD_MVP.md) (Secção 9) · Sistema de Procura (Heat 0–100) · Economia · Facções  
> **Estado:** Aprovado pelo Homolander para a Fase 4. Não implementar antes do fecho do MVP.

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
| **1** | **Rua** | Fim do MVP (Dono das Docas) | 500 € / agente | 75 € / agente | −Heat, avisos de rusga | +2 / dia |
| **2** | **Câmara Municipal** | 3 agentes comprados + 25.000 € capital | 8.000 € / contacto | 600 € / contacto | Lavagem via negócios de fachada, −patrulhas por zona | +5 / dia |
| **3** | **Parlamento** | 2 contactos na Câmara + 1 fachada ativa + 150.000 € lavados | 60.000 € / deputado ou lobista | 4.000 € / contacto | Leis que alteram a economia, esquema de documentos falsos | +10 / dia |
| **4** | **Governo** | 3 leis aprovadas + Exposição < 40 | 400.000 € (ministro) | 25.000 € | Imunidade temporária, contratos viciados, operações contra rivais | +18 / dia |

> **Nota de escala:** 1 dia in-game = 8 min reais (GDD §2). Os valores pressupõem que, na Fase 4, o jogador fatura 5.000–20.000 €/dia nos bairros 2–4. Os números são alvos iniciais para afinar com o QA.

---

## 3. Detalhe por Nível

### 3.1 Nível 1 — Rua (Polícias de Patrulha)

**Fantasia:** "O agente Sousa olha para o lado quando passas."

| Ação | Custo | Efeito |
| --- | ---: | --- |
| Comprar agente de patrulha (até 5 por bairro) | 500 € + 75 €/dia | A patrulha dele ignora vendas a nível 0; o Heat ganho na sua rota é reduzido em **−30%** |
| Suborno de emergência (durante perseguição Nv. 1) | 200 € | Limpa o Nível 1 instantaneamente se o agente comprado estiver perto |
| Aviso de rusga | Incluído | Mensagem no telemóvel 60 s antes de uma rusga ao esconderijo; dá tempo para mudar o stock |

- **Ganho estimado:** −25 a −40% no Heat médio diário e quase zero confiscos por rusga.
- **Risco:** se um agente comprado for apanhado (evento de Exposição), passa a **testemunha** e aumenta o Heat base do bairro em +10 durante 3 dias.

### 3.2 Nível 2 — Câmara Municipal (Vereadores & Fiscais)

**Fantasia:** "A tua lavandaria tem licença, alvará e inspeções em dia."

| Contacto | Custo | Efeito |
| --- | ---: | --- |
| **Fiscal de Licenciamento** | 8.000 € + 600 €/dia | Permite abrir **negócios de fachada** sem inspeções aleatórias |
| **Vereador do Urbanismo** | 12.000 € + 900 €/dia | Escolhe 1 zona do bairro com **−40% de patrulhas** (obras, "reordenamento de trânsito") |
| **Vereador da Segurança** | 15.000 € + 1.100 €/dia | Atrasa as rusgas em +1 dia; reduz o Nível 3 de procura para 2 dentro do bairro |

**Negócios de Fachada (lavagem de dinheiro):**

| Fachada | Compra | Capacidade de Lavagem / dia | Taxa de "Limpeza" | Exposição extra |
| --- | ---: | ---: | :---: | :---: |
| Lavandaria "Espuma Fina" | 20.000 € | 3.000 € | 85% | +1/dia |
| Oficina "Chapa & Pintura" | 35.000 € | 6.000 € | 80% | +2/dia |
| Restaurante "Maré Alta" | 60.000 € | 12.000 € | 75% | +3/dia |

- O dinheiro sujo acima de **50.000 € não lavado** dá **+1 Exposição por cada 10.000 €** por dia ("estilo de vida suspeito").
- Dinheiro lavado é exigido para comprar contactos do Nível 3 e 4 (políticos não aceitam malas de notas).

### 3.3 Nível 3 — Parlamento (Deputados & Lobistas)

**Fantasia:** "Já não fugimos à lei. Escrevemos a lei."

| Contacto | Custo | Efeito |
| --- | ---: | --- |
| **Lobista** | 60.000 € + 4.000 €/dia | +25% de hipótese de aprovação de leis; desbloqueia o esquema de documentos |
| **Deputado da Bancada** | 90.000 € + 6.000 €/dia | Cada deputado dá 1 "voto" para aprovar leis |
| **Financiamento de Campanha** (evento eleitoral) | 50.000–200.000 € | Mantém os deputados no cargo após uma eleição |

**Leis Compráveis** (cada uma precisa de 2–3 votos e de um custo de aprovação):

| Lei | Custo de aprovação | Efeito no Jogo | Exposição ao aprovar |
| --- | ---: | --- | :---: |
| *Redução do Orçamento Policial* | 120.000 € | −20% de patrulhas em toda a cidade; Nível 3 chega 25% mais tarde | +15 |
| *Despenalização Parcial* | 150.000 € | Multa de detenção desce de 20% para 10%; confisco reduzido a 50% | +20 |
| *Benefício Fiscal Portuário* | 100.000 € | −25% no custo das matérias-primas compradas no Cais | +10 |
| *Lei das Concessões* | 180.000 € | Fachadas lavam +50% por dia | +18 |

**Esquema de Vistos & Documentos Falsos** (alto lucro, alto risco):
- **Requisito:** Lobista ativo + contacto num gabinete (evento de história).
- **Loop:** comprar "pacotes de documentação" (10.000 €) → processar via contacto (1 dia) → vender a redes de clientes empresariais por 25.000–40.000 €.
- **Risco:** cada lote dá **+8 Exposição** e tem **10% de hipótese** de despoletar uma investigação da Unidade Anticorrupção (UAC).
- **Restrição de conteúdo:** os documentos são vendidos a empresas de fachada, evasores fiscais e figuras do crime organizado (estilo "passaportes dourados"). **Nunca** envolvem a exploração ou o transporte de pessoas. Ver §6.

### 3.4 Nível 4 — Governo (Ministro Comprado)

**Fantasia:** "O ministro atende as tuas chamadas antes das do primeiro-ministro."

| Benefício | Custo de Uso | Cooldown | Efeito |
| --- | ---: | :---: | --- |
| **Imunidade Temporária** | 50.000 € | 3 dias | O Nível de Procura fica bloqueado em 0 durante 1 dia in-game (8 min reais) |
| **Contrato Público Viciado** | 30.000 € de "comissão" | 2 dias | Rende 120.000–200.000 € lavados (obras no porto, frotas, segurança privada) |
| **Operação contra Rival** | 80.000 € | 5 dias | A polícia faz uma rusga a um território de facção rival; o território fica disputável |
| **Arquivamento de Processo** | 100.000 € | 1 por campanha | Remove uma investigação ativa da UAC e −30 de Exposição |

- **Custo recorrente:** 25.000 €/dia. Atrasar 2 dias seguidos põe o ministro em **modo "Desconfiado"**.
- **Fim de jogo:** chegar ao Nível 4 com Exposição < 40 durante 7 dias desbloqueia o final **"O Estado Sou Eu"** (ver §5.3).

---

## 4. Sistemas de Equilíbrio

### 4.1 Exposição (0–100) — Medidor Global

A Exposição é o "Heat político" e soma-se ao Heat de rua do GDD. Mede quanto a imprensa, a UAC e a opinião pública sabem.

**Fontes de Exposição:**
- Custo base diário por contacto ativo (tabela §2).
- Leis aprovadas, lotes de documentos, contratos viciados (valores acima).
- Dinheiro sujo não lavado acima de 50.000 €.
- Detenções do jogador ou de corredores (+5 cada).
- Escândalos aleatórios (+10 a +25).

**Redução de Exposição:**
- Decaimento natural de **−3/dia** sem novas ações políticas.
- Doações a causas públicas (fachada de benfeitor): 10.000 € = −5.
- Comprar o silêncio de um jornalista: 15.000 € = −10 (mas risco de chantagem).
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
| Jornalista investiga a rede | **Subornar** (15.000 €, Exposição −10, Consciência 0) | **Intimidar** (Exposição −5, Consciência −15, risco de ela publicar tudo: +30) | **Dar-lhe uma pista sobre um rival** (Exposição −15, Consciência +5, facção rival hostil) |
| Contacto passou a informador | **Recuperá-lo** (3× custo) | **Entregá-lo à UAC** (Exposição −20, Lealdade da rede −15) | **Fazê-lo desaparecer da cidade** (bilhete só de ida + nova identidade; Consciência −10) |
| Rede rival de tráfico de pessoas descoberta (§6) | **Desmantelar** | **Denunciar à polícia** | **Ignorar** |
| Contrato viciado num hospital | **Aceitar** (+200.000 €, Consciência −25) | **Recusar** (Lealdade do ministro −10) | **Desviar só metade** (+100.000 €, Consciência −10) |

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
4. **Sem representação gráfica** de abuso ou violência contra vítimas. O tema é tratado por diálogo, documentos e consequências, nunca por gameplay explícito.
5. **O esquema de documentos falsos** é fraude administrativa e financeira (vistos de investimento, identidades para fuga ao fisco), nunca ligado à exploração de pessoas.
6. A corrupção e as figuras políticas são **ficcionais e satíricas** (cidade fictícia de Porto-Bruma). Sem partidos, políticos ou instituições reais.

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
