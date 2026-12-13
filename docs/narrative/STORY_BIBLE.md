# Story Bible — Porto-Bruma

> **Status:** v0 draft — pending Homolander review  
> **Owner:** Narrador (narrative) · **Date:** 2026-12-13  
> **Read with:** [GDD_MVP.md](../design/GDD_MVP.md) · [SYSTEM_INFLUENCE.md](../design/SYSTEM_INFLUENCE.md)
> **Language rule:** English text; proper names of places, factions and characters stay in Portuguese.
> **Scope rule:** MVP = Docas Velhas only. Everything else is marked **post-MVP**. All numbers are placeholders for the Game Designer to tune.

---

## 0. How to read this document

- **MVP** content only touches Docas Velhas and uses mechanics already in the GDD (orders, Heat/Wanted, day/night, upgrades, Syndicate reputation).
- **Post-MVP** content follows the phases in SYSTEM_INFLUENCE (Phase 4: Street, City Hall, Parliament, Government, Media Control).
- **PROPOSAL — needs Game Designer approval** marks anything that adds a mechanic or changes a number. Nothing marked that way is canon until the Game Designer accepts it.
- Companion files: [CITY.md](./CITY.md) (districts for Art and level design), [QUESTS.md](./QUESTS.md) (missions and side quests), [RANDOM_EVENTS.md](./RANDOM_EVENTS.md) (events).

---

## 1. Premise

**Porto-Bruma** is a rainy, neon-lit harbour city that, seven years ago, decided to fix itself with *virtue*. The **Plano Maré Justa** (Just Tide Plan) created a municipal agency, a currency, a certification industry and a thousand "stakeholder platforms". The currency is the **Woke Coin (WKC)**: a city-issued "inclusion token" that was supposed to reward good citizenship and ended up as the city's actual money, because every subsidy, grant, fine, bribe and parking ticket is paid in it.

The Plano worked in only one sense: it produced an **industry**. Forms, seals, impact reports, consultation panels, quotas and certificates became the main thing Porto-Bruma manufactures. Real needs (a soup kitchen, a safe quay, a working crane) wait in the queue behind the paperwork. Everybody learned the right vocabulary. Nobody is checking what happens behind it.

**The player** is **Vasco "Mãos Limpas" Mendes** ("Clean Hands"), a customs broker who signed one form too many and became the scapegoat for a vanished container. He starts as a street dealer in the poorest district, **Docas Velhas**, owing **2,500 WKC** to **Tio Brito**. He does not set out to corrupt a city. He discovers that the city already sells everything — he only has to become a better customer than anyone else. By the end, Vasco is the **vector**: the one who carries the corruption from the docks up to City Hall, Parliament, the Government and the newsroom.

**One-line pitch:** *In a city where virtue is the biggest industry, the most honest business is the one that admits it is a crime.*

**Core irony (use it everywhere):** the dealer is the only person in Porto-Bruma who delivers exactly what he promises, on time, for the stated price.

---

## 2. Tone & humour guide

### 2.1 The target of the satire
Institutions, hypocrisy, opportunism, bureaucracy, jargon and box-ticking. The joke is always the **gap between the words and the result** ("Phase 3 of 11 of a bike lane that has been under construction for four years").

### 2.2 Satire guardrails (mandatory — see also §6.5)
1. **Never punch at people for who they are.** No joke relies on race, religion, sexual orientation, gender identity, disability or origin. Antagonists are defined by **what they do** (grifter, fixer, consultant, commissioner), never by an identity group.
2. **The causes are not the joke; the industry that monetises them is.** Helping vulnerable people is treated as good. The game has sincere characters (e.g. Dona Ilda, Inês Valadares) who are hurt by the machine, so the satire never reads as "all helpers are frauds".
3. **No real-world parties, politicians, journalists, outlets, institutions or documents.** Porto-Bruma is a fictional republic with invented seals, names and formats.
4. **Equal-opportunity cynicism.** Gangs, cops, unions, NGOs, media and politicians are all exploited by the same machine. Nobody is clean; nobody is the "chosen target".
5. **Human trafficking is never a joke and never comic.** It exists only as text about Os Correntes (see §6.5).
6. **Drugs are not glamorised.** The player gets rich; the neighbourhood pays (see §7.3).
7. The word "woke" appears in the world only as the name of the currency and as in-world slang used sparingly by characters. The **game's own label** for the phenomenon is **"a Indústria da Virtude"** (the Virtue Industry). *(Open question Q3 asks Homolander how loud this should be.)*

