# Random Events

> **Status:** v0.7 draft — pending Homolander review  
> **Owner:** Narrator (narrative) · **Date:** 2026-12-18  
> **Read with:** [GDD_MVP.md](../design/GDD_MVP.md) · [SYSTEM_INFLUENCE.md](../design/SYSTEM_INFLUENCE.md) · [trends/2026-12-13.md](./trends/2026-12-13.md) · [trends/2026-12-14.md](./trends/2026-12-14.md) · [trends/2026-12-15.md](./trends/2026-12-15.md) · [trends/2026-12-16.md](./trends/2026-12-16.md) · [trends/2026-12-18.md](./trends/2026-12-18.md)  
> **Language rule (Homolander, 13 Dec 2026):** everything in docs/narrative/ is in English, including names of places, factions, characters and in-world terms. Old names appear only in the rename table (STORY_BIBLE §12). The currency stays **Woke Coin (WKC)**.  
> **Scope rule:** MVP = Old Docks only. Everything else is marked **post-MVP**. All numbers are placeholders for the Game Designer to tune.

---

## 1. Overview

- **42 events**: 19 for the MVP (Old Docks) and 23 post-MVP. Democracy-linked events (elections, polls, coalitions) are in [DEMOCRACY_NARRATIVE.md](./DEMOCRACY_NARRATIVE.md) §9 (DE-01 to DE-12).
- **Satire-linked events:** RE-01, RE-02, RE-03, RE-04, RE-05, RE-06, RE-07, RE-08, RE-09, RE-12, RE-13, RE-14, RE-15, RE-16, RE-18, RE-21, RE-22, RE-23, RE-24, RE-25, RE-26, RE-27, RE-28, RE-29, RE-30, RE-31, RE-32, RE-33, RE-34, RE-35, RE-36, RE-37, RE-38, RE-39, RE-40, RE-41, RE-42.
- **Trend-derived events** (from the 13 Dec briefing, fictional parodies): RE-21 (grant audit), RE-22 and RE-28 (truth regulator; text-only flavour since review P-19), RE-23 (commission), RE-24 (ambulance consequence), RE-25 (record seizure), RE-26 (shelter fund), RE-27 (drug-checking campaign). From the 14 Dec briefing: RE-34 (messaging-app outage), RE-35 (crowd barriers instead of housing), RE-36 (transparency files). From the 15 Dec briefing: RE-37 (sticker recall), RE-38 (budget by twelfths), RE-39 (blank-form grants). From the 16 Dec briefing: RE-40 (anti-corruption chief investigates herself). From the 18 Dec briefing: RE-41 (gold-plated recycling booth), RE-42 (marble helicopter).
- **Tone B:** events are loud and cartoonish (parades, mascots, ribbon-cuttings) with consequences that are real. The Chains (RE-20) is the only exception: serious, text-only. RE-22 and RE-28 are text-only flavour (one headline or ticker line, no effect on systems).
- Every event that touches numbers (patrols, prices, orders, Exposure, Loyalty) is a **PROPOSAL — needs Game Designer approval**; values are placeholders. Events that reuse an existing rule say so.
- Foundation needed for the MVP events: a small **city-event scheduler** (QUESTS §6 P-04) that applies temporary modifiers to patrols, prices and orders and shows a banner/headline.
- Content rules: no event mocks any group of people; no real people are named; no event involves trafficking except RE-20 (text only).

## 2. Event table

