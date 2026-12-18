# Narrative Change Log

> **Status:** v0.7 draft — pending Homolander review

## 2026-12-18 — v0.7 (morning review: OTR events text-only; 18 Dec trends)
- **Design docs:** no changes to docs/design/ since 16 Dec. The only new commit is the 18 Dec trend briefing (8acf842). No commits on 17 Dec.
- **Focused fix: RE-22/RE-28 text-only (review §5.7, P-19):** RE-22 The Pluralism Score and RE-28 Complaint to the Truth Regulator now have no effect on systems (no pluralism score, no fee, no Exposure); one headline or ticker line each. Aligned the OTR in STORY_BIBLE §3.2 and §10, CITY §6, DEMOCRACY_NARRATIVE §4, §6 and §7.1, and marked P-19 as rejected in QUESTS §6.
- **18 Dec trends:** SQ-P18 Climate Summit by the Pool (per-diem forgery as pure financial fraud, post-MVP); SQ-P19 Operation Kitchen (police spying on police, post-MVP); RE-41 The Golden Recycling Booth (**MVP**, Roundabout prop and cover) with an Art brief in CITY §5 item 2b; RE-42 The Marble Helicopter (post-MVP); proposal P-45 Booth Maintenance Contract. Counts: 42 events (19 MVP).
- **Left out of the briefing:** the AI betting on street overdoses (too close to mocking real victims); the parenting-podcast "masculinity" segment (aims at a debate on gender, not at an institution). The circular NGO subsidy and the "transparency except for the Assembly" law overlap A2-4/SQ-P15 and RE-36, and are kept for a later pass.
- **Still pending from review §5:** neutral Courier and ≤ 2-line headlines (§5.2), Pawn & Pals / gun-licence gag (§5.6), DEMOCRACY_NARRATIVE rebalance (§5.8), arrest penalties in mission text (§5.9).
- **Not yet reviewed by the Game Designer:** P-38..P-45, RE-34..RE-42, SQ-P12..SQ-P19.
- **Still open for Homolander:** Q1 mascot intensity, Q2 Paperwork vs Fraud, Q3 tone of Bertie's betrayal, Q4 Premium Pink (STORY_BIBLE §13).

## 2026-12-16 — v0.6.1 (end-of-day consolidation)
- **No further changes today:** after the trend briefing (d7f6a9a) and the morning review (b727dbe) there were no new commits to docs/narrative/ or docs/design/, and no new narrative decisions from Homolander.
- **Consistency check:** RANDOM_EVENTS lists RE-01..RE-40 (40 events, 18 MVP), matching the overview count; the Bertie flag (`bertie_informant`, `bertie_clues`, `bertie_warning`) is described the same way in STORY_BIBLE §5.2/§7.5 and QUESTS A3-10/A4-6.
- **Not yet reviewed by the Game Designer:** P-38..P-44, RE-34..RE-40, SQ-P12..SQ-P17.
- **Still open for Homolander:** Q1 mascot intensity, Q2 Paperwork vs Fraud, Q3 tone of Bertie's betrayal, Q4 Premium Pink (STORY_BIBLE §13).

