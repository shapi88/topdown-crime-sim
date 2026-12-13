# Quests — Main Missions and Side Quests

> **Status:** v0 draft — pending Homolander review  
> **Owner:** Narrador (narrative) · **Date:** 2026-12-13  
> **Read with:** [GDD_MVP.md](../design/GDD_MVP.md) · [SYSTEM_INFLUENCE.md](../design/SYSTEM_INFLUENCE.md)
> **Language rule:** English text; proper names of places, factions and characters stay in Portuguese.
> **Scope rule:** MVP = Docas Velhas only. Everything else is marked **post-MVP**. All numbers are placeholders for the Game Designer to tune.

---

## 1. Format and rules

Every mission states **objective**, **location** (district and POI from GDD §6 / CITY.md), the **mechanics it uses** and the **reward in WKC and/or the effect on Heat and Exposure**. All numbers are placeholders for the Game Designer. Where a quest needs a new mechanic or changes a number it carries a **PROPOSAL — needs Game Designer approval** line.

Content rules for all quests: no human trafficking gameplay; Os Correntes content is text-only and off-screen; the player never profits from it; fake documents are fictional financial fraud; the satire targets institutions, hypocrisy, opportunism and bureaucracy and never identity groups.

---

## 2. MVP — Act 0 and Act 1: O Dealer (Docas Velhas only)

#### M0 — Sete Dias (prologue, non-playable text)
- **Scope:** MVP (Docas Velhas)
- **Giver:** Tio Brito
- **Location:** Taberna Crooked Anchor (north-east of Docas Velhas)
- **Objective:** Read the ultimatum, take the key to Armazém 4B and the Junker sedan. No gameplay beyond walking to the hideout.
- **Mechanics used:** Intro text; spawn at Warehouse 4B with 150 WKC and the Junker (GDD §3.4, §5.3).
- **Reward / effect (WKC, Heat, Exposure):** Starting 150 WKC. No Heat. No Exposure.
- **Story beat / consequence:** Introduces the 2,500 WKC debt and the 7-day ultimatum. Brito: "You'll sign nothing. You've already signed enough."

#### M1 — First Batch (GDD M1)
- **Scope:** MVP (Docas Velhas)
- **Giver:** Tio Brito (pager)
- **Location:** Fornecedor do Cais (south-centre) → Armazém 4B (west-centre)
- **Objective:** Buy 3× mat_folha and 1 packaging pack (mat_saco ×5); produce and package 3 doses of Dock Weed.
- **Mechanics used:** Restock → Produce → Package (GDD §2). Cost 3×20 + 15 = 75 WKC; 3 packaged doses ≈ 3×60 = 180 WKC of stock.
- **Reward / effect (WKC, Heat, Exposure):** No direct WKC; stock worth ≈ 180 WKC. Heat 0.
- **Story beat / consequence:** Mestre Rui sells "no questions, if the form is stamped". First sight of the AMEI banner on the dead crane.

#### M2 — Hot Delivery (GDD M2)
- **Scope:** MVP (Docas Velhas)
- **Giver:** Phone — first customers
- **Location:** Bairro Operário and Praça (north)
- **Objective:** Accept 2 orders and deliver them before the time limit.
- **Mechanics used:** Orders, time limit, customer loyalty (declining lowers loyalty), Heat if seen by police (GDD §2, §4.1).
- **Reward / effect (WKC, Heat, Exposure):** Order payouts (≈ 60–80 WKC per dose, placeholder). Sale seen by a patrol: +35 Heat / Level 1.
- **Story beat / consequence:** Customers speak in jargon ("I'm in a transition phase"). First Os Ferrugem tags; first AMEI poster.

#### M2b — Corner Tax (optional; from GDD character notes on Rato)
- **Scope:** MVP (Docas Velhas)
- **Giver:** Rato (Os Ferrugem)
- **Location:** Bairro Operário — north alleys
- **Objective:** Rato asks for a "corner tax" mid-MVP. Choose: pay, or refuse and keep delivering in the north.
- **Mechanics used:** Os Ferrugem relationship (starts −10, GDD §5.2); rival bikes/cars intimidate customers or steal deliveries if the player sells too much in the north without reputation.
- **Reward / effect (WKC, Heat, Exposure):** Pay: −100 WKC (placeholder), no interference for 1 in-game day. Refuse: no cost; Os Ferrugem interference on north deliveries until Syndicate reputation ≥ 10.
- **Story beat / consequence:** Rato's crew holds a Youth Grant ("Coletivo Ferrugem Criativa"); he invoices the tax with a receipt. Refusing escalates the faction's flavour text.
- **PROPOSAL — needs Game Designer approval:** Syndicate reputation ≥ 10 as a way out is a new threshold; the corner-tax amount and duration are placeholders.