| ID | Name | Scope | Satire-linked |
| --- | --- | --- | :---: |
| RE-01 | No-Cars Inclusion Day | MVP | yes |
| RE-02 | Mandatory Workshop | MVP | yes |
| RE-03 | Youth Cheque Day | MVP | yes |
| RE-04 | Ribbon-Cutting at the Wall | MVP | yes |
| RE-05 | Form 27-B | MVP | yes |
| RE-06 | Debate Panel in the Square | MVP | yes |
| RE-07 | Conscience Hotline | MVP | yes |
| RE-08 | Artistic Blackout | MVP | yes |
| RE-09 | Phantom Roadworks | MVP | yes |
| RE-10 | The Compliance Auditor | MVP | no |
| RE-11 | Leaked Memo | post-MVP (Exposure) | no |
| RE-12 | Hero of Inclusion Award | post-MVP | yes |
| RE-13 | Seal Audit | post-MVP | yes |
| RE-14 | Public Consultation Process | post-MVP | yes |
| RE-15 | Rebranding Week | post-MVP | yes |
| RE-16 | Campaign Posters | post-MVP | yes |
| RE-17 | Informant Wavers | post-MVP | no |
| RE-18 | New Quay Gives Way | post-MVP (consequence) | yes |
| RE-19 | Neighbourhood Health Report | post-MVP (consequence of drugs) | no |
| RE-20 | Statement from The Chains (text only) | post-MVP (text only) | no |
| RE-21 | The Audit Finds No Purpose | post-MVP | yes |
| RE-22 | The Pluralism Score | post-MVP | yes |
| RE-23 | Commission Opening Day (Postponed) | post-MVP | yes |
| RE-24 | Siren Day Headlines | post-MVP (consequence) | yes |
| RE-25 | Record Seizure Press Conference | MVP | yes |
| RE-26 | The Shelter Fund Audit | post-MVP | yes |
| RE-27 | Drug-Checking Awareness Campaign | post-MVP | yes |
| RE-28 | Complaint to the Truth Regulator | post-MVP | yes |
| RE-29 | Parade of Pilots | MVP | yes |
| RE-30 | Fire Drill Day | MVP | yes |
| RE-31 | Repair Price Parade | MVP | yes |
| RE-32 | Party Row Poster War | MVP | yes |
| RE-33 | Mandatory Safety Briefing | post-MVP | yes |
| RE-34 | Chatter Is Down | MVP | yes |
| RE-35 | Fence Season | MVP | yes |
| RE-36 | The Transparency Files | post-MVP | yes |
| RE-37 | Sticker Recall | post-MVP | yes |
| RE-38 | One-Twelfth Mode | MVP | yes |
| RE-39 | The Blank Form Audit | post-MVP | yes |
| RE-40 | Who Watches the Watchers? | post-MVP | yes |
| RE-41 | The Golden Recycling Booth | MVP | yes |
| RE-42 | The Marble Helicopter | post-MVP | yes |

---

## 3. Details

### RE-01 — No-Cars Inclusion Day
- **Scope:** MVP · **satire-linked**
- **Trigger:** Once per in-game week, daytime; 20% chance when the player is in Old Docks.
- **Effect on systems:** Station Avenue is closed to cars for one in-game day and filled with a parade of giant pedestrians (mascots); HPD patrols reroute to Central Street and the Roundabout; pedestrian orders in the Square rise.
- **Flavour line (in-game):** Banner under Lumi the Lighthouse: "Today the street belongs to everyone. Except cars. And ambulances. Under review."
- **Notes / PROPOSAL:** PROPOSAL — patrol rerouting and order modifiers need the event scheduler (QUESTS §6 P-04). Placeholder: +15% orders at the Square, +25% patrols on Central Street.

### RE-02 — Mandatory Workshop
- **Scope:** MVP · **satire-linked**
- **Trigger:** Morning of a random in-game day (10% chance per day).
- **Effect on systems:** HPD patrols attend a bias workshop led by Clipboard Carl: 3 hours with half the patrol count. The player gets a quiet window; afterwards Commissioner Pressley holds a press conference and patrols return doubled for 1 hour.
- **Flavour line (in-game):** Poster: "Training Is the New Patrolling."
- **Notes / PROPOSAL:** PROPOSAL — needs Game Designer approval (patrol density modifier). Placeholder: −50% patrols for 90 s, +30% for the next 60 s.

### RE-03 — Youth Cheque Day
- **Scope:** MVP · **satire-linked**
- **Trigger:** When the player sells a lot in the north (Heat or order count above a threshold) or after a random timer.
- **Effect on systems:** The Rust Crew receive a Youth Grant and flood the Workers' Quarter with new bikes and a mural. Their interference on north deliveries rises for one in-game day, then falls when the grant "audit" arrives.
- **Flavour line (in-game):** Ratchet's receipt: "Grant: 12,000 WKC. Results: murals. Phase 1 of 3."
- **Notes / PROPOSAL:** PROPOSAL — extra Rust Crew spawns tied to the existing faction behaviour (GDD §5.2). Placeholder: +50% rival bikes for one in-game day.

### RE-04 — Ribbon-Cutting at the Wall
- **Scope:** MVP · **satire-linked**
- **Trigger:** Random daytime event on Station Avenue (once per in-game day max).
- **Effect on systems:** Mayor Hector Ribbonsnip cuts a ribbon on a 40 m bike lane that ends at a wall, with giant scissors and a marching band of inflatables. Crowds and extra patrols near the HPD Station; customers cluster in the Square.
- **Flavour line (in-game):** Mayor: "This bike lane connects nothing to nowhere, safely."
- **Notes / PROPOSAL:** PROPOSAL — crowd density and patrol modifiers; placeholder +20% civilians near the station.