### 2.3 Humour toolbox
- **Jargon as comedy:** "stakeholders", "co-creation", "transversal approach", "impact-driven", "listening phase", "pilot of a pilot".
- **Bureaucratic time:** every promise has a phase number and a year that never arrives ("Results in 2031").
- **Euphemism inflation:** a bribe is a "contribution to inclusion", a fine is a "restorative levy", a lobbyist is a "civic engagement partner".
- **The straight man:** Vasco and Tio Brito describe the absurd in plain language. The dealer is the plain-speaking one.
- **Signage and props do half the jokes** (Art can carry the satire without dialogue — see CITY.md).
- **Consequence beats the gag:** a joke is followed by a real cost in the world (see §8).

### 2.4 Three tone directions (Homolander to choose — Open question Q1)

| | **A. Deadpan Bureaucratic Noir** *(recommended default)* | **B. Absurdist Cartoon** | **C. Dark Cynical Drama** |
| --- | --- | --- | --- |
| **Pitch** | A harbour noir played completely straight, in a city that treats paperwork as a moral achievement. Humour comes from understatement. | The city is a theme park of virtue: giant mascots, singing ministries, parades. Vasco is the only normal man. | A prestige-TV portrait of rot. Few jokes, mostly irony, and the cost of every deal is on screen. |
| **Visual/audio fit** | Matches the current industrial-noir art direction. | Needs brighter, more exaggerated props and UI. | Even colder and quieter than the current art direction. |
| **Example line** | *Tio Brito:* "The loan is due in seven days. The grant you applied for will be reviewed in seven years. Guess which one I'm more worried about." | *Councillor:* "We are proud to announce the Inclusive Roundabout: it has no exits, so nobody is left behind!" | *Vasco:* "Everyone in this city sells something. I just stopped pretending it was a gift." |
| **Risk** | Subtle jokes can be missed; needs good writing. | Harder to keep consequences feeling real; clashes with art direction. | Less satire, more crime drama; the premise is diluted. |

*Everything else in this bible is written in tone A. It can be re-voiced into B or C without changing the structure.*

---

## 3. The world in brief

### 3.1 History (what the NPCs say happened)
- **Before the Plano:** Porto-Bruma lived off its port. Container volume collapsed; the docks decayed; the city went looking for a new industry.
- **Year 0 — Plano Maré Justa:** the Câmara launched the plan with **three promises**: *Inclusion, Impact, Transparency*. It created **AMEI** (Agência Municipal para a Equidade e o Impacto), issued the **Woke Coin** as an "inclusion token", and required every company, club and street stall to hold a **Selo de Virtude** (Virtue Seal) to receive any public money.
- **Years 1–6:** a certification and consulting industry appeared to sell the seals. NGOs learned that **reports pay better than results**. Quotas multiplied; compliance officers outnumbered inspectors of anything physical. Docas Velhas, which has no seal-buying capacity, was classified "Priority Zone — Phase 4 (pending)" and then forgotten.
- **Now:** the WKC is the only accepted currency. The city has more "Impact Directors" than patrol cars.

### 3.2 In-world glossary
| Term | Meaning (satirical) |
| --- | --- |
| **Woke Coin (WKC)** | City-issued "inclusion token"; real everyday money. Written after the amount: 150 WKC. |
| **A Indústria da Virtude** | The Virtue Industry: the grant/seal/report economy around the Plano. |
| **AMEI** | Agência Municipal para a Equidade e o Impacto; issues grants, seals and quotas; 1,200 staff. |
| **Selo de Virtude** | Virtue Seal: a sticker/certificate needed to receive public money. Sold by certifiers. |
| **Subvenção de Impacto** | Impact Grant: money for "measurable awareness". |
| **Painel Participativo** | Participatory Panel: a consultation where the decision was already taken. |
| **Relatório de Impacto** | Impact Report: 80 pages, no numbers. |
| **Escuta Ativa** | "Active listening": a phase that precedes inaction. |
| **Contribuição para a Inclusão** | Euphemism for a bribe. |
| **Correio da Bruma** | The city/neighbourhood newspaper (see SYSTEM_INFLUENCE §5.2 and §8). |