#### M3 — Heat on Your Back (GDD M3)
- **Scope:** MVP (Docas Velhas)
- **Giver:** Auto-trigger on a night delivery
- **Location:** Night: Avenida da Estação → alleys → Armazém 4B
- **Objective:** A patrol interrupts a night delivery (forced Level 1). Lose them through the alleys and return to 4B.
- **Mechanics used:** Wanted Level 1: 1 patrol, 15 s cool-down out of line of sight; night +20% payout; alleys (2 tiles) block patrol cars; BUSTED after 3 s pinned (GDD §4).
- **Reward / effect (WKC, Heat, Exposure):** Success: Heat back to 0, delivery bonus (+20% night). Fail: stock confiscated, fine = 20% of cash (min 100 WKC), respawn at the PMP station.
- **Story beat / consequence:** Commissário Pires's voice on the radio: "Community policing — we listen before we arrest."

#### M4 — Dockmaster (GDD M4)
- **Scope:** MVP (Docas Velhas)
- **Giver:** Tio Brito
- **Location:** Armazém 4B (upgrade), Cais Sul (Syndicate), Taberna Crooked Anchor (payment)
- **Objective:** Buy Chem Workbench Lv. 2 (450 WKC), reach Dock Syndicate reputation ≥ 20 and hand 2,500 WKC to Tio Brito.
- **Mechanics used:** Upgrades, Syndicate reputation (undefined scale — see §7 C5), debt payment (GDD §3.4, §5.5).
- **Reward / effect (WKC, Heat, Exposure):** −2,500 WKC (debt) and −450 WKC (workbench). Unlocks Dockmaster status, Harbor Ice and the Exposure meter's first appearance (SYSTEM_INFLUENCE §2: Tier 1 unlocks at Dockmaster).
- **Story beat / consequence:** Brito tears up the IOU but keeps the pen. A Downtown Cartel courier appears at the tavern door.

#### M5 — O Envelope (MVP closing hook)
- **Scope:** MVP (Docas Velhas)
- **Giver:** Downtown Cartel courier
- **Location:** Taberna Crooked Anchor
- **Objective:** Open an envelope containing a Social Impact Certificate for the vanished container, signed by AMEI. End of demo; Add to Wishlist screen.
- **Mechanics used:** Narrative card only; sets a post-MVP flag (Baixa unlock).
- **Reward / effect (WKC, Heat, Exposure):** No WKC. Heat 0. Exposure 0. Sets hook flag.
- **Story beat / consequence:** The container never vanished: it was "redeclared". Dr. Álvaro Sequeira's card: "We'd like to discuss a partnership."

## 3. MVP side quests (Docas Velhas only)

#### SQ-M1 — A Consultor da Meia-Noite
- **Scope:** MVP (Docas Velhas)
- **Giver:** Phone order from Dr. Gaspar Neves (AMEI manager)
- **Location:** Armazém 4B → Praça (night)
- **Objective:** Deliver a large batch of packaged Dock Weed to the Square at night before the time limit.
- **Mechanics used:** Orders with higher quantity, night bonus (+20%), patrols on avenues (GDD §2).
- **Reward / effect (WKC, Heat, Exposure):** Order payout with +20% night bonus plus a tip (placeholder 100 WKC). If seen by an officer: +35 Heat / Level 1.
- **Story beat / consequence:** Neves pays quickly and orders a receipt for "stakeholder engagement". He returns post-MVP as an AMEI contact.

#### SQ-M2 — A Cozinha da Dona Ilda
- **Scope:** MVP (Docas Velhas)
- **Giver:** Dona Ilda
- **Location:** Fornecedor do Cais → Praça
- **Objective:** Carry three sacks of rice and a gas bottle to the Cozinha Solidária before lunch. The licence for the cart has been "under review" for 14 months.
- **Mechanics used:** Timed delivery using the same drive-and-deliver system; customer loyalty (existing).
- **Reward / effect (WKC, Heat, Exposure):** No WKC (she cannot pay). Customer loyalty up in the Square (existing stat). Heat 0.
- **Story beat / consequence:** The sincere character. The game's proof that the satire is aimed at the system, not at helping.
- **PROPOSAL — needs Game Designer approval:** Non-product cargo (rice, gas bottle) in the order system; optional reward "Dona Ilda's tip": once per day, a warning that a PMP patrol is entering the Square.