### RE-05 — Form 27-B
- **Scope:** MVP · **satire-linked**
- **Trigger:** Random morning; 10% chance per day.
- **Effect on systems:** The Dock Supplier closes for half a day because "Form 27-B has not been countersigned". Raw material price rises at the Syndicate in the meantime.
- **Flavour line (in-game):** Sign on the Supplier's door: "We will reopen as soon as the form reopens."
- **Notes / PROPOSAL:** PROPOSAL — temporary raw-material price modifier. Placeholder +15% for 1 in-game day.

### RE-06 — Debate Panel in the Square
- **Scope:** MVP · **satire-linked**
- **Trigger:** Random midday; once per in-game week.
- **Effect on systems:** A panel "Future of the Docks" blocks the Square with chairs, a stage and a giant Suggestion Box float. Many witnesses: sales in the Square add extra Heat, but orders there increase; Mrs. Ladle's cart is pushed off to the side.
- **Flavour line (in-game):** Facilitator: "Let us all agree to disagree, in writing."
- **Notes / PROPOSAL:** PROPOSAL — witness Heat modifier on one POI; placeholder +10 Heat per sale in the Square, +25% orders.

### RE-07 — Conscience Hotline
- **Scope:** MVP · **satire-linked**
- **Trigger:** Each time a sale is seen by a civilian (not an officer) in a crowded zone.
- **Effect on systems:** 5% chance a civilian calls the HPD tip line: Level 1 only if a patrol is within range; otherwise a small Heat bump.
- **Flavour line (in-game):** Poster with Officer Wagsworth: "If you see something, feel something, and say something."
- **Notes / PROPOSAL:** PROPOSAL — civilian witness check; placeholder 5% and +10 Heat.

### RE-08 — Artistic Blackout
- **Scope:** MVP · **satire-linked**
- **Trigger:** Random night; 10% chance.
- **Effect on systems:** City Hall cuts street lighting to fund a "light-art installation" (a single flashlight on a stand). The district is darker; police see less far and patrols slow down; the player's lights show more.
- **Flavour line (in-game):** Banner: "Creative Darkness — Phase 2 of 9."
- **Notes / PROPOSAL:** PROPOSAL — vision radius and patrol speed modifiers; placeholder −30% police vision, −10% speed.

### RE-09 — Phantom Roadworks
- **Scope:** MVP · **satire-linked**
- **Trigger:** Random event on a road with a MOVE banner.
- **Effect on systems:** A cone and a banner close the road for "requalification". No workers appear (one mascot cone watches). The player has to re-route; alleys become more valuable.
- **Flavour line (in-game):** Banner: "Works in progress (to begin)."
- **Notes / PROPOSAL:** PROPOSAL — temporary road blocking; placeholder one road for 2 in-game days.

### RE-10 — The Compliance Auditor
- **Scope:** MVP
- **Trigger:** Random morning near Warehouse 4B; once per week.
- **Effect on systems:** A MOVE auditor with Clipboard Carl visits the street. The player must not enter or leave 4B for 60 seconds, or stock is checked and the auditor writes a (comic) fine.
- **Flavour line (in-game):** Auditor: "This is a proximity audit. We will return in 2031."
- **Notes / PROPOSAL:** PROPOSAL — placeholder fine 100 WKC or +10 Heat if caught carrying stock; interacts with hideout safety rules (GDD §4.3).

### RE-11 — Leaked Memo
- **Scope:** post-MVP (Exposure)
- **Trigger:** Exposure ≥ 20 (Rumours) with a bought contact; random scandal (+10 to +25) per SYSTEM_INFLUENCE §4.1.
- **Effect on systems:** The Mizzle Courier publishes a memo linking the player's contact to a front. Exposure rises. The player can bury the story with a bought outlet (cooldowns apply).
- **Flavour line (in-game):** Headline: "Internal Note on 'Strategic Partnership' Raises Questions."
- **Notes / PROPOSAL:** Uses existing Exposure rules; the specific headline set is flavour.

### RE-12 — Hero of Inclusion Award
- **Scope:** post-MVP · **satire-linked**
- **Trigger:** Exposure ≥ 20 and at least one front or benefactor front.
- **Effect on systems:** Beacon Group offers the player a plaque for a donation, presented by Sally the Seal. Existing rule: donation of 10,000 WKC = −5 Exposure (SYSTEM_INFLUENCE §4.1). Gala appearance adds Public Reputation.
- **Flavour line (in-game):** Invitation: "Come and receive an award you have already paid for."
- **Notes / PROPOSAL:** Uses existing donation rule; only the event wrapper is new.

### RE-13 — Seal Audit
- **Scope:** post-MVP · **satire-linked**
- **Trigger:** After the first front is opened; random weekly.
- **Effect on systems:** The Sea of Possibilities Institute offers a Virtue Seal for the front: pay a fee and skip random inspections for 3 days.
- **Flavour line (in-game):** "Everything certified, except the things that matter."
- **Notes / PROPOSAL:** PROPOSAL — Virtue Seal (QUESTS §6 P-07). Placeholder fee 5,000 WKC.

