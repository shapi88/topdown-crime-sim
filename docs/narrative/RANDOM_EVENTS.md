# Random Events

> **Status:** v0 draft — pending Homolander review  
> **Owner:** Narrador (narrative) · **Date:** 2026-12-13  
> **Read with:** [GDD_MVP.md](../design/GDD_MVP.md) · [SYSTEM_INFLUENCE.md](../design/SYSTEM_INFLUENCE.md)
> **Language rule:** English text; proper names of places, factions and characters stay in Portuguese.
> **Scope rule:** MVP = Docas Velhas only. Everything else is marked **post-MVP**. All numbers are placeholders for the Game Designer to tune.

---

## 1. Overview

- **20 events**: 10 for the MVP (Docas Velhas) and 10 post-MVP.
- **Satire-linked events** (≥ 5 required): RE-01, RE-02, RE-03, RE-04, RE-05, RE-06, RE-07, RE-08, RE-09, RE-12, RE-13, RE-14, RE-15, RE-16, RE-18.
- Every event that touches numbers (patrols, prices, orders, Exposure, Loyalty) is a **PROPOSAL — needs Game Designer approval**; values are placeholders. Events that reuse an existing rule say so explicitly.
- Foundation needed for the MVP events: a small **city-event scheduler** (QUESTS §6 P-04) that applies temporary modifiers to patrols, prices and orders and shows a headline/banner.
- Content rules: Os Correntes content (RE-20) is text-only, off-screen and never profitable; no event mocks any group of people; events target institutions, bureaucracy, jargon and hypocrisy.

## 2. Event table

| ID | Name | Scope | Satire-linked |
| --- | --- | --- | :---: |
| RE-01 | Dia sem Carros Inclusivo | MVP | yes |
| RE-02 | Workshop Obrigatório | MVP | yes |
| RE-03 | Dia do Cheque da Juventude | MVP | yes |
| RE-04 | Inauguração da Ciclovia | MVP | yes |
| RE-05 | Formulário 27-B | MVP | yes |
| RE-06 | Painel de Debate na Praça | MVP | yes |
| RE-07 | Linha Verde da Consciência | MVP | yes |
| RE-08 | Apagão Artístico | MVP | yes |
| RE-09 | Obra Fantasma no Cais | MVP | yes |
| RE-10 | Auditor de Conformidade | MVP | no |
| RE-11 | Fuga de Informação (Memo) | post-MVP (Exposure) | no |
| RE-12 | Prémio Herói da Inclusão | post-MVP | yes |
| RE-13 | Auditoria de Selos | post-MVP | yes |
| RE-14 | Processo de Consulta Pública | post-MVP | yes |
| RE-15 | Semana da Rebranding | post-MVP | yes |
| RE-16 | Época de Campanha (cartazes) | post-MVP | yes |
| RE-17 | Informante a Hesitar | post-MVP | no |
| RE-18 | O Cais Novo Cede | post-MVP (consequence) | yes |
| RE-19 | Relatório de Saúde do Bairro | post-MVP (consequence of drugs) | no |
| RE-20 | Comunicado de Os Correntes (texto) | post-MVP (text only) | no |

---

## 3. Details

### RE-01 — Dia sem Carros Inclusivo
- **Scope:** MVP · **satire-linked**
- **Trigger:** Once per in-game week, daytime; 20% chance when the player is in Docas Velhas.
- **Effect on systems:** Station Avenue is closed to cars for one in-game day; PMP patrols reroute to Rua Central and the Roundabout; pedestrian orders in the Square rise.
- **Flavour line (in-game):** Banner: "Hoje a rua é de todos. Excepto dos carros. E das ambulâncias. Em estudo."
- **Notes / PROPOSAL:** PROPOSAL — patrol rerouting and order modifiers need the event scheduler (QUESTS §6 P-04). Placeholder: +15% orders at the Square, +25% patrols on Rua Central.

### RE-02 — Workshop Obrigatório
- **Scope:** MVP · **satire-linked**
- **Trigger:** Morning of a random in-game day (10% chance per day).
- **Effect on systems:** PMP patrols attend a bias workshop: 3 hours with half the patrol count. The player gets a quiet window; afterwards Comissário Pires holds a press conference and patrols return doubled for 1 hour.
- **Flavour line (in-game):** Poster: "A formação é o novo patrulhamento."
- **Notes / PROPOSAL:** PROPOSAL — needs Game Designer approval (patrol density modifier). Placeholder: −50% patrols for 90 s, +30% for the next 60 s.

### RE-03 — Dia do Cheque da Juventude
- **Scope:** MVP · **satire-linked**
- **Trigger:** When the player sells a lot in the north (Heat or order count above a threshold) or after a random timer.
- **Effect on systems:** Os Ferrugem receive a Youth Grant and flood the Bairro Operário with new bikes and a mural. Their interference on north deliveries rises for one in-game day, then falls when the grant "audit" arrives.
- **Flavour line (in-game):** Rato's receipt: "Subvenção: 12.000 WKC. Resultados: murais. Fase 1/3."
- **Notes / PROPOSAL:** PROPOSAL — extra Os Ferrugem spawns tied to the existing faction behaviour (GDD §5.2). Placeholder: +50% rival bikes for one in-game day.