#### SQ-M3 — Doze Carimbos
- **Scope:** MVP (Docas Velhas)
- **Giver:** Mestre Rui
- **Location:** Cais Sul (crane) → Garagem → Praça kiosk → Taberna
- **Objective:** Rui's crane is stopped by a compliance audit needing 12 stamps. Only 3 stamps can be done in Phase 1 (the other 9 are "Phase 2"). Collect them before the offices close at dusk.
- **Mechanics used:** Day/night cycle (5 min day / 3 min night); route planning; Syndicate reputation.
- **Reward / effect (WKC, Heat, Exposure):** +5 Syndicate reputation (placeholder) and 150 WKC (placeholder). Heat 0 unless driving recklessly.
- **Story beat / consequence:** Bureaucracy as a puzzle: stamping order matters, and the Square kiosk is closed at lunch.
- **PROPOSAL — needs Game Designer approval:** Quest items (stamps), and a small AMEI kiosk (Balcão Municipal de Proximidade) at the Square.

#### SQ-M4 — Dia da Polícia de Proximidade
- **Scope:** MVP (Docas Velhas)
- **Giver:** Event (RANDOM_EVENTS RE-02) / phone
- **Location:** Avenida da Estação, Esquadra da PMP
- **Objective:** The PMP stages a photo-op at noon. Deliver 3 orders to the north-east while patrols stand in front of cameras.
- **Mechanics used:** Patrol routes, Wanted Level, order time limits (GDD §4).
- **Reward / effect (WKC, Heat, Exposure):** Order payouts; low Heat during the window. If a patrol sees the sale: Level 1.
- **Story beat / consequence:** Commissário Pires hands out "Listening Certificates" to children; the cameras do not point at the avenue.
- **PROPOSAL — needs Game Designer approval:** Scripted temporary patrol reduction (event scheduler — see §6 P-04).

#### SQ-M5 — O Painel Participativo
- **Scope:** MVP (Docas Velhas)
- **Giver:** AMEI facilitator at the Square
- **Location:** Praça
- **Objective:** Attend a 3-minute consultation panel (talk to the facilitator, answer the questions with the "approved vocabulary").
- **Mechanics used:** Dialogue minigame (choose the correct jargon).
- **Reward / effect (WKC, Heat, Exposure):** Participation stipend (placeholder 40 WKC) and a "clearance sticker" flavour item. Heat +0; Exposure 0.
- **Story beat / consequence:** Everybody agrees; the bench will be teal. Results in 2031.
- **PROPOSAL — needs Game Designer approval:** Dialogue minigame, small WKC income source, sticker item.

## 4. Post-MVP — Act 2: O Fixer

#### A2-1 — Sousa Looks Away
- **Scope:** post-MVP (Phase 4.1)
- **Giver:** Tio Brito
- **Location:** Taberna Crooked Anchor / Avenida da Estação patrol route
- **Objective:** Meet off-duty Agente Sousa and buy him (Tier 1).
- **Mechanics used:** Tier 1 Street (SYSTEM_INFLUENCE §3.1): 500 WKC + 75 WKC/day.
- **Reward / effect (WKC, Heat, Exposure):** Heat on his route −30%; emergency bribe 200 WKC clears Level 1 nearby; raid warning 60 s before a hideout raid. Exposure +2/day.
- **Story beat / consequence:** Sousa is a person, not a prop: he has tuition to pay. If caught, he becomes a witness (+10 Heat for 3 days).

#### A2-2 — A Carta do Doutor
- **Scope:** post-MVP (Phase 4.2)
- **Giver:** Dr. Álvaro Sequeira
- **Location:** Taberna Crooked Anchor → Avenida da Estação → Baixa (Sequeira & Associados)
- **Objective:** Accept the "partnership" invitation and travel to Baixa to hear the offer.
- **Mechanics used:** District travel; PMP checkpoint on the avenue; unlock of Tier 2 introductions (needs 3 officers + 25,000 WKC capital).
- **Reward / effect (WKC, Heat, Exposure):** Unlocks Baixa. Heat: possible Level 1 at the checkpoint. Exposure 0.
- **Story beat / consequence:** "We don't do crime. We do deliverables."

#### A2-3 — Licença para Lavar
- **Scope:** post-MVP (Phase 4.2)
- **Giver:** Dra. Matilde Carvalhais
- **Location:** Baixa — Câmara annex and the Espuma Fina laundromat
- **Objective:** Buy Licensing Inspector Sebastião Gouveia and open the Espuma Fina front.
- **Mechanics used:** Tier 2: Inspector 8,000 WKC + 600/day; Espuma Fina 20,000 WKC (3,000/day capacity, 85% clean, +1 Exposure/day) (SYSTEM_INFLUENCE §3.2).
- **Reward / effect (WKC, Heat, Exposure):** Laundering unlocked; no random inspections of fronts. Exposure +5/day (contact) +1/day (front).
- **Story beat / consequence:** The laundromat has a Virtue Seal framed in the window. The seal came before the washing machines.