### RE-14 — Public Consultation Process
- **Scope:** post-MVP · **satire-linked**
- **Trigger:** A law is submitted for votes.
- **Effect on systems:** The law is delayed by an extra in-game day for "public consultation"; fast-track for a fee.
- **Flavour line (in-game):** Notice: "The decision has already been taken. The consultation is here to validate it."
- **Notes / PROPOSAL:** PROPOSAL — law delay (QUESTS §6 P-08). Placeholder +1 day, fast-track 10% of passage cost.

### RE-15 — Rebranding Week
- **Scope:** post-MVP · **satire-linked**
- **Trigger:** Random event in Downtown; once per in-game month.
- **Effect on systems:** City Hall renames streets and departments, with a parade of new logos. Public offices close for a day: contact payments cannot be processed that day, so Loyalty is not penalised for a missed payment on the closure day.
- **Flavour line (in-game):** New sign: "Active Listening Avenue (formerly Station Avenue)."
- **Notes / PROPOSAL:** PROPOSAL — grace rule for payments; placeholder one day per month.

### RE-16 — Campaign Posters
- **Scope:** post-MVP · **satire-linked**
- **Trigger:** Election cycle (Tier 3).
- **Effect on systems:** Campaign funding window opens (50,000–200,000 WKC); posters change the city's look. MPs without funding may lose their seat.
- **Flavour line (in-game):** Poster: "Change! (With the same people.)"
- **Notes / PROPOSAL:** Uses existing Campaign Funding rule (SYSTEM_INFLUENCE §3.3).

### RE-17 — Informant Wavers
- **Scope:** post-MVP
- **Trigger:** A contact has Loyalty 20–39 (Suspicious).
- **Effect on systems:** 10%/day chance the contact demands an extra payment under threat (existing rule §4.2); a short narrative scene gives the choice: pay, threaten (+20 immediately, −2/day) or cut ties.
- **Flavour line (in-game):** Message: "I need help with something. Urgent. Partnership."
- **Notes / PROPOSAL:** Uses existing Loyalty rules; only the scene is new.

### RE-18 — New Quay Gives Way
- **Scope:** post-MVP (consequence) · **satire-linked**
- **Trigger:** The rigged harbour-works contract (A4-2) was taken and some in-game days have passed.
- **Effect on systems:** Part of the New Quay in The Cinders and the Old Docks waterfront collapses on a rainy night, during the third inauguration ceremony: roads closed, Exposure rises, headlines hit. Old Docks changes visually.
- **Flavour line (in-game):** Headline: "Award-Winning Quay Gives Way in Under a Year."
- **Notes / PROPOSAL:** PROPOSAL — Exposure +15 (placeholder), map variant for Art.

### RE-19 — Neighbourhood Health Report
- **Scope:** post-MVP (consequence of drugs)
- **Trigger:** Neighbourhood Condition (P-05) gets worse after sustained sales of Rust Dust or Harbor Ice in one district.
- **Effect on systems:** A non-graphic report says the district's clinics and services are stretched; some customers vanish from the order list; Heat rises for a few days.
- **Flavour line (in-game):** Headline: "Workers' Quarter Health Centre: Longest Queue of the Year."
- **Notes / PROPOSAL:** PROPOSAL — district condition meter (QUESTS §6 P-05); placeholders.

### RE-20 — Statement from The Chains (text only)
- **Scope:** post-MVP (text only)
- **Trigger:** The Cinders is unlocked and the player has not dismantled the faction; weekly while ignored.
- **Effect on systems:** Text-only: a newspaper item or message reporting official inaction. **No sprites, no scenes, no audio, no victims shown, no mascots or jokes. Nothing to profit from.** Each ignored week the faction's "territory" marker grows on the map and Conscience falls (SYSTEM_INFLUENCE §6).
- **Flavour line (in-game):** Short and serious: "Authorities 'monitoring the situation'."
- **Notes / PROPOSAL:** Uses existing §6 rule (Ignore → faction grows, Conscience −20).

### RE-21 — The Audit Finds No Purpose
- **Scope:** post-MVP · **satire-linked**
- **Trigger:** The player has received an Impact Grant (A2-4); 15% chance per in-game week.
- **Effect on systems:** An auditor arrives and finds "no explicit purpose" for the player's grant. The auditor is satisfied, because neither does anyone else's. The player can pay a "review fee" to close the file; otherwise Exposure rises slightly.
- **Flavour line (in-game):** Auditor: "No explicit purpose. Perfect. Consistent with the rest of the portfolio."
- **Notes / PROPOSAL:** PROPOSAL — placeholder fee 1,000 WKC or Exposure +4.