## 2026-12-16 — v0.6 (morning review: Bertie's hidden story flag; 16 Dec trends)
- **Design docs:** no changes to docs/design/ since 15 Dec (the only new commits are the 15 Dec end-of-day log and the 16 Dec trend briefing).
- **Bertie's betrayal on a hidden story flag (review §5.3, P-25, C14):** STORY_BIBLE §5.2 and §7.5, QUESTS A3-10 and A4-6 now use `bertie_informant` (true from the prologue, never shown, not affected by Loyalty) and a hidden clue counter `bertie_clues` (Confront unlocks at 3+). Turn him / Cut ties clear the flag; Keep him close sets `bertie_warning`. No clue-tracker UI yet; Bertie is left out of random informant rolls. P-25 marked accepted with changes in QUESTS §6.
- **16 Dec trends:** SQ-P17 The Pizza Tax (inspection bribe, post-MVP); RE-40 Who Watches the Watchers? (post-MVP); proposals P-43 Collegial Cover and P-44 Harbour Glut. Counts: 40 events (18 MVP). Also listed RE-37..RE-39 in the RANDOM_EVENTS overview, where they were missing.
- **Left out of the briefing:** the migration-agency backlog and the visa-screening report (too close to immigration status and origin; the content rules keep satire away from groups of people). The pothole-invoice app and the animal-welfare councillor are kept for a later pass.
- **Still pending from review §5:** neutral Courier and ≤ 2-line headlines (§5.2), Pawn & Pals / gun-licence gag (§5.6), RE-22/RE-28 text-only (§5.7), DEMOCRACY_NARRATIVE rebalance (§5.8), arrest penalties in mission text (§5.9).
- **Not yet reviewed by the Game Designer:** P-38..P-44, RE-34..RE-40, SQ-P12..SQ-P17.
- **Still open for Homolander:** Q1 mascot intensity, Q2 Paperwork vs Fraud, Q3 tone of Bertie's betrayal, Q4 Premium Pink.

## 2026-12-15 — v0.5.1 (end-of-day consolidation)
- **No further changes today:** after the morning review (58f7fd7, 8872d58) there were no new commits to docs/narrative/ or docs/design/, and no new narrative decisions from Homolander.
- **Not yet reviewed by the Game Designer:** P-38..P-42, RE-34..RE-39 and SQ-P12..SQ-P16.
- **Next narrative pass (review §5, part 2):** neutral Courier and ≤ 2-line headlines (§5.2), Bertie's hidden story flag (§5.3), Pawn & Pals / gun-licence gag (§5.6), RE-22/RE-28 text-only (§5.7), DEMOCRACY_NARRATIVE rebalance (§5.8), arrest penalties in mission text (§5.9).
- **Still open for Homolander:** Q1 mascot intensity, Q2 Paperwork vs Fraud, Q3 tone of Bertie's betrayal, Q4 Premium Pink.

## 2026-12-15 — v0.5 (morning review: design review v1.0 applied, part 1; 15 Dec trends)
- **Design docs:** no changes to docs/design/ since the v0.2.0 merge (8cfcae0). New code in v0.2.0 (combat, shops/market, traffic, save/load, pixel UI) matches the design docs; nothing in docs/narrative/ contradicts it.
- **Debt deadline (review §5.1, P-11, C3):** Act 0 / M0 renamed **"Five Days"**; due at the end of in-game day 5, one grace extension (+2 days, +500 WKC) with a new Bertie line, and the final **"The Estuary"** card text with "Reload day 5" (STORY_BIBLE §4, §5, §7, §12; QUESTS M0).
- **Dock & Go without fuel (§5.4, P-30):** CITY §6.5 and §6.10 now show repair (80 WKC), patrol coffee (20 WKC) and night customers; pumps are decorative ("Fuel Temporarily Paused Pending Consultation"). RE-31 renamed "Repair Price Parade".
- **Fire Hall yard (§5.5, P-31):** cool-down spot (Wanted cool-down ×1.5 out of line of sight) in QUESTS CB-1 and CITY, replacing Heat −5.
- **Rejected proposals applied (§5.7):** SQ-M5 has no stipend (P-10); A2-4 and MG-1 use a flat Slim/Padded choice instead of the page-count mini-game (P-21); SQ-P9 is a dialogue choice (P-28).
- **QUESTS §7:** marked C1–C18 as resolved (history only). §6 points to the review verdicts.
- **15 Dec trends:** SQ-P15 The Diversified Trust of One, SQ-P16 Five Times the Rent (satire aimed at the councillor and the scheme, never the residents); RE-37 Sticker Recall, RE-38 One-Twelfth Mode (MVP), RE-39 The Blank Form Audit; proposals P-41 Green Sticker and P-42 One-Twelfth Mode. Counts: 39 events (18 MVP).
- **Left out of the briefing:** the stadium mass trial (too close to a real country's incarceration policy) and the compliance-officer upgrade (waits for Homolander's Q2 Paperwork vs Fraud).
- **Still pending from review §5:** headline length / neutral Courier (§5.2), Bertie's hidden story flag (§5.3), Pawn & Pals and the gun-licence gag (§5.6), RE-22/RE-28 text-only (§5.7, P-19), DEMOCRACY_NARRATIVE rebalance (§5.8), arrest penalties in mission text (§5.9).
- **Still open for Homolander:** Q1 mascot intensity, Q2 Paperwork vs Fraud, Q3 tone of Bertie's betrayal, Q4 Premium Pink.