### 3.3 City overview (full detail in CITY.md)
Porto-Bruma sits on an estuary opening to the south. From the water up: **Docas Velhas** (south-west, MVP), **Baixa** (centre: finance and City Hall), **Cinzeira** (east, industrial; Os Correntes), **Colina da Assembleia** (north of Baixa: Parliament and Government), **Alto do Farol** (north-east: Grupo Farol media quarter) and **Quinta das Neblinas** (north-west: wealthy gated suburbs, NGO retreats). Only Docas Velhas is MVP.

---

## 4. Player arc in acts

> Playtime targets follow SYSTEM_INFLUENCE §7 (Tier 4 at 8–12 hours). Act 1 is the MVP/demo (30–45 min).

| Act | Name | Player role | Setting | Scope | Mechanics focus | Emotional turn |
| :---: | --- | --- | --- | :---: | --- | --- |
| **0** | **Prologue — "Sete Dias"** | Scapegoat | Tavern, Warehouse 4B | MVP | Intro text, key, ultimatum | Fall from grace |
| **1** | **O Dealer** | Street dealer | Docas Velhas | **MVP** | Core loop, Heat, Syndicate reputation, debt | Survival → "Dockmaster" |
| **2** | **O Fixer** | Street boss / launderer | Baixa + Docas Velhas | post-MVP (Phase 4.1–4.2) | Tier 1–2, fronts, M1–M2 media, Exposure | Discovers that the *paperwork* is the real market |
| **3** | **O Lobista** | Political player | Colina da Assembleia, Cinzeira, Alto do Farol | post-MVP (Phase 4.3) | Tier 3, laws, documents scheme, M3–M4 media, Os Correntes arc | Chooses what kind of power to build |
| **4** | **O Estado** | Vector of corruption | Whole city | post-MVP (Phase 4.4) | Tier 4, Grupo Farol (M5), endings | Reckoning: the city he rigged is the city he lives in |

### Act 0 — Prologue "Sete Dias" (MVP)
Vasco, ex-customs broker, is dismissed after a container of "chemicals" vanishes from the South Quay. His signature is on the clearance form. Tio Brito lends him money to cover legal fees and "a quiet disappearance" (2,500 WKC), then gives him the key to **Armazém 4B** and seven days. *(7 in-game days = 56 real minutes; see GDD contradiction C3 in QUESTS.md §7 — the ultimatum should be soft, not a hard fail.)*

### Act 1 — O Dealer (MVP; Docas Velhas)
Vasco learns the docks as a seller: supply from the Fornecedor do Cais, production in Armazém 4B, deliveries to the Workers' Quarter, escapes from the PMP, pressure from Os Ferrugem (Rato's "corner tax"), and Mestre Rui's Syndicate access. Satire is **ambient** here: signs, posters, newspaper headlines, NPC jargon and side quests. The big idea is planted but not explained.
**Ending beat (M4 "Dockmaster"):** Vasco pays Tio Brito. A courier from the **Downtown Cartel** delivers an envelope: not a threat, but a **Social Impact Certificate** for the vanished container, signed by AMEI. The container never vanished; it was **"redeclared"**. That is the hook to Baixa.

### Act 2 — O Fixer (post-MVP)
Vasco moves into the first layers of the Influence Network: bought officers (Tier 1), then City Hall (Tier 2), laundering through fronts (Espuma Fina, Chapa & Pintura, Maré Alta). He meets **Dra. Matilde Carvalhais**, who teaches him that grants are better than cocaine-grade profits: *"Product has customers. A grant has only applicants."* He buys the first blog and the neighbourhood paper and meets **Inês Valadares**, who is not for sale. **Twist 1:** the container was diverted by a contractor of AMEI to claim an "Inclusive Import Credit" and then reported stolen for the insurance. Vasco was the signature that closed the loop.

### Act 3 — O Lobista (post-MVP)
Vasco buys MPs and writes laws. The documents scheme (clearly fictional "golden" investment visas and shell-company licences) makes him rich. The **Os Correntes** arc (text-only) forces a choice: **dismantle, report or ignore**. Radio and TV (M3, M4) let him bury and publish stories, and the incorruptible journalists become dangerous. **Twist 2:** Cecília Montenegro-Lage (AMEI) has been funding both the grants *and* the problems the grants claim to solve; Grupo Farol sells her the headlines.