### RE-22 — The Pluralism Score
- **Scope:** post-MVP · **satire-linked** · **text-only flavour** (review P-19: rejected as a system)
- **Trigger:** A Mizzle Courier story about the player's operation runs (any headline that already raises Exposure under the existing Media rules, SYSTEM_INFLUENCE §8); at most once per in-game week.
- **Effect on systems:** **None of its own.** One extra line appears under the headline card: the Official Truth Regulator (OTR) has "rated" the article with smiley faces. There is no pluralism score, no bribe option and no Heat or Exposure change; the story's Exposure is handled only by the existing Exposure and Media Control rules.
- **Flavour line (in-game):** "OTR Rates Article Three Smiley Faces out of Five. Regulator of Truth Investigated for Running a Side Business in Truth."
- **Notes:** Text-only per [NARRATIVE_REVIEW_v0.2.md](../design/NARRATIVE_REVIEW_v0.2.md) §2 (P-19 rejected: it duplicates Exposure and Media Control). Needs only a headline string; no new system, no numbers.

### RE-23 — Commission Opening Day (Postponed)
- **Scope:** post-MVP · **satire-linked**
- **Trigger:** The Conflict of Interest Commission has been "being installed" for 30 in-game days.
- **Effect on systems:** The Commission announces it will open next month. A new form is required. The player's "installation fee" is renewed. No investigation occurs.
- **Flavour line (in-game):** Sign on the scaffolding: "Opening Soon (Phase 1 of 11)."
- **Notes / PROPOSAL:** Uses P-22 (installation fee); numbers placeholders.

### RE-24 — Siren Day Headlines
- **Scope:** post-MVP (consequence) · **satire-linked**
- **Trigger:** Hospital Waiting List ≥ 10 (Emergency Logistics, A3-9).
- **Effect on systems:** The Courier blames the player's operation; Exposure +10; a rival councillor demands an inquiry; waiting-list banner appears over St. Gullible's General.
- **Flavour line (in-game):** Headline: "Waiting List for Ambulance Is 6 Hours; for the Shipment, 20 Minutes."
- **Notes / PROPOSAL:** PROPOSAL — Hospital Waiting List counter (QUESTS §6 P-20).

### RE-25 — Record Seizure Press Conference
- **Scope:** MVP · **satire-linked**
- **Trigger:** Random midday near the HPD Station, once per in-game week.
- **Effect on systems:** Officials pose in front of seized sacks and announce a "record". Street prices rise for the day, so the player's stock is worth more; patrols cluster near the station for the photo.
- **Flavour line (in-game):** Headline: "Authorities Seize Record Amount of Chemicals; Street Prices Rise to Celebrate."
- **Notes / PROPOSAL:** PROPOSAL — +10% sale price for one in-game day, +20% patrols near the station.

### RE-26 — The Shelter Fund Audit
- **Scope:** post-MVP · **satire-linked**
- **Trigger:** Random event in Downtown once per in-game month.
- **Effect on systems:** City Hall's flagship **Shelter Fund** (renamed every year; run by a consultancy that bills for dashboards) is audited. The auditor asks for outcome data and is offered a veto. Exposure for the player is unaffected; headlines run for a day.
- **Flavour line (in-game):** Headline: "City Spends Record on Plan; Refuses Audit Because 'Similar Measures Already Exist'."
- **Notes / PROPOSAL:** Flavour; needs only the headline set.

### RE-27 — Drug-Checking Awareness Campaign
- **Scope:** post-MVP · **satire-linked**
- **Trigger:** Premium Pink sold (A2-12) and a benefactor front exists.
- **Effect on systems:** An NGO runs a drug-checking awareness campaign funded by the player's own front company. Existing donation rule applies (10,000 WKC = −5 Exposure) but customers distrust the product for 2 days.
- **Flavour line (in-game):** Poster: "Know what you take: pink is not a flavour."
- **Notes / PROPOSAL:** PROPOSAL — customer distrust modifier; placeholder −20% demand for 2 days.

### RE-28 — Complaint to the Truth Regulator
- **Scope:** post-MVP · **satire-linked** · **text-only flavour** (review P-19: rejected as a system)
- **Trigger:** The player owns a TV outlet (M4) and a rival owns another; at most once per in-game month.
- **Effect on systems:** **None of its own.** A news-ticker line reports that the rival channel has complained to the OTR about the player's "excessive airtime" and that the OTR has opened a review. The review never ends. No fee, no Exposure change, no effect on airtime.
- **Flavour line (in-game):** Complaint: "Too much airtime, in a city with too much airtime." One month later: "OTR Extends Review to Review the Review."
- **Notes:** Text-only per [NARRATIVE_REVIEW_v0.2.md](../design/NARRATIVE_REVIEW_v0.2.md) §2 (P-19 rejected). Replaces the earlier placeholder "pluralism correction fee" (15,000 WKC or Exposure +5). Needs only two ticker strings.