#### A2-4 — Subvenção de Impacto
- **Scope:** post-MVP (Phase 4.2)
- **Giver:** Dra. Matilde Carvalhais
- **Location:** Baixa — Torre AMEI front desk / Espuma Fina
- **Objective:** Apply for an Impact Grant for the laundromat as a "community inclusion hub".
- **Mechanics used:** New: Grant Applications on front businesses.
- **Reward / effect (WKC, Heat, Exposure):** Placeholder: fee 2,000 WKC, 2 in-game days of processing, payout 6,000 WKC (laundered, clean), Exposure +3.
- **Story beat / consequence:** Matilde: "A product has customers. A grant has only applicants."
- **PROPOSAL — needs Game Designer approval:** New mechanic Grant Applications (§6 P-06); all numbers are placeholders.

#### A2-5 — Sem Filtro
- **Scope:** post-MVP (Phase 4.2)
- **Giver:** Dra. Matilde Carvalhais
- **Location:** Baixa — co-working above the coffee chain (Bruma Sem Filtro)
- **Objective:** Buy the blog (M1) and bury a first story.
- **Mechanics used:** Media tier M1: 3,000 WKC + 150/day; bury −5 Exposure (1-day cooldown); +1 Exposure/day (SYSTEM_INFLUENCE §8.3).
- **Reward / effect (WKC, Heat, Exposure):** Exposure −5 per use; recurring cost 150 WKC/day.
- **Story beat / consequence:** Duarte Salgueiro's views drop the moment the player pays him.

#### A2-6 — Obras de Requalificação
- **Scope:** post-MVP (Phase 4.2)
- **Giver:** Vereador Nuno Taveira
- **Location:** Docas Velhas — Avenida da Estação
- **Objective:** Buy the Urban Planning Councillor and choose Station Avenue as the "roadworks" zone.
- **Mechanics used:** Urban Planning Councillor: 12,000 WKC + 900/day; −40% patrols in one zone.
- **Reward / effect (WKC, Heat, Exposure):** Patrols −40% on Station Avenue; Exposure +5/day.
- **Story beat / consequence:** The roadworks are a single orange cone and a banner "Obras: Fase 1/11". The avenue is safer for crime and worse for everyone else.

#### A2-7 — Correio da Bruma
- **Scope:** post-MVP (Phase 4.2)
- **Giver:** Armando Quaresma
- **Location:** Baixa — Redacção do Correio da Bruma
- **Objective:** Buy the neighbourhood paper (M2); meet incorruptible journalist Inês Valadares.
- **Mechanics used:** Media M2: 12,000 WKC + 600/day; bury −10 (2-day cooldown); Exposure +2/day; incorruptible Strength 1 + 0.5×bought journalists (§8.4).
- **Reward / effect (WKC, Heat, Exposure):** Exposure −10 per bury; Inês generates +2×Strength Exposure per day.
- **Story beat / consequence:** Quaresma wants a "Cultural Advisor" post (promise-of-a-post option).

#### A2-8 — Contentores Redeclarados (Twist 1)
- **Scope:** post-MVP (Phase 4.2)
- **Giver:** Dra. Matilde Carvalhais
- **Location:** Baixa — Câmara archive (via Inspector Gouveia)
- **Objective:** Pay the Inspector to "request" the clearance file for the vanished container and read it. It proves AMEI's contractor redeclared the cargo as "Inclusive Import Credit" and reported it stolen for the insurance.
- **Mechanics used:** Tier 2 contact action; one-day processing (like the documents loop).
- **Reward / effect (WKC, Heat, Exposure):** 5,000 WKC (placeholder) fee. Unlocks AMEI storyline; Exposure +2.
- **Story beat / consequence:** Vasco's signature closes the loop. Cecília Montenegro-Lage's name is on the credit.

## 5. Post-MVP — Act 3: O Lobista and Act 4: O Estado

### Act 3
#### A3-1 — Parceiro de Engajamento Cívico
- **Scope:** post-MVP (Phase 4.3)
- **Giver:** Dr. Rodrigo Lobo-Tavares
- **Location:** Colina da Assembleia — Praça da Concórdia
- **Objective:** Hire the lobbyist (requires 2 City Hall contacts, 1 active front and 150,000 WKC laundered).
- **Mechanics used:** Tier 3 Lobbyist: 60,000 WKC + 4,000/day; +25% law-pass chance; unlocks documents scheme.
- **Reward / effect (WKC, Heat, Exposure):** +25% law-pass chance; Exposure +10/day.
- **Story beat / consequence:** "Never say lobbying. Say 'civic engagement'."