### Act 4 — O Estado (post-MVP)
Tier 4: minister, immunity, rigged public contracts, operations against rivals, and finally the **Grupo Farol** buyout. The city Vasco rigged starts to fail visibly: the new quay he "built" with a rigged contract cracks, the hospital contract delays, the numbers are real now. Final choices decide the ending (§7).

---

## 5. Main characters

> All names are fictional. Satire targets **roles and behaviour**, not identity. "MVP" = appears in the Docas Velhas build.

### 5.1 Protagonist
**Vasco "Mãos Limpas" Mendes** (MVP) — former customs broker. Pragmatic, sarcastic, knows every shortcut in the docks (GDD §5.4). Nicknamed "Clean Hands" because he was the one who signed the clearance and washed his hands of the rest; the nickname becomes bitter irony in every act. *Voice:* plain, dry, two sentences max. *Flaw:* believes he can stop whenever the debt is paid. *Arc:* from "just paying a debt" to "the man who owns the paperwork".

### 5.2 Mentors and allies
| Name | Role | Scope | Notes |
| --- | --- | :---: | --- |
| **Tio Brito** (Albano Brito) | Loan shark; owner of the Crooked Anchor tavern; Vasco's creditor and first mentor | MVP | Ex-dock delegate, sceptic of everything with a logo. Rule: "The debt is sacred. Everything else is negotiable." Late game: Vasco's conscience or his first big mistake (see Q4). |
| **Mestre Rui** | Crane foreman; Dock Syndicate contact; sells raw materials to whoever pays on time | MVP | Runs the "Cooperativa Portuária" which publishes a sustainability report, printed on the back of the shipping manifests. |
| **Dona Ilda** | Runs the Cozinha Solidária da Praça (soup kitchen) | MVP | **Sincere character.** Her kitchen is repeatedly blocked by licensing paperwork while the NGOs that "support" her get funded. Proof the satire is aimed at the system, not at helping. |
| **Agente Sousa** | PMP patrol officer; first bought officer (SYSTEM_INFLUENCE §3.1) | MVP (cameo) / post-MVP (Tier 1) | Tired, practical, paying for two kids' tuition. Becomes a witness if exposed. |
| **Dra. Matilde Carvalhais** | Ex-AMEI grants analyst turned "freelance impact consultant"; Vasco's guide to bureaucracy | post-MVP (Act 2) | Teaches the language: "Never say bribe. Say partnership." Has her own reasons to hate AMEI. |
| **Inês Valadares** | Incorruptible journalist at Correio da Bruma (SYSTEM_INFLUENCE §8.4) | post-MVP (cameo in MVP headlines) | Not a saint, but she does not sell. She is both threat and conscience. Can be helped, fed a bigger story, discredited or ignored. |

### 5.3 Antagonists and power brokers
| Name | Role | Scope | Notes |
| --- | --- | :---: | --- |
| **Dra. Cecília Montenegro-Lage** | Directora-Geral of AMEI; architect of the Plano and the Woke Coin; main antagonist | post-MVP (name seeded in MVP posters) | Calm, courteous, never raises her voice. Frames Vasco in the prologue. Believes she is a reformer. *Opportunist, not an identity.* |
| **Leopoldo Farol-Mendonça** | Chairman of Grupo Farol (media conglomerate) | post-MVP (Act 3–4) | Sells whatever narrative pays; hands out "Farol Verde" endorsements. Final M5 target. |
| **Dr. Álvaro Sequeira** | Downtown Cartel envoy; runs "Sequeira & Associados — Resiliência Estratégica" as a front | post-MVP (cameo end of MVP) | The cartel behaves like a consultancy: invoices, workshops, "deliverables". |
| **Comissário Anselmo Pires** | PMP commissioner; obsessed with his "Community Policing Index" | MVP (voice on radio/posters) | More press releases than patrols; his index rises when arrests fall. |
| **Rato** | Leader of Os Ferrugem on the north side; charges the "corner tax" | MVP | Ambitious, loud. His crew is registered as a cultural collective and receives a Youth Grant (see RANDOM_EVENTS RE-03). |
| **A Tesoureira** ("The Treasurer") | Leader of Os Correntes | post-MVP | **Never seen, never heard. Text only.** Identity unknown until the evidence is handed over. |