### RE-29 — Parade of Pilots
- **Scope:** MVP · **satire-linked**
- **Trigger:** Random daytime; once per in-game week on Station Avenue.
- **Effect on systems:** A parade of floats (Giant Suggestion Box, Inflatable Bike Lane, Eleven Phases Float) crosses Station Avenue slowly. Floats block the road but provide cover from patrol line of sight; patrols have to reroute.
- **Flavour line (in-game):** Float sign: "Pilot Programme No. 112 — Launch Postponed."
- **Notes / PROPOSAL:** PROPOSAL — floats as moving obstacles and cover (needs the event scheduler P-04 and Art).

### RE-30 — Fire Drill Day
- **Scope:** MVP · **satire-linked**
- **Trigger:** Random afternoon; once per in-game week.
- **Effect on systems:** Captain Chip Burnside holds a public fire drill: Central Street is blocked by the fire truck and cones, with Sparky the Safety Salamander handing out leaflets. Patrols re-route; customers cluster around the Fire Hall.
- **Flavour line (in-game):** Banner: "Fire Safety Drill: Please Evacuate the Concept of Fire."
- **Notes / PROPOSAL:** PROPOSAL — road block and patrol modifiers (event scheduler P-04); placeholder: +20% patrols on Central Street, +10% orders at the Square.

### RE-31 — Repair Price Parade
- **Scope:** MVP · **satire-linked**
- **Trigger:** Random morning at the Dock & Go gas station; 10% chance per day.
- **Effect on systems:** Pete Pumper adds an "Inclusion Levy" to the repair and coffee board (there is no fuel in the game, P-30); a small parade of angry mascots forms. Patrols come to calm things down; stock in the area is easier to hide among the crowd.
- **Flavour line (in-game):** Price board: "Repair 80 WKC + 1 WKC Inclusion Levy + 1 WKC Levy Explanation Fee. Coffee: still 20."
- **Notes / PROPOSAL:** PROPOSAL — local patrol attraction; placeholder: +30% patrols at Dock & Go, −10% elsewhere on the east side for 1 in-game hour.

### RE-32 — Party Row Poster War
- **Scope:** MVP · **satire-linked**
- **Trigger:** Random during the (cosmetic) campaign period or once per in-game week.
- **Effect on systems:** Canvassers from the five parties fill the Workers' Quarter with mascot pins and posters. Orders rise (people are out), but canvassers act as witnesses: sales in crowded spots add Heat. The Rust Crew tear down posters for money.
- **Flavour line (in-game):** Poster: "Vote Early. Vote Often. Vote With Feeling (Not Provided)."
- **Notes / PROPOSAL:** PROPOSAL — witness Heat modifier; placeholder +10 Heat per sale near canvassers, +15% orders.

### RE-33 — Mandatory Safety Briefing
- **Scope:** post-MVP · **satire-linked**
- **Trigger:** The player holds a firearms licence chain item (GG chain).
- **Effect on systems:** The Assembly mandates a yearly safety briefing; Lawful Arms & Paperwork Ltd. is closed for 1 in-game day for staff training. Safety Sam the Sensible Owl appears on every screen. Grounded: no violence is celebrated.
- **Flavour line (in-game):** Poster: "Safety First. Safety Second. Safety Always. Form 12-G."
- **Notes / PROPOSAL:** PROPOSAL — shop closure; placeholder 1 day.

### RE-34 — Chatter Is Down
- **Scope:** MVP · **satire-linked** (trend 14 Dec: global messaging outage + platform banning rival assistants)
- **Trigger:** 8% chance per in-game day; at most once per in-game week. Never during M2 (Hot Delivery) or M3.
- **Effect on systems:** Chatter, the city's only messaging app (its terms of service ban every assistant bot except its own, "ChatterPal"), goes down for 1 in-game hour. No new phone orders arrive; orders already accepted stay valid. Old customers fall back to the **pager** (GDD §2 step 3: "Phone / Pager in the HUD"): fewer orders, but they pay more. When Chatter comes back, the queued orders arrive in one burst.
- **Flavour line (in-game):** Status page with Chatty the Speech Bubble mascot asleep: "Chatter is taking a moment of reflection. Your messages are safe with us. We are also reading them."
- **Notes / PROPOSAL:** PROPOSAL — pager fallback for orders (QUESTS §6 P-39) and the event scheduler (P-04). Placeholders: 0 phone orders for 1 in-game hour; pager orders at half the normal rate, +15% WKC per order; burst of 3 orders on restore. Useful QA stress test of the order system. No real company or person is parodied by name.