#### A3-2 — Lei do Cais Barato
- **Scope:** post-MVP (Phase 4.3)
- **Giver:** MP Lurdes Albuquerque
- **Location:** Palácio da Assembleia
- **Objective:** Buy MP Lurdes Albuquerque (90,000 WKC + 6,000/day) and pass the Harbor Tax Break (100,000 WKC, 2–3 votes).
- **Mechanics used:** Backbench MP, law votes (SYSTEM_INFLUENCE §3.3).
- **Reward / effect (WKC, Heat, Exposure):** −25% raw material cost at the Quay. Exposure +10 on passage (+10/day per contact).
- **Story beat / consequence:** Consequence: the Cooperativa Portuária cuts maintenance; the Docas Velhas crane fails later.

#### A3-3 — Orçamento da Polícia
- **Scope:** post-MVP (Phase 4.3)
- **Giver:** Lobbyist
- **Location:** Palácio da Assembleia
- **Objective:** Pass Police Budget Cut (120,000 WKC, votes needed).
- **Mechanics used:** Law system.
- **Reward / effect (WKC, Heat, Exposure):** −20% patrols city-wide; Level 3 arrives 25% later. Exposure +15.
- **Story beat / consequence:** A headline: "Patrols down, break-ins up". The newspaper tone depends on who owns it.

#### A3-4 — Passaporte Dourado
- **Scope:** post-MVP (Phase 4.3)
- **Giver:** Lobbyist + a contact in a government office
- **Location:** Colina da Assembleia and Baixa
- **Objective:** Run the fake-documents scheme for shell companies and tax dodgers: buy packages (10,000 WKC), process via the contact (1 day) and sell them (25,000–40,000 WKC).
- **Mechanics used:** Documents scheme (SYSTEM_INFLUENCE §3.3).
- **Reward / effect (WKC, Heat, Exposure):** +15,000 to +30,000 WKC net per batch; Exposure +8 per batch, 10% chance of an ACU investigation.
- **Story beat / consequence:** **Content rule:** invented documents, formats and seals only; clients are shell companies, tax dodgers and organised-crime figures. It is financial and administrative fraud. It never involves people, transport or exploitation of anyone.

#### A3-5 — As Correntes — Papelada
- **Scope:** post-MVP (Phase 4.4 arc, Cinzeira)
- **Giver:** Inês Valadares (tip) / Dra. Matilde
- **Location:** Cinzeira — empty offices and document warehouses
- **Objective:** Investigate Os Correntes through documents and messages (text only), sabotage their paperwork and hand the evidence to the authorities. Choose: **Dismantle**, **Report** or **Ignore**.
- **Mechanics used:** Moral choice per SYSTEM_INFLUENCE §4.3 and §6.
- **Reward / effect (WKC, Heat, Exposure):** **0 WKC — the player never profits.** Dismantle: Public Rep +25, Conscience +30, faction removed. Report: Public Rep +10, Conscience +15, Exposure +10. Ignore: faction grows, Conscience −20, Benefactor Godfather locked.
- **Story beat / consequence:** **Content rule:** off-screen, text only, no victims in-game, no scenes. The institutional joke: the certifier's seal on their front, not the crime.

#### A3-6 — Boa Noite, Porto-Bruma
- **Scope:** post-MVP (Phase 4.3)
- **Giver:** Zé Lopes / Marta Vilar-Sousa
- **Location:** Alto do Farol — Rádio Estuário FM and BrumaTV
- **Objective:** Buy radio (M3) and TV (M4) and use "Bury" and "Publish".
- **Mechanics used:** M3: 45,000 WKC + 2,500/day, bury −18; M4: 150,000 WKC + 8,000/day, bury −30 (SYSTEM_INFLUENCE §8.3).
- **Reward / effect (WKC, Heat, Exposure):** Exposure −18 / −30 per bury; Exposure +4/+6 per day per contact; scandals as weapons.
- **Story beat / consequence:** The anchor reads the prompter with a straight face.

#### A3-7 — O Problema da Inês
- **Scope:** post-MVP (Phase 4.3)
- **Giver:** Own network
- **Location:** Baixa / Alto do Farol
- **Objective:** Deal with Inês Valadares: give her a bigger story, discredit her, or ignore her.
- **Mechanics used:** Incorruptible journalist rules (SYSTEM_INFLUENCE §8.4).
- **Reward / effect (WKC, Heat, Exposure):** Bigger story: Strength −2 for 5 days, Conscience +5. Discredit: 7 days neutralised, Conscience −15, 25% chance of +20 Exposure. Ignore: pressure keeps growing.
- **Story beat / consequence:** No violence against journalists in the game; only information and economic pressure.

#### A3-8 — Época de Campanha
- **Scope:** post-MVP (Phase 4.3)
- **Giver:** Lobbyist
- **Location:** Colina da Assembleia
- **Objective:** Fund the MPs' campaigns so they keep their seats after the election.
- **Mechanics used:** Campaign Funding 50,000–200,000 WKC.
- **Reward / effect (WKC, Heat, Exposure):** MPs keep seats; Exposure +small (placeholder).
- **Story beat / consequence:** Election night: the same faces under new posters.