### RE-04 — Inauguração da Ciclovia
- **Scope:** MVP · **satire-linked**
- **Trigger:** Random daytime event on Station Avenue (once per in-game day max).
- **Effect on systems:** A councillor cuts a ribbon on a 40 m bike lane that ends at a wall. Crowds and extra patrols near the PMP station; customers cluster in the Square.
- **Flavour line (in-game):** Councillor: "Esta ciclovia liga o nada ao coisa nenhuma, em segurança."
- **Notes / PROPOSAL:** PROPOSAL — crowd density and patrol modifiers; placeholder +20% civilians near the station.

### RE-05 — Formulário 27-B
- **Scope:** MVP · **satire-linked**
- **Trigger:** Random morning; 10% chance per day.
- **Effect on systems:** The Fornecedor do Cais closes for half a day because "Form 27-B has not been countersigned". Raw material price rises at the Syndicate in the meantime.
- **Flavour line (in-game):** Sign on the Supplier's door: "Reabrimos assim que o formulário reabrir."
- **Notes / PROPOSAL:** PROPOSAL — temporary raw-material price modifier. Placeholder +15% for 1 in-game day.

### RE-06 — Painel de Debate na Praça
- **Scope:** MVP · **satire-linked**
- **Trigger:** Random midday; once per in-game week.
- **Effect on systems:** A panel "Futuro das Docas" blocks the Square with chairs and a stage. Many witnesses: sales in the Square add extra Heat, but orders there increase; Dona Ilda's cart is pushed off to the side.
- **Flavour line (in-game):** Facilitator: "Vamos todos concordar em discordar, por escrito."
- **Notes / PROPOSAL:** PROPOSAL — witness Heat modifier on one POI; placeholder +10 Heat per sale in the Square, +25% orders.

### RE-07 — Linha Verde da Consciência
- **Scope:** MVP · **satire-linked**
- **Trigger:** Each time a sale is seen by a civilian (not an officer) in a crowded zone.
- **Effect on systems:** 5% chance a civilian calls the PMP tip line: Level 1 only if a patrol is within range; otherwise a small Heat bump.
- **Flavour line (in-game):** Poster: "Se vir algo, sinta algo, e diga algo."
- **Notes / PROPOSAL:** PROPOSAL — civilian witness check; placeholder 5% and +10 Heat.

### RE-08 — Apagão Artístico
- **Scope:** MVP · **satire-linked**
- **Trigger:** Random night; 10% chance.
- **Effect on systems:** The Câmara cuts street lighting to fund a "light-art installation". The district is darker; police see less far and patrols slow down; the player's lights show more.
- **Flavour line (in-game):** Banner: "Escuridão Criativa — Fase 2/9."
- **Notes / PROPOSAL:** PROPOSAL — vision radius and patrol speed modifiers; placeholder −30% police vision, −10% speed.

### RE-09 — Obra Fantasma no Cais
- **Scope:** MVP · **satire-linked**
- **Trigger:** Random event on a road with an AMEI banner.
- **Effect on systems:** A cone and a banner close the road for "requalification". No workers appear. The player has to re-route; alleys become more valuable.
- **Flavour line (in-game):** Banner: "Trabalhos em curso (a iniciar)."
- **Notes / PROPOSAL:** PROPOSAL — temporary road blocking; placeholder one road for 2 in-game days.

### RE-10 — Auditor de Conformidade
- **Scope:** MVP
- **Trigger:** Random morning near Armazém 4B; once per week.
- **Effect on systems:** An AMEI auditor visits the street with a clipboard. The player must not enter or leave 4B for 60 seconds, or stock is checked and the auditor writes a (comic) fine.
- **Flavour line (in-game):** Auditor: "Isto é uma auditoria de proximidade. Voltamos em 2031."
- **Notes / PROPOSAL:** PROPOSAL — placeholder fine 100 WKC or +10 Heat if caught carrying stock; interacts with hideout safety rules (GDD §4.3).

### RE-11 — Fuga de Informação (Memo)
- **Scope:** post-MVP (Exposure)
- **Trigger:** Exposure ≥ 20 (Rumours) with a bought contact; random scandal (+10 to +25) per SYSTEM_INFLUENCE §4.1.
- **Effect on systems:** The Correio da Bruma publishes a memo linking the player's contact to a front. Exposure rises. The player can bury the story with a bought outlet (cooldowns apply).
- **Flavour line (in-game):** Headline: "Nota interna sobre 'parceria estratégica' levanta questões."
- **Notes / PROPOSAL:** Uses existing Exposure rules; the specific headline set is flavour.