### RE-35 — Fence Season
- **Scope:** MVP · **satire-linked** (trend 14 Dec: city hall fences a square instead of fixing housing)
- **Trigger:** Random morning; 15% chance per in-game day, at most once per in-game week.
- **Effect on systems:** City Hall rings the Square with "300 metres of brand-new crowd barriers, ahead of a protest scheduled for January". Mayor Hector Ribbonsnip cuts a ribbon on the first barrier; the Fair Tide Plan housing poster next to it gets a sticker: "Postponed to next term". For one in-game day the barriers close the 2-tile alley beside the Square (an escape route) and push the Square drop-off points to its edge. Loose barrier panels can be loaded into a vehicle and sold back to City Hall's contractor at the Dock Supplier yard: the council buys its own fences back at triple price.
- **Flavour line (in-game):** The Mizzle Courier: "Port Mizzle Inaugurates 300 Metres of New Barriers; Housing Plan Postponed to Next Term."
- **Notes / PROPOSAL:** The target is City Hall's spending priorities, never people who protest: **no protesters appear** and the square stays empty all day (the joke). PROPOSAL — needs non-product cargo (P-02) and the event scheduler (P-04). Placeholders: 1 alley closed for 1 in-game day; max 4 panels per trip (Whale van only), 25 WKC each, Heat +0 ("civic recycling"), selling more than 12 panels in a day adds +10 Heat.

### RE-36 — The Transparency Files
- **Scope:** post-MVP (Downtown / Assembly Hill) · **satire-linked** (trend 14 Dec: court blocks release of aid-agency files)
- **Trigger:** The player has at least one Tier 2 contact and either an Impact Grant (A2-4) or a media outlet (M2+); once per in-game month.
- **Effect on systems:** The Ministry of Cohesion, Equity and Narrative announces it will publish the grant files of every NGO "on a schedule" (always the week before a vote). A court freezes the release. For one night the box of unredacted files sits in a courthouse van. The player chooses: **steal and auction it** to the highest bidder (a party, the Plural Horizons Foundation or The Mizzle Courier) → WKC, Exposure up; **steal and shred only the pages naming the player's front** → Exposure down, Heat up; **ignore it** → the files leak anyway and one random contact suffers a scandal.
- **Flavour line (in-game):** Headline: "Government Releases Transparency Files; Court Orders Transparency About Releasing Them."
- **Notes / PROPOSAL:** Satire hits both sides: the ministry that times leaks for damage and the foundations whose grant books cannot survive daylight. No real agencies or people. Uses existing rules where possible: the ignore branch is a random scandal (SYSTEM_INFLUENCE §4.1, +10 to +25). PROPOSAL placeholders: auction 20,000–40,000 WKC (dirty money) and Exposure +8; shred branch Exposure −5 and Heat +10.

### RE-37 — Sticker Recall
- **Scope:** post-MVP (needs P-41 Green Sticker) · **satire-linked** (trend 15 Dec: bribes at vehicle-inspection centres)
- **Trigger:** The player has bought at least one bribed green sticker; 10% chance per in-game day.
- **Effect on systems:** The inspector who sold the stickers is arrested mid-shift, live on MizzleTV. Every sticker he issued that week is void: those cars count as "hot" at checkpoints again until re-inspected (honestly, or at a new inspector with a higher price).
- **Flavour line (in-game):** Headline: "Inspector Approved Tank as 'Light Passenger Vehicle'; Tank Owner 'Very Satisfied'."
- **Notes / PROPOSAL:** Depends on QUESTS §6 P-41. Placeholder: re-inspection bribe +50% for 3 in-game days.