### Act 4
#### A4-1 — O Ministro Atende
- **Scope:** post-MVP (Phase 4.4)
- **Giver:** Lobbyist
- **Location:** Ministério da Coesão, Equidade e Narrativa
- **Objective:** Buy Minister Fernando Castelo-Branco (requires 3 laws passed and Exposure < 40).
- **Mechanics used:** Tier 4: 400,000 WKC upfront + 25,000/day.
- **Reward / effect (WKC, Heat, Exposure):** Unlocks Temporary Immunity (50,000 WKC), Rigged Contract, Operation Against a Rival, Case Dismissal. Exposure +18/day.
- **Story beat / consequence:** "The minister takes your calls before the prime minister's."

#### A4-2 — Cais Novo
- **Scope:** post-MVP (Phase 4.4)
- **Giver:** Minister
- **Location:** Cinzeira — Estaleiro Seco; later Docas Velhas quay
- **Objective:** Take the rigged harbour-works contract: pay 30,000 WKC commission and receive 120,000–200,000 WKC laundered.
- **Mechanics used:** Rigged Public Contract (2-day cooldown).
- **Reward / effect (WKC, Heat, Exposure):** +120,000 to +200,000 WKC laundered; Exposure per SYSTEM_INFLUENCE (rigged contracts add Exposure).
- **Story beat / consequence:** The quay is built cheap. Later RE-18 collapses part of it in Docas Velhas.

#### A4-3 — O Contrato do Hospital
- **Scope:** post-MVP (Phase 4.4)
- **Giver:** Minister
- **Location:** Colina da Assembleia
- **Objective:** A hospital contract is offered rigged: accept, refuse or skim half.
- **Mechanics used:** Moral choice (SYSTEM_INFLUENCE §4.3).
- **Reward / effect (WKC, Heat, Exposure):** Accept: +200,000 WKC, Conscience −25. Refuse: minister Loyalty −10. Half: +100,000 WKC, Conscience −10.
- **Story beat / consequence:** A headline about waiting times appears whatever you pick; the tone of the paper depends on who owns it.