### RE-12 — Prémio Herói da Inclusão
- **Scope:** post-MVP · **satire-linked**
- **Trigger:** Exposure ≥ 20 and at least one front or benefactor front.
- **Effect on systems:** Grupo Farol offers the player a plaque for a donation. Existing rule: donation of 10,000 WKC = −5 Exposure (SYSTEM_INFLUENCE §4.1). Gala appearance adds Public Reputation.
- **Flavour line (in-game):** Invite: "Venha receber um prémio que já pagou."
- **Notes / PROPOSAL:** Uses existing donation rule; only the event wrapper is new.

### RE-13 — Auditoria de Selos
- **Scope:** post-MVP · **satire-linked**
- **Trigger:** After the first front is opened; random weekly.
- **Effect on systems:** The Instituto Mar de Possibilidades offers a Virtue Seal for the front: pay a fee and skip random inspections for 3 days.
- **Flavour line (in-game):** "Tudo certificado, excepto aquilo que importa."
- **Notes / PROPOSAL:** PROPOSAL — Virtue Seal (QUESTS §6 P-07). Placeholder fee 5,000 WKC.

### RE-14 — Processo de Consulta Pública
- **Scope:** post-MVP · **satire-linked**
- **Trigger:** A law is submitted for votes.
- **Effect on systems:** The law is delayed by an extra in-game day for "public consultation"; fast-track for a fee.
- **Flavour line (in-game):** Notice: "A decisão já está tomada. A consulta serve para a validar."
- **Notes / PROPOSAL:** PROPOSAL — law delay (QUESTS §6 P-08). Placeholder +1 day, fast-track 10% of passage cost.

### RE-15 — Semana da Rebranding
- **Scope:** post-MVP · **satire-linked**
- **Trigger:** Random event in Baixa; once per in-game month.
- **Effect on systems:** The Câmara renames streets and departments. Public offices close for a day: contact payments cannot be processed that day, so Loyalty is not penalised for a missed payment on the closure day.
- **Flavour line (in-game):** New sign: "Avenida da Escuta Ativa (ex-Avenida da Estação)."
- **Notes / PROPOSAL:** PROPOSAL — grace rule for payments; placeholder one day per month.

### RE-16 — Época de Campanha (cartazes)
- **Scope:** post-MVP · **satire-linked**
- **Trigger:** Election cycle (Tier 3).
- **Effect on systems:** Campaign funding window opens (50,000–200,000 WKC); posters change the city's look. MPs without funding may lose their seat.
- **Flavour line (in-game):** Poster: "Mudança! (com os mesmos)."
- **Notes / PROPOSAL:** Uses existing Campaign Funding rule (SYSTEM_INFLUENCE §3.3).

### RE-17 — Cabelos em Pé: Informante a Hesitar
- **Scope:** post-MVP
- **Trigger:** A contact has Loyalty 20–39 (Suspicious).
- **Effect on systems:** 10%/day chance the contact demands an extra payment under threat (existing rule §4.2); a short narrative scene gives the choice: pay, threaten (+20 immediately, −2/day) or cut ties.
- **Flavour line (in-game):** Message: "Preciso de ajuda com uma coisa. Urgente. Parceria."
- **Notes / PROPOSAL:** Uses existing Loyalty rules; only the scene is new.

### RE-18 — O Cais Novo Cede
- **Scope:** post-MVP (consequence) · **satire-linked**
- **Trigger:** The rigged harbour-works contract (A4-2) was taken and some in-game days have passed.
- **Effect on systems:** Part of the new quay in Cinzeira and the Docas Velhas waterfront collapses on a rainy night: roads closed, Exposure rises, headlines hit. Docas Velhas changes visually.
- **Flavour line (in-game):** Headline: "Obra Premiada Cede em Menos de Um Ano."
- **Notes / PROPOSAL:** PROPOSAL — Exposure +15 (placeholder), map variant for Art.

### RE-19 — Relatório de Saúde do Bairro
- **Scope:** post-MVP (consequence of drugs)
- **Trigger:** Condição do Bairro (P-05) gets worse after sustained sales of Rust Dust or Harbor Ice in one district.
- **Effect on systems:** A non-graphic report says the district's clinics and services are stretched; some customers vanish from the order list; Heat rises for a few days.
- **Flavour line (in-game):** Headline: "Centro de Saúde do Bairro Operário: Fila Mais Longa do Ano."
- **Notes / PROPOSAL:** PROPOSAL — district condition meter (QUESTS §6 P-05); placeholders.

### RE-20 — Comunicado de Os Correntes (texto)
- **Scope:** post-MVP (text only)
- **Trigger:** Cinzeira is unlocked and the player has not dismantled the faction; weekly while ignored.
- **Effect on systems:** Text-only: a newspaper item or message reporting official inaction. **No sprites, no scenes, no audio, no victims shown. Nothing to profit from.** Each ignored week the faction's "territory" marker grows on the map and Conscience falls (SYSTEM_INFLUENCE §6).
- **Flavour line (in-game):** Short and serious: "Autoridades 'acompanham a situação'."
- **Notes / PROPOSAL:** Uses existing §6 rule (Ignore → faction grows, Conscience −20).