### RE-38 — One-Twelfth Mode
- **Scope:** MVP (Old Docks; city-wide later) · **satire-linked** (trend 15 Dec: a budget stuck on the head of state's desk; spending by monthly twelfths)
- **Trigger:** Once per run, after M2; or on a random in-game day after day 3.
- **Effect on systems:** The city budget is "under review", so public services run at one twelfth: one traffic light in twelve works (the rest blink amber), the bus stops coming, and HPD patrols are reduced for one in-game day — a crime window. The catch: at midnight the budget passes with a "catch-up policing" line and patrols come back doubled for 1 in-game hour.
- **Flavour line (in-game):** Headline: "City Runs at One Twelfth; Residents Report No Noticeable Difference."
- **Notes / PROPOSAL:** QUESTS §6 P-42. Placeholder: −50% patrols for one in-game day, then +100% for one in-game hour. Uses existing patrol tuning; no new system.

### RE-39 — The Blank Form Audit
- **Scope:** post-MVP (Downtown; needs P-06 Impact Grant) · **satire-linked** (trend 15 Dec: grants approved with blank applications)
- **Trigger:** The player has an approved Impact Grant (A2-4); 15% chance per in-game week.
- **Effect on systems:** The Inclusive Resilience Fund discovers it approved the player's application with the "impact narrative" box left empty. An auditor arrives. The player chooses (dialogue, no mini-game, per P-21): **fill the box with jargon** (a bribe to the clerk, WKC) → audit passes; **claim the box was "optional"** → 50% the Fund agrees and makes it optional for everyone, 50% Exposure up; **return the money** → Exposure down, grant lost.
- **Flavour line (in-game):** Headline: "Grant Office Announces Application Form Is Now Optional, Including the Form."
- **Notes / PROPOSAL:** Placeholders: clerk bribe 800 WKC; Exposure +5 on the failed bluff; Exposure −3 on repayment.

### RE-40 — Who Watches the Watchers?
- **Scope:** post-MVP (Old Docks HPD station; needs a bought HPD contact, SYSTEM_INFLUENCE §3.1) · **satire-linked** (trend 16 Dec: the head of a police anti-corruption unit arrested for corruption)
- **Trigger:** The player has at least one bought HPD contact; 10% chance per in-game week.
- **Effect on systems:** Inspector Prudence Spotless, head of HPD Internal Affairs (and quietly on the player's payroll), opens an investigation into Internal Affairs, leads it herself and clears herself in one afternoon. For that in-game day the evidence locker is "being reorganised". The player chooses: **buy the locker contents** (WKC) → one pending case file disappears; **leak the story** to The Mizzle Courier → Spotless is suspended and the player loses her as a contact; **do nothing** → no effect.
- **Flavour line (in-game):** Headline: "Anti-Corruption Chief Investigates Herself, Finds Everything in Order."
- **Notes / PROPOSAL:** Placeholders: locker 1,500 WKC and Exposure −5; leak Exposure −3 and the contact lost; buying the locker adds +1 to the "paper trail" the ACU can find later. Uses existing contact and Exposure rules; no new system.

### RE-41 — The Golden Recycling Booth
- **Scope:** MVP (Old Docks, Roundabout) · **satire-linked** (trend 18 Dec: EU-funded recycling kiosks bought at several times the normal price)
- **Trigger:** Once, the first in-game morning after M2 is complete; the booth then stays as a permanent prop. Afterwards, 10% chance per in-game week of a "re-inauguration".
- **Effect on systems:** City Hall installs a **Smart Inclusive Recycling Booth** at the Roundabout: a painted tin shack with a broken QR code and a lid that does not open. A plaque states its price: 300,000 WKC. The ribbon-cutting (mascots, a brass band of three) pulls patrols for 1 in-game hour. After the event the booth is ordinary cover that blocks patrol line of sight (existing cover rule).
- **Flavour line (in-game):** Headline: "City Opens 300,000 WKC Smart Bin; Lid Still Doesn't Open."
- **Notes / PROPOSAL:** Placeholders: +20% patrols at the Roundabout and −10% on the rest of the east side for 1 in-game hour during the ceremony. Needs the event scheduler (QUESTS §6 P-04) and one Art prop (CITY §5, item 2b). The booth as a laundering front and dead drop is post-MVP proposal **P-45** (QUESTS §6). The joke is the procurement, never the people who recycle.

### RE-42 — The Marble Helicopter
- **Scope:** post-MVP (Downtown, City Hall roof helipad) · **satire-linked** (trend 18 Dec: no-bid contracts that included a luxury aircraft with a marble shower)
- **Trigger:** The player owns a newspaper (M2 or higher) or has met Iris Steadfast; 10% chance per in-game month.
- **Effect on systems:** The HPD signs a no-bid 900,000 WKC contract for a "rapid-response patrol helicopter" with a minibar and a marble bathroom. It never flies: the marble is too heavy. The player chooses: **photograph it** for The Mizzle Courier (WKC bounty; the headline hurts the HPD, which patrols harder for a few days out of spite); **raid the minibar** (a crate of champagne to sell; seen = Wanted level 1); or **ignore it**.
- **Flavour line (in-game):** Headline: "Police Helicopter Grounded: Marble Shower Exceeds Take-off Weight."
- **Notes / PROPOSAL:** Placeholders: photo +800 WKC, Exposure −2, HPD patrols +10% city-wide for 3 in-game days; minibar +600 WKC, Heat +10 if seen. Uses existing Wanted, Heat and Exposure rules; no new system. Satire aimed at procurement and the police brass, not at officers on patrol.