## 2026-12-14 — v0.4.1 (end-of-day consolidation)
- **Design review landed on main:** the Game Designer's [docs/design/NARRATIVE_REVIEW_v0.2.md](../design/NARRATIVE_REVIEW_v0.2.md) v1.0 arrived with the release/v0.2.0 merge (commit 8cfcae0, after this morning's review). Verdicts: P-01..P-37 → 4 accept, 12 accept with changes, 16 defer, 4 reject (P-10, P-19, P-21, P-28), 1 void (P-16); D-01..D-24 → 6 accept, 9 accept with changes, 8 defer, 1 reject (D-21 local election).
- **Correction to the morning entry:** contradictions C1–C18 (QUESTS §7) are now all resolved in the design docs, including C7 (English names applied to GDD v0.3, SYSTEM_INFLUENCE v0.3 and README). QUESTS §7 still lists them as open until the next narrative pass.
- **Not yet reviewed by the Game Designer:** P-38..P-40, RE-34..RE-36 and SQ-P12..SQ-P14 (added this morning).
- **Pending narrative adjustments (review §5), for the next pass:**
  1. Debt deadline is **five** in-game days: rename M0 "Seven Days" → "Five Days", update the prologue, add the grace-extension line and "The Estuary" card text (P-11, C3).
  2. Daily headline lines ≤ 2 short lines; The Mizzle Courier is neutral until bought (P-01, C8).
  3. Bertie's betrayal on a hidden **story** flag, independent of Loyalty (P-25, A3-10, A4-6, C14).
  4. Dock & Go without fuel: repair, patrol coffee, night customers (P-30, CITY §6.5).
  5. Fire Hall yard = faster Wanted cool-down, not Heat −5 (P-31).
  6. Pawn & Pals fence and the Gwen Gunnerson licence chain are post-MVP; the Sprint 2 gun shop gets a one-line licence gag (P-33, P-34).
  7. Remove the participation stipend from SQ-M5 (P-10); RE-22/RE-28 stay text-only (P-19); A2-4 without the page-count mini-game (P-21); SQ-P9 as a dialogue choice (P-28).
  8. DEMOCRACY_NARRATIVE: rebalanced costs, automatic Sprint 2 coalition, no local election (D-21).
  9. Arrest penalties in mission text follow ECONOMY §7.
- **Still open for Homolander:** Q1 mascot intensity (docs assume medium), Q2 Paperwork vs Fraud, Q3 tone of Bertie's betrayal, Q4 Premium Pink.