#### A4-4 — Operação Contra o Rival
- **Scope:** post-MVP (Phase 4.4)
- **Giver:** Minister
- **Location:** Docas Velhas (Os Ferrugem) or Baixa (Downtown Cartel)
- **Objective:** Use the Operation Against a Rival option on Os Ferrugem or the Downtown Cartel.
- **Mechanics used:** 80,000 WKC; 5-day cooldown; target territory becomes contestable.
- **Reward / effect (WKC, Heat, Exposure):** Rival territory contestable; +Exposure (placeholder).
- **Story beat / consequence:** The PMP finally makes arrests: the first press release without a bias workshop in sight. **Os Correntes cannot be targeted for gain** (see content rule: the player never profits from that faction's territory).
- **PROPOSAL — needs Game Designer approval:** Rule that Os Correntes territory is excluded as a profit target.

#### A4-5 — Grupo Farol
- **Scope:** post-MVP (Phase 4.4)
- **Giver:** Leopoldo Farol-Mendonça
- **Location:** Alto do Farol — Torre Farol
- **Objective:** Buy the media group (requires a bought minister).
- **Mechanics used:** M5: 1,500,000 WKC + 20,000/day; −3 Exposure/day passive; Bury without cooldown (1 per day, −20); 1 scandal per day.
- **Reward / effect (WKC, Heat, Exposure):** −3 Exposure/day; alternative "I Am the State" condition (Exposure < 60).
- **Story beat / consequence:** Leopoldo sells his own newsroom with an Impact Report.

#### A4-6 — A Audiência
- **Scope:** post-MVP (Phase 4.4)
- **Giver:** Final scripted event
- **Location:** Colina da Assembleia — televised public hearing
- **Objective:** Face Cecília Montenegro-Lage on live TV and choose: expose her with the container file, replace her (patron of the Plano), or protect her.
- **Mechanics used:** Dialogue branching; Conscience and Exposure thresholds decide which options are available.
- **Reward / effect (WKC, Heat, Exposure):** Sets the final ending (STORY_BIBLE §7.2).
- **Story beat / consequence:** Non-violent climax; the weapon is the paperwork.

### Post-MVP side quests
#### SQ-P1 — Selo de Virtude, Edição Limitada
- **Scope:** post-MVP
- **Giver:** Dra. Matilde / Sónia Beirão
- **Location:** Baixa — Instituto Mar de Possibilidades
- **Objective:** Buy a Virtue Seal for a front business; discover that the same certifier stamped the Os Correntes front.
- **Mechanics used:** Fronts, Exposure, Os Correntes arc hook.
- **Reward / effect (WKC, Heat, Exposure):** Exposure −3 (placeholder) for the front; unlocks a clue for A3-5.
- **Story beat / consequence:** Satire of the certification industry: the seal is issued for a fee without inspection.
- **PROPOSAL — needs Game Designer approval:** Virtue Seal as a purchasable item (§6 P-07).

#### SQ-P2 — A Ciclovia Inclusiva
- **Scope:** post-MVP
- **Giver:** Vereador Nuno Taveira
- **Location:** Baixa → Docas Velhas
- **Objective:** Use the never-finished bike lane as a patrol-free route; cut the ribbon in the press.
- **Mechanics used:** Patrol density in one zone (Urban Planning Councillor).
- **Reward / effect (WKC, Heat, Exposure):** Patrols −40% in a zone for the quest; Exposure +2.
- **Story beat / consequence:** The lane ends at a wall. A photographer is present.

#### SQ-P3 — A Gala do Impacto
- **Scope:** post-MVP
- **Giver:** Eurico Valente-Prata
- **Location:** Quinta das Neblinas — Retiro Horizonte Plural
- **Objective:** Attend the foundation's gala as a donor.
- **Mechanics used:** Benefactor front donation: 10,000 WKC = −5 Exposure (SYSTEM_INFLUENCE §4.1).
- **Reward / effect (WKC, Heat, Exposure):** Exposure −5 per 10,000 WKC; Public Reputation up.
- **Story beat / consequence:** The gala costs more than the programme it raises money for.

#### SQ-P4 — O Post do Quaresma
- **Scope:** post-MVP
- **Giver:** Armando Quaresma
- **Location:** Baixa
- **Objective:** Promise Quaresma a cultural advisor post by the deadline.
- **Mechanics used:** Promise of a post (SYSTEM_INFLUENCE §8.2, §8.5).
- **Reward / effect (WKC, Heat, Exposure):** Success: journalist Loyalty 80, half-cost recurring. Fail: Whistleblower (+18 Exposure for M2).
- **Story beat / consequence:** The deadline countdown is the tension.

#### SQ-P5 — A Propina do Sousa
- **Scope:** post-MVP
- **Giver:** Agente Sousa
- **Location:** Docas Velhas
- **Objective:** Help Sousa when his daughter's school asks for "inclusion contributions".
- **Mechanics used:** Officer Loyalty (+10 for a gift worth 10% of the upfront cost).
- **Reward / effect (WKC, Heat, Exposure):** Loyalty +10 (cost 50 WKC); Exposure 0.
- **Story beat / consequence:** Even bribed cops have bills.

#### SQ-P6 — A Licença da Dona Ilda
- **Scope:** post-MVP
- **Giver:** Dona Ilda
- **Location:** Docas Velhas — Praça
- **Objective:** Use a bought inspector to finally release her licence.
- **Mechanics used:** Licensing Inspector favour.
- **Reward / effect (WKC, Heat, Exposure):** Exposure +1; Public Reputation up. Kitchen gets a permanent upgrade (art).
- **Story beat / consequence:** The corrupt favour does what the honest paperwork could not. Ambiguity, not a lecture.

## 6. Mechanic proposals — PROPOSAL, needs Game Designer approval

| # | Proposal | Why | Systems touched |
| --- | --- | --- | --- |
| P-01 | **MVP "Daily Headline" flavour screen (Correio da Bruma)** | Sets tone and shows consequences of what the player sells. No mechanical effect. | UI only |
| P-02 | **Non-product cargo in the order system (rice, gas, documents)** | Needed for SQ-M2 and several quests. | Orders |
| P-03 | **Quest items (stamps) and a small "Balcão Municipal de Proximidade" kiosk POI at the Square** | Needed for SQ-M3. | Inventory, level |
| P-04 | **City-event scheduler (temporary patrol density/price modifiers, once or twice per in-game day)** | Foundation for RANDOM_EVENTS; numbers placeholders. | Heat, economy |
| P-05 | **"Condição do Bairro" district meter (consequences of drugs)** | Selling higher tiers at volume worsens the district: demand up, prices down, more closed shutters, headline changes. | Economy, Heat, art |
| P-06 | **Grant Applications on front businesses (Subvenção de Impacto)** | Thematic income: fee → wait → payout; adds Exposure. | Fronts, Exposure |
| P-07 | **Virtue Seal (purchasable)** | Front gets 3 days without random inspection; ties to Os Correntes clue. | Fronts, Exposure |
| P-08 | **Public Consultation delay on laws** | Laws take +1 day unless fast-tracked for a fee. | Laws |
| P-09 | **"Dona Ilda's tip" (goodwill perk)** | Once-per-day PMP warning in the Square. | Heat |
| P-10 | **Participation stipend (small WKC for attending panels)** | Satirical income; tiny. | Economy |
| P-11 | **Soft-fail ending "O Estuário" card** | Non-graphic game-over for failing the debt/BUSTED loop. | Flow |
| P-12 | **Define Syndicate reputation scale and sources** | Today only the threshold (≥ 20) exists. | Economy |
| P-13 | **Define Public Reputation vs Street Reputation vs Conscience in HUD and data** | Used in §4.3 and §6 of SYSTEM_INFLUENCE, not in the GDD. | Influence |
| P-14 | **District Heat multipliers** | Qualitative profiles in CITY.md need numbers. | Heat |
| P-15 | **Regular-customer storylines (3 steps each) that reflect consequences** | Drugs have story consequences; ties to loyalty. | Orders |
| P-16 | **In-world Portuguese names for English-labelled entities: Taberna Âncora Torta, Sindicato das Docas, Polícia Marítima Portuária (PMP), Cartel da Baixa, Unidade Anticorrupção (ACU)** | Naming rule says proper names stay in Portuguese; GDD uses English for some. | Naming |

---

## 7. GDD / SYSTEM_INFLUENCE contradictions and gaps found (Narrador, v0)

| # | Topic | Finding |
| --- | --- | --- |
| C1 | Heat vs Wanted Level | GDD §4 defines Heat 0–100 and Levels 1–3, but there is no mapping from Heat values to levels. Triggers say "jumps straight to Level 1 (or +35 Heat)"; per-sale Heat (+5/+12/+22) accumulates with no threshold given. |
| C2 | Police speed baselines | Level 1–2 speeds are relative to the Coupé (85%, 95%); Level 3 is relative to the Sedan (105%). With a Coupé at +35% top speed, Level 1 (≈115% of Sedan) is faster than Level 3 (105%). |
| C3 | Ultimatum vs MVP length | Prologue gives 7 in-game days (56 real minutes at 8 min/day); MVP target is 30–45 min. It is unclear whether the 7 days is a hard fail or flavour. |
| C4 | Locations mentioned but not mapped | "Militarized Quay" (§4.1) and "bridges/exits of Docas Velhas" (§4.2, §5.2) do not appear in the §6 layout or POI list. |
| C5 | Syndicate reputation | Required ≥ 20 for Harbor Ice and M4, but no scale or source of gain/loss is defined. |
| C6 | Cold Body Shop vs Level 3 | §4.2 says Level 3 cool-down is "45 seconds (or Cold Body Shop)", but the upgrade only clears Level 1–2 (§3.3). |
| C7 | Naming rule vs usage | §5.1 says place and character names stay in Portuguese, yet "Crooked Anchor", "Dock Syndicate", "Harbor Police (PMP)" and "Downtown Cartel" are English, while README uses "Fornecedor do Cais" and "Armazém 4B". The PMP acronym is never expanded. |
| C8 | Correio da Bruma role | SYSTEM_INFLUENCE §5.2 treats it as the daily city headline screen (and Exposure "Rumours" at 20+ mentions the city paper), while §8 makes it a purchasable "neighbourhood newspaper" (M2) that needs a City Hall contact. Which paper reports Exposure before the player owns anything? |
| C9 | Tier 4 unlock vs Exposure | Tier 4 needs 3 laws and Exposure < 40; each law adds +10 to +20 Exposure, decay is −3/day and Tier 4 is locked at Exposure ≥ 40. The unlock window may be almost impossible without a long wait. |
| C10 | Os Correntes timing | SYSTEM_INFLUENCE §8.4 uses an Os Correntes story as the bigger-story option against the incorruptible journalist at M1–M2, but the faction arc is scheduled for Phase 4.4 (after Tier 3 and M3–M4). |
| C11 | Faction "District" labels | Os Correntes is in "District 3" (SYSTEM_INFLUENCE §6) while GDD post-MVP lists "Downtown, Industrial Zone, Rich Suburbs" without numbering them; Downtown Cartel is District 2. This bible assigns Baixa = D2, Cinzeira = D3. |
| C12 | Premise gap | The GDD and SYSTEM_INFLUENCE have no mechanic for NGOs, subsidies, quotas or Virtue Seals; the "wokismo industry" premise currently exists only as the currency name. See proposals P-06 and P-07. |
| C13 | Economy sanity | Net margin per packaged Dock Weed dose is +37 WKC; 2,500 WKC + 450 WKC workbench in 30–45 min needs order quantities well above 1 dose. Order sizes are not specified. |

> None of these are "fixed" in the narrative files. Missions use the GDD as written and flag the open points.