### 5.4 NGO and certification bosses (institutional satire)
| Name | Organisation | Satirical function |
| --- | --- | --- |
| **Eurico Valente-Prata** | **Fundação Horizonte Plural** (340 staff) | Founder; the foundation's only measured outcome is "awareness"; its largest budget line is the annual gala. |
| **Sónia Beirão** | **Instituto Mar de Possibilidades** (certifier) | Sells the Selo de Virtude. Revokes seals from small stalls and renews them for big firms after "dialogue". |
| **Dr. Gaspar Neves** | AMEI "Gestor de Impacto" (district manager) | Orders a lot at night; spends a lot; reports nothing. |

### 5.5 Politicians (SYSTEM_INFLUENCE tiers)
| Tier | Role | Name | Phase |
| :---: | --- | --- | --- |
| 1 | Patrol officer | Agente Sousa (and up to 4 more per district) | post-MVP |
| 2 | Licensing Inspector | **Sebastião Gouveia** — loves a form with a stamp | post-MVP |
| 2 | Urban Planning Councillor | **Vereador Nuno Taveira** — "roadworks" that never end | post-MVP |
| 2 | Public Safety Councillor | **Vereadora Sandra Pestana** — "Safe Streets Through Listening" | post-MVP |
| 2 | Mayor (not purchasable; pressure target) | **Presidente da Câmara Hélder Cordeiro-Neves** | post-MVP |
| 3 | Lobbyist | **Dr. Rodrigo Lobo-Tavares** ("civic engagement partner") | post-MVP |
| 3 | Backbench MPs | **Lurdes Albuquerque**, **Filipe Bastos**, others | post-MVP |
| 4 | Minister | **Fernando Castelo-Branco**, Ministro da Coesão, Equidade e Narrativa | post-MVP |
| — | Prime Minister (off-screen) | **Beatriz Serra** | post-MVP |

### 5.6 Media figures (SYSTEM_INFLUENCE §8)
| Outlet (tier) | Figure | Role |
| --- | --- | --- |
| **Bruma Sem Filtro** (M1, blog) | **Duarte Salgueiro** | Sells outrage by the click; very cheap, very leaky. |
| **Correio da Bruma** (M2) | **Armando Quaresma** (editor, corruptible) · **Inês Valadares** (incorruptible) | The paper everyone reads before breakfast. |
| **Rádio Estuário FM** (M3) | **Zé Lopes**, host of "Bom Dia, Estuário" | Morning show that sets the day's narrative. |
| **BrumaTV** (M4) | **Marta Vilar-Sousa**, anchor of "Jornal da Noite" | Faces the camera and reads whatever is on the prompter. |
| **Grupo Farol** (M5) | **Leopoldo Farol-Mendonça** | Owns all of the above; the end-game purchase. |

---

## 6. Factions

| Faction | Scope | Territory | Public face | Real activity | Relationship to player |
| --- | :---: | --- | --- | --- | --- |
| **Dock Syndicate** (in-world name "Sindicato das Docas") | MVP | South Quay & Harbor Warehouses | "Cooperativa Portuária" with a sustainability report | Controls raw materials and reagents | Neutral (0); reputation ≥ 20 unlocks Harbor Ice (GDD §3.2) |
| **Os Ferrugem** | MVP | North Workers' Quarter & alleys | "Coletivo Ferrugem Criativa" (cultural collective; holds a Youth Grant) | Street gang; corner tax; steals deliveries | Suspicious (−10) |
| **Harbor Police (PMP)** (Polícia Marítima Portuária — *name proposed*) | MVP | Station Avenue & bridges | Community Policing Index, "Dia da Escuta" | Patrols, raids | Hostile when caught in the act |
| **Downtown Cartel** (in-world: "Cartel da Baixa") | post-MVP | Baixa / Financial Center | "Sequeira & Associados" | Money flows, rigged supply | Unknown; sends envoy at the end of MVP |
| **AMEI** | post-MVP (name in MVP posters) | Baixa | Equity and Impact | Seals, grants, quotas; real engine of the Virtue Industry | Antagonist institution |
| **Grupo Farol** | post-MVP | Alto do Farol | News and "Farol Verde" endorsements | Narrative market | Final media prize (M5) |
| **ACU** (Anti-Corruption Unit; in-world "Unidade Anticorrupção") | post-MVP | Colina da Assembleia | Press conferences | Investigates Exposure | Neutral until Exposure ≥ 40 |
| **Os Correntes** | post-MVP (District 3: Cinzeira) | Cinzeira warehouses and offices | "Correntes Talento & Logística, Lda." | **Human trafficking — text only, always off-screen (see §6.5)** | Hostile; may be dismantled, reported or ignored |