## 2026-12-14 — v0.4 (morning review: 14 Dec trends)
- **Design docs:** no changes to docs/design/ since 13 Dec; open contradictions C1–C18 (QUESTS §7) unchanged. C7 (Portuguese names still in GDD/SYSTEM_INFLUENCE) still waits for the Game Designer.
- **RANDOM_EVENTS.md:** RE-34 Chatter Is Down (MVP, pager fallback), RE-35 Fence Season (MVP, City Hall barriers instead of housing; no protesters shown), RE-36 The Transparency Files (post-MVP). Counts now 36 events (17 MVP).
- **QUESTS.md:** SQ-P12 Slice the Cake (contract split under the audit threshold), SQ-P13 The Diplomatic Bag, SQ-P14 Five Stars (gig-crime app; Cartel violence only off screen as text). New proposals P-38 to P-40.
- **New names:** Chatter / ChatterPal / Chatty the Speech Bubble, Rolly the Roundabout, Consul Emeritus Bramwell Pouch, San Drizzle (fictional island), QuickGig.
- **Left out of the briefing:** the aristocrat/offshore-bank idea (too close to real people) and the death-sentence story.

## 2026-12-13 — v0.3 (request via the Producer)
- **CITY.md §6:** art-ready catalogue of police stations, fire stations, hospitals/clinics, shops, gas stations, the gun shop, party HQs, TV stations and the Parliament, with MVP vs post-MVP flags (MVP = Old Docks only; about 8 ambient buildings/props).
- **STORY_BIBLE.md §5.7, §6.6–6.8:** ten mission givers, five satirical parties (FFM, HHU, MFL, PFF, ESP), three TV stations (MizzleTV, AlarmNews 24, Public Channel One) and the Assembly. Default mascot intensity: medium (pending Homolander choices unchanged).
- **QUESTS.md §3b:** ten chains (30 missions): Bertie's Books, Crane Credentials, The Soup Licence, Corner Tax, Pressure Pending, The Waiting Room (MVP); Grant Gardening, Off the Record, Margin of Error, Form 12-G (post-MVP). New proposals P-30 to P-37; new contradictions C15 to C18.
- **RANDOM_EVENTS.md:** RE-30 to RE-33.
- **DEMOCRACY_NARRATIVE.md (new):** narrative side and mechanic proposals for parties, elections, polling, laws, party capture and the Pact of Honest Intent; compact proposal list D-01 to D-24 for the Game Designer. The Game Designer's SYSTEM_DEMOCRACY.md is not touched.
- **New names (no Portuguese predecessor):** Captain Chip Burnside, Dr. Penny Plaster, Pete Pumper, Pamela Pollster, Gwen Gunnerson, Hazel Sunbeam, Reginald Hallmark, Milton Markup, Rocky Bullhorn, Dr. Dana Metrics, Madam Speaker Hortense Gavel, Humphrey Hush, Wanda Workwell, Glimmer Glow; Lawful Arms & Paperwork Ltd., Harbour Health Centre, Old Docks Fire Hall, Dock & Go, Megaphone Barn, Hope Tower, Freedom Mall, Heritage House, Data Pavilion, AlarmNews 24, Public Channel One, Clickbait Media, Pretty Accurate Polls Ltd., Quorum Quail and the party mascots.

## 2026-12-13 — v0.2 (after Homolander's review)
**Decisions applied:**
1. **Tone B — absurdist cartoon** (theme park of virtue; mascots, parades, ribbon-cuttings; Victor is the only normal one). Tone guide, sample dialogue, quest and event flavour rewritten. Note for Art added (STORY_BIBLE §2.6).
2. **Cecily Haloway's fate** is the player's choice at the final Public Hearing (kept as branching; STORY_BIBLE §7.2).
3. **"Woke" appears only in the currency name Woke Coin (WKC).** Removed from all dialogue and jargon.
4. **Uncle Bertie Bonds betrays Victor in Act 4.** Foreshadowing clues B1–B10 in Acts 0–3; betrayal beat and consequences in STORY_BIBLE §7.5 and QUESTS A4-6.
5. **English naming everywhere** — characters, in-world terms, places and factions. Proposal P-16 reversed. Rename table below.
6. **Trends briefing of 13 Dec** folded in as fictional parodies in Tone B: The Stamp (SQ-M3, MVP), Conflict of Interest Commission (A2-9, RE-23), page-count Impact Grant + Impact Director (A2-4, RE-21), **Paperwork vs Fraud** system (P-17, A2-10, A2-11), Emergency Logistics (A3-9, RE-24), Premium Pink (A2-12, RE-27), plus lighter extras (Pluralism Score, Mizzle Oracle, Helpline, Fixed Bout, Penthouse Metadata, Organic Vinegar, Shelter Fund, visible odds, Mizzle-gram feed).

**Files changed:** STORY_BIBLE.md, CITY.md, QUESTS.md, RANDOM_EVENTS.md, CHANGELOG.md.
**Counts:** 29 random events (12 MVP), 29 mechanic proposals in QUESTS §6 (P-16 reversed), 14 GDD/SYSTEM_INFLUENCE contradictions or gaps in QUESTS §7.

### Rename table (old PT / GDD name → new EN name) — for the Game Designer to update the GDD, README and SYSTEM_INFLUENCE

| Type | Old name (PT / GDD) | New name (EN) |
| --- | --- | --- |
| Place | Porto-Bruma | **Port Mizzle** |
| District | Docas Velhas | **Old Docks** |
| District | Baixa | **Downtown** |
| District | Cinzeira | **The Cinders** |
| District | Colina da Assembleia | **Assembly Hill** |
| District | Alto do Farol | **Beacon Heights** |
| District | Quinta das Neblinas | **Misty Meadows** |
| Faction | Os Ferrugem | **The Rust Crew** |
| Faction | Os Correntes | **The Chains** |
| Faction / company | Grupo Farol | **Beacon Group** |
| Faction | Sindicato das Docas / Dock Syndicate (GDD) | **Dock Syndicate (unchanged)** |
| Faction | Cartel da Baixa / Downtown Cartel (GDD) | **Downtown Cartel (unchanged)** |
| Faction | Polícia Marítima Portuária (PMP, GDD: Harbor Police) | **Harbor Police (HPD)** |
| Faction | Unidade Anticorrupção (ACU) | **Anti-Corruption Unit (ACU, unchanged)** |
| Institution | AMEI (Agência Municipal para a Equidade e o Impacto) | **MOVE — Municipal Office for Virtue, Equity and Metrics** |
| Programme | Plano Maré Justa | **Fair Tide Plan (FTP)** |
| Term | A Indústria da Virtude | **The Virtue Industry** |
| Term | Selo de Virtude | **Virtue Seal** |
| Term | Subvenção de Impacto | **Impact Grant** |
| Term | Painel Participativo | **Participatory Panel** |
| Term | Relatório de Impacto | **Impact Report** |
| Term | Escuta Ativa | **Active Listening** |
| Term | Contribuição para a Inclusão | **Inclusion Contribution** |
| Outlet | Correio da Bruma | **The Mizzle Courier** |
| Outlet | Bruma Sem Filtro | **Mizzle Unfiltered** |
| Outlet | Rádio Estuário FM | **Estuary FM** |
| Outlet | BrumaTV | **MizzleTV** |
| Show | Jornal da Noite | **The Night Bulletin** |
| Show | Bom Dia, Estuário | **Good Morning, Estuary** |
| Location | Taberna Âncora Torta (GDD: Crooked Anchor) | **The Crooked Anchor** |
| Location | Armazém 4B (README) | **Warehouse 4B** |
| Location | Fornecedor do Cais (README) | **Dock Supplier** |
| Location | Praça / Bairro Operário | **the Square / Workers' Quarter** |
| Location | Câmara Municipal | **City Hall** |
| Location | Cozinha Solidária da Praça | **Square Soup Kitchen** |
| Location | Cooperativa Portuária | **Port Cooperative** |
| Group | Coletivo Ferrugem Criativa | **Creative Rust Collective** |
| Front | Espuma Fina (laundromat) | **Fine Foam** |
| Front | Chapa & Pintura (body shop) | **Panel & Paint** |
| Front | Maré Alta (restaurant) | **High Tide** |
| Company | Sequeira & Associados — Resiliência Estratégica | **Sleekman & Associates — Strategic Resilience** |
| Company | Correntes Talento & Logística, Lda. | **Chain Link Talent & Logistics Ltd.** |
| Organisation | Fundação Horizonte Plural | **Plural Horizons Foundation** |
| Organisation | Instituto Mar de Possibilidades | **Sea of Possibilities Institute** |
| Landmark | Cais Novo | **New Quay** |
| Landmark | Torre AMEI / Torre Farol | **MOVE Tower / Beacon Tower** |
| Landmark | Palácio da Assembleia | **Assembly Palace** |
| Landmark | Ministério da Coesão, Equidade e Narrativa | **Ministry of Cohesion, Equity and Narrative** |
| Meter | Condição do Bairro (my proposal P-05) | **Neighbourhood Condition** |
| Character | Vasco "Mãos Limpas" Mendes (protagonist) | **Victor "Clean Hands" Washburn** |
| Character | Tio Brito (Uncle Brito) | **Uncle Bertie Bonds** |
| Character | Mestre Rui | **Foreman Rudy Rigg** |
| Character | Rato | **Ratchet** |
| Character | Dona Ilda | **Mrs. Ida Ladle** |
| Character | Agente Sousa | **Officer Barry Blinkwell** |
| Character | Dra. Matilde Carvalhais | **Dr. Mathilda Grantham** |
| Character | Inês Valadares | **Iris Steadfast** |
| Character | Dra. Cecília Montenegro-Lage | **Director Cecily Haloway** |
| Character | Leopoldo Farol-Mendonça | **Lionel Beaconsfield** |
| Character | Dr. Álvaro Sequeira | **Dr. Alistair Sleekman** |
| Character | Comissário Anselmo Pires | **Commissioner Percy Pressley** |
| Character | A Tesoureira | **The Treasurer** |
| Character | Eurico Valente-Prata | **Eugene Silverlining** |
| Character | Sónia Beirão | **Sonia Sealwright** |
| Character | Dr. Gaspar Neves | **Gary Stakeholder** |
| Character | Presidente da Câmara Hélder Cordeiro-Neves | **Mayor Hector Ribbonsnip** |
| Character | Sebastião Gouveia | **Inspector Stanley Stampley** |
| Character | Vereador Nuno Taveira | **Councillor Norman Cone** |
| Character | Vereadora Sandra Pestana | **Councillor Sandra Safestreet** |
| Character | Dr. Rodrigo Lobo-Tavares | **Dr. Roderick Lobb** |
| Character | Lurdes Albuquerque | **MP Lorna Ballot** |
| Character | Filipe Bastos | **MP Phil Backbench** |
| Character | Fernando Castelo-Branco | **Minister Ferdinand Whitecastle** |
| Character | Beatriz Serra | **Prime Minister Beatrice Summit** |
| Character | Duarte Salgueiro | **Dudley Clickbait** |
| Character | Armando Quaresma | **Arnold Quill** |
| Character | Marta Vilar-Sousa | **Mandy Teleprompt** |
| Character | Zé Lopes | **Joe Morningside** |
| Character | Dona Ermelinda (trends briefing) | **Ethel Stampwell** |
| Mission | Sete Dias / O Dealer / O Fixer / O Lobista / O Estado | **Seven Days / The Dealer / The Fixer / The Lobbyist / The State** |
| Mission | Doze Carimbos | **The Stamp (SQ-M3)** |
| Mission | O Envelope | **The Envelope** |
| Proposal | P-16 (in-world Portuguese names for English-labelled entities) | **REVERSED: the rule is now English everywhere (see §12)** |

## 2026-12-13 — v0
- First draft of STORY_BIBLE.md, CITY.md, QUESTS.md, RANDOM_EVENTS.md and CHANGELOG.md (commit 01f4362).