### 6.5 Os Correntes — content rules (non-negotiable; see SYSTEM_INFLUENCE §6)
1. Trafficking exists **only** as an activity of Os Correntes, **always reprehensible, always off-screen, text only** (newspaper headlines, reports, messages, dialogue, case files).
2. **No playable victims. No victims as interactive NPCs. No sprites, scenes, cutscenes or audio** depicting the act or the abuse. The origin or identity of any victim is **never specified**, to avoid linking the crime to any group.
3. **The player never profits.** No mission, product, upgrade or contract pays money for exploiting or transporting people. The player's fake-documents scheme is **purely financial/administrative fraud** (investment visas and licences for shell companies, tax dodgers and organised-crime figures; never involves people).
4. **The player can dismantle, report or ignore.** The dismantle arc plays out in **empty offices and document warehouses** and ends with handing over evidence — no rescue scenes.
5. **No jokes about it.** The only faction in the game with a fully serious voice.
6. **Satire boundary:** the *certifier* who stamps a "Selo de Virtude" on Os Correntes' front is the institutional joke (a seal issued for a fee without checking). The crime itself is not.

---

## 7. Endings and consequences

### 7.1 MVP endings (Docas Velhas)
| Ending | Condition | Result |
| --- | --- | --- |
| **Dockmaster** (default) | Debt paid, Syndicate reputation ≥ 20 (M4) | "Dockmaster" status; the envelope from the Downtown Cartel; hook to Baixa. |
| **O Estuário** (soft fail) | Ultimatum not met / repeated BUSTED | PROPOSAL — needs Game Designer approval: non-graphic game-over card ("Vasco's cheque bounced."), restart from last save. Tone is dry, not violent. |

### 7.2 Full-game endings (from SYSTEM_INFLUENCE §5.3)
| Ending | Condition (existing) | Story beat |
| --- | --- | --- |
| **I Am the State** | Tier 4 + Exposure < 40 for 7 days (or < 60 with Grupo Farol) | Vasco governs through a minister who "takes his calls first". The city keeps working on paper. The closing newspaper front page is the nicest ever written about him. |
| **Benefactor Godfather** | Tier 4 + Conscience ≥ 50 + Os Correntes dismantled | Vasco rebuilds the quay and funds Dona Ilda's kitchen with the same corrupt money. Ambiguous. |
| **Dirty Hands** | Exposure hits 100 with Tier 3/4 active | Mega-trial: "O Julgamento do Século" (the title is on a TV banner sponsored by Grupo Farol). Epilogue in prison or on the run. |
| **Clean Exit** | After Tier 2, sell the network and flee | A one-way ticket and a small, sad bar abroad. Score from total laundered. |

### 7.3 Consequences of drugs (mandatory — drugs have story consequences)
- **MVP (flavour + light mechanics):** repeat customers' orders reveal what the product does to their lives (late rent notices, a missing shift, a note to the Cozinha Solidária). Correio da Bruma headline screen reflects what the player sells. *(Daily headline screen in the MVP = PROPOSAL — needs Game Designer approval.)*
- **Post-MVP:** selling Rust Dust and Harbor Ice at volume changes the district: more closed shutters, more demand but lower prices, more ambulance props, a "Condição do Bairro" meter. *(PROPOSAL — needs Game Designer approval; see QUESTS.md §6 mechanic proposals.)*
- Tio Brito, Dona Ilda and Agente Sousa all have lines that react to the player's product tier.

### 7.4 Consequences of corruption (mandatory)
| Player action | Story/world consequence |
| --- | --- |
| Buy an officer | Sousa becomes dependent; if exposed he becomes a witness (SYSTEM_INFLUENCE §3.1). |
| Pass *Police Budget Cut* | Fewer patrols, but newspaper reports break-ins in the district; Heat down, neighbourhood trust down. |
| Pass *Harbor Tax Break* | Cheap materials for the player, but the Cooperativa Portuária cuts maintenance: the crane at Docas Velhas fails later. |
| Rigged harbour-works contract (Tier 4) | **"Cais Novo"** is built cheap and starts to crack; a late-game event (RE-18) changes Docas Velhas. |
| Rigged hospital contract | Conscience −25 and a headline about waiting times; moral choice from §4.3. |
| Buy a journalist, then break the promise | Whistleblower (§8.5): the story returns. |
| Ignore Os Correntes | The faction grows, Conscience −20, bad endings locked (SYSTEM_INFLUENCE §6). |

---

## 8. Satire pillars (what we always poke)

1. **The Seal Market** — a certificate you pay for to prove you don't need paying for certificates.
2. **The Report Economy** — output is measured in pages, not outcomes.
3. **The Consultation Loop** — a decision taken, then asked about.
4. **The Euphemism Treadmill** — bribes, fines and layoffs renamed every quarter.
5. **Selective Enforcement** — rules strict for small stalls, flexible for large firms.
6. **The Gala** — the most expensive event is always the one for "raising awareness".
7. **The Headline Market** — newsrooms with "impact" sponsors.

---

## 9. Side quest ideas (full versions in QUESTS.md)

| # | Name | Scope | Idea |
| --- | --- | :---: | --- |
| 1 | **"A Consultor da Meia-Noite"** | MVP | AMEI manager Dr. Gaspar Neves orders a big batch at night at the Square. Great pay, patrols watching. |
| 2 | **"A Cozinha da Dona Ilda"** | MVP | A genuine need: Vasco helps a soup kitchen get supplies the licensing office keeps blocking. |
| 3 | **"Doze Carimbos"** | MVP | Mestre Rui's crane is stopped by a "compliance audit". Vasco runs a stamp chase between offices before they close for the night. |
| 4 | **"Dia da Polícia de Proximidade"** | MVP | The PMP stages a community photo-op. Hide the deliveries behind the cameras. |
| 5 | **"O Painel Participativo"** | MVP | Vasco "participates" in a consultation panel to win a municipal clearance — with a prepared set of answers. |
| 6 | **"Selo de Virtude, Edição Limitada"** | post-MVP | Buy a Virtue Seal for the laundromat; the certifier also certified Os Correntes' front. |
| 7 | **"A Ciclovia Inclusiva"** | post-MVP | A bike lane never completed becomes the perfect patrol-free route. |
| 8 | **"A Gala do Impacto"** | post-MVP | Infiltrate Fundação Horizonte Plural's gala to copy a grant database. |

## 10. Satire-linked random events (full list in RANDOM_EVENTS.md)
1. **RE-01 Dia sem Carros Inclusivo** — closed avenues, rerouted patrols.
2. **RE-02 Workshop Obrigatório** — PMP patrols attend a bias workshop; patrol gap.
3. **RE-03 Dia do Cheque da Juventude** — Os Ferrugem receive a grant and over-expand.
4. **RE-04 Inauguração** — ribbon cutting draws crowds and police.
5. **RE-06 Painel de Debate** — a debate blocks the Square: witnesses, orders and noise.
6. **RE-12 Prémio Herói da Inclusão** — buy a plaque; Exposure down (existing donation rule).
7. **RE-13 Auditoria de Selos** — buy a seal for fronts.

---

## 11. Open questions for Homolander
- **Q1 Tone:** A deadpan noir, B absurdist cartoon, C dark cynical drama (see §2.4).
- **Q2 Twist:** is Cecília Montenegro-Lage a villain to defeat, or a boss to replace (Vasco becomes her successor)?
- **Q3 The word "woke":** keep it only as the currency name, or let characters use it?
- **Q4 Tio Brito:** loyal partner, tragic victim of Vasco's rise, or final-act betrayer?

---

## 12. Change log
- **v0 (2026-12-13):** first complete draft by Narrador. Nothing here overrides the GDD or SYSTEM_INFLUENCE; contradictions are listed in the Narrador report and in QUESTS.md §7.
