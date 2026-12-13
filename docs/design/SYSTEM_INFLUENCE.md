# System: Influence Network (Corruption & Political Power)

> **Version:** 0.3 (Design — Phase 4; Sprint 2 uses only the Exposure meter, see SYSTEM_DEMOCRACY §7.3) · English edition  
> **Changelog:** v0.3 (2026-12-13) — all names in English (STORY_BIBLE §12); a bought MP now controls a **bloc of 5–10 seats** in the 100-seat Assembly (laws need 51 seats, fixes C15) and Tier 3 costs rebalanced to the WKC curve (SYSTEM_DEMOCRACY §7.1); Tier 4 unlock made reachable (C9); Uncle Bertie Bonds's betrayal documented as a scripted exception to the informant rule (C14); The Mizzle Courier role clarified (C8); M4 TV can target MizzleTV or AlarmNews 24 (C16).  
> **Owner:** Game Designer & Narrative  
> **Linked to:** [`GDD_MVP.md`](./GDD_MVP.md) (Section 9) · Wanted System (Heat 0–100) · Economy · Factions  
> **Status:** Approved by Homolander for Phase 4. Do not implement before the MVP is closed.  
> **v0.2:** Added the Media Control subsystem (§8) and tightened the content rules (§6) following QA notes.

---

## 1. Vision & Design Goal

The **Influence Network** is the player's "second empire": after taking over the street through production and distribution, Victor starts buying **people with power**. Dirty money no longer just pays for upgrades; it buys **the rules of the game** (fewer patrols, softer laws, temporary immunity).

**Pillars:**
1. **Money → Power → Money:** every tier converts capital into systemic advantages that speed up the core loop.
2. **Power has an ongoing cost:** bought politicians demand recurring payments (Loyalty) and draw attention (Exposure). The higher you go, the more expensive and fragile it gets.
3. **A spectacular fall is possible:** a badly managed network collapses in a chain reaction (scandal → informant → raid). This creates late-game tension, not just numbers going up.
4. **Choices that matter:** moral decisions change reputation, available factions and the ending.

---

## 2. Overview of the 4 Tiers

| Tier | Name | Unlock | Upfront Investment | Recurring Cost (per in-game day) | Main Gain | Base Exposure / Contact |
| :---: | --- | --- | ---: | ---: | --- | :---: |
| **1** | **Street** | End of MVP (Dockmaster) | 500 WKC / officer | 75 WKC / officer | −Heat, raid warnings | +2 / day |
| **2** | **City Hall** | 3 officers bought + 25,000 WKC capital | 8,000 WKC / contact | 600 WKC / contact | Laundering through front businesses, −patrols per zone | +5 / day |
| **3** | **Parliament** | 2 City Hall contacts + 1 active front + 150,000 WKC laundered | 15,000 WKC (lobbyist) / 20,000 WKC (MP, 1 bloc) | 600–800 WKC / contact | Owned Assembly blocs, laws that change the economy, fake documents scheme | +10 / day |
| **4** | **Government** | 3 laws passed + Exposure < 40 **at the moment of purchase** (see §3.4) | 400,000 WKC (minister) | 25,000 WKC | Temporary immunity, rigged contracts, operations against rivals, 1 decree per election cycle | +18 / day |

> **Scale note:** 1 in-game day = 8 real minutes (GDD §2). Values assume that in Phase 4 the player earns 5,000–20,000 WKC/day across districts 2–4. Numbers are initial targets to tune with QA.

---

## 3. Tier Details

### 3.1 Tier 1 — Street (Patrol Officers)

**Fantasy:** "Officer Barry Blinkwell looks the other way when you drive by."

| Action | Cost | Effect |
| --- | ---: | --- |
| Buy a patrol officer (up to 5 per district) | 500 WKC + 75 WKC/day | Their patrol ignores sales at level 0; Heat gained on their route is reduced by **−30%** |
| Emergency bribe (during a Lv. 1 chase) | 200 WKC | Clears Level 1 instantly if the bought officer is nearby |
| Raid warning | Included | Phone message 60 s before a hideout raid; gives time to move stock |

- **Estimated gain:** −25 to −40% average daily Heat and almost no raid confiscations.
- **Risk:** if a bought officer is caught (Exposure event), they become a **witness** and raise the district's base Heat by +10 for 3 days.

### 3.2 Tier 2 — City Hall (Councillors & Inspectors)

**Fantasy:** "Your laundromat has its licence, its permit and its inspections all up to date."

| Contact | Cost | Effect |
| --- | ---: | --- |
| **Licensing Inspector** | 8,000 WKC + 600 WKC/day | Lets you open **front businesses** without random inspections |
| **Urban Planning Councillor** | 12,000 WKC + 900 WKC/day | Pick 1 zone in the district with **−40% patrols** ("roadworks", "traffic rerouting") |
| **Public Safety Councillor** | 15,000 WKC + 1,100 WKC/day | Delays raids by +1 day; caps Wanted Level 3 at 2 inside the district |

**Front Businesses (money laundering):**

| Front | Purchase | Laundering Capacity / day | "Clean" Rate | Extra Exposure |
| --- | ---: | ---: | :---: | :---: |
| "Fine Foam" Laundromat | 20,000 WKC | 3,000 WKC | 85% | +1/day |
| "Panel & Paint" Body Shop | 35,000 WKC | 6,000 WKC | 80% | +2/day |
| "High Tide" Restaurant | 60,000 WKC | 12,000 WKC | 75% | +3/day |

- Dirty money above **50,000 WKC unlaundered** adds **+1 Exposure per 10,000 WKC** per day ("suspicious lifestyle").
- Laundered money is required to buy Tier 3 and 4 contacts (politicians don't take suitcases of cash).

### 3.3 Tier 3 — Parliament (MPs & Lobbyists)

**Fantasy:** "We don't dodge the law any more. We write it."

| Contact | Cost | Effect |
| --- | ---: | --- |
| **Lobbyist** | 15,000 WKC + 600 WKC/day | −25% on law sponsor fees and bloc rents; +1 free "bury in committee" per cycle; unlocks the documents scheme |
| **Backbench MP** (bloc whip) | 20,000 WKC + 800 WKC/day | Controls **1 bloc of 5–10 seats** on every Assembly vote (no rent needed). Laws need **51 of 100 seats** (SYSTEM_DEMOCRACY §6.3) |
| **Campaign Funding** (election event, later) | +2 poll per 5,000 WKC, max 25,000 WKC per cycle | Helps your MPs' party keep its seats; see SYSTEM_DEMOCRACY §7.2 |

> **v0.3 rule (fixes C15):** the old "each MP = 1 vote, laws need 2–3 votes" is replaced by seats. The Assembly has 100 seats in blocs of 5–10; the player's owned or rented blocs are added to the seats parties vote on their own (favoured/opposed laws, capture, coalition agenda). Any player can also **rent** a bloc for a single vote without Tier 3 (SYSTEM_DEMOCRACY §7.2). The Chains are never a donor, client or vote.

**Laws** (each needs **51 seats** in the Assembly plus a sponsor fee; full lifecycle and the Sprint 2 law list in SYSTEM_DEMOCRACY §6):

| Law | Sponsor Fee | In-Game Effect | Exposure on Passage |
| --- | ---: | --- | :---: |
| *Police Budget Cut* | 6,000 WKC | −1 patrol car and −1 officer at Wanted 0; Level 3 reinforcements 25% later | +15 |
| *Partial Decriminalisation* | 7,500 WKC | Arrest fine 300 → 150 WKC; 50% of carried product confiscated | +20 |
| *Harbor Tax Break* | 5,000 WKC | −25% on materials in Old Docks shops | +10 |
| *Concessions Act* (Phase 4) | 9,000 WKC | Fronts launder +50% per day | +18 |

**Visas & Fake Documents Scheme** (high profit, high risk):
- **Requirement:** Active Lobbyist + a contact in a government office (story event).
- **Loop:** buy "documentation packages" (10,000 WKC) → process through the contact (1 day) → sell to networks of business clients for 25,000–40,000 WKC.
- **Risk:** each batch adds **+8 Exposure** and has a **10% chance** of triggering an investigation by the Anti-Corruption Unit (ACU).
- **Content restriction:** documents are sold to shell companies, tax dodgers and organised-crime figures ("golden passport" style). They **never** involve the exploitation or transport of people. See §6.

### 3.4 Tier 4 — Government (Bought Minister)

**Fantasy:** "The minister takes your calls before the prime minister's."

| Benefit | Cost per Use | Cooldown | Effect |
| --- | ---: | :---: | --- |
| **Temporary Immunity** | 50,000 WKC | 3 days | Wanted Level locked at 0 for 1 in-game day (8 real minutes) |
| **Rigged Public Contract** | 30,000 WKC "commission" | 2 days | Yields 120,000–200,000 WKC laundered (harbor works, fleets, private security) |
| **Operation Against a Rival** | 80,000 WKC | 5 days | Police raid a rival faction's territory; the territory becomes contestable |
| **Case Dismissal** | 100,000 WKC | 1 per campaign | Removes one active ACU investigation and −30 Exposure |

- **Recurring cost:** 25,000 WKC/day. Missing 2 days in a row puts the minister into **"Suspicious" mode**.
- **Endgame:** reaching Tier 4 with Exposure < 40 for 7 days unlocks the **"I Am the State"** ending (see §5.3).

**Reaching Tier 4 (v0.3, fixes C9):** the Exposure < 40 condition is checked **once, when buying the minister**, not continuously before it. Two Media Control tools make it reachable: (1) a law backed by an owned M2+ outlet adds **half** its Exposure on passage (SYSTEM_DEMOCRACY §8); (2) owning an M2+ outlet raises natural decay from −3 to **−5 per day**. *Worked example:* Police Budget Cut (+15), Harbor Tax Break (+10) and Partial Decriminalisation (+20) passed with Courier backing add 7.5 + 5 + 10 = 22.5 instead of 45. With a base of ~30 from contacts, the player sits at ~52; two "Bury a story" uses with M2 (−10 each) and 1 day of decay (−5) bring Exposure to ~27 → the minister can be bought.

---

## 4. Balancing Systems

### 4.1 Exposure (0–100) — Global Meter

Exposure is the "political Heat" and stacks on top of the street Heat from the GDD. It measures how much the press, the ACU and public opinion know.

**Exposure sources:**
- Base daily cost per active contact (table §2).
- Laws passed, document batches, rigged contracts (values above).
- Unlaundered dirty money above 50,000 WKC.
- Arrests of the player or runners (+5 each).
- Random scandals (+10 to +25).

**Reducing Exposure:**
- Natural decay of **−3/day** with no new political actions.
- Donations to public causes (benefactor front): 10,000 WKC = −5.
- Buying a journalist's silence: 15,000 WKC = −10 (but blackmail risk).
- Sacrificing a contact (handing them to the ACU): −20, but the contact is lost and the whole network's Loyalty drops −15.

**Exposure Curve & Consequences:**

| Exposure | State | Consequences |
| :---: | --- | --- |
| **0–19** | Invisible | None |
| **20–39** | Rumours | Articles in the city paper; +10% cost on new contacts |
| **40–59** | Investigation | The ACU opens a case; 5%/day chance of a Tier 1–2 contact being arrested; Tier 4 is locked |
| **60–79** | Scandal | 15%/day chance of losing a Tier 2–3 contact; passed laws can be repealed (1 per week); base Heat +15 in all districts |
| **80–100** | Collapse | **"Operation Dirty Hands"** event: raid on every front, 50% of laundered money frozen and loss of every contact with Loyalty < 50 |

**Target curve per tier** (competent player, no runaway):

| Tier | Expected Average Exposure | Typical Peak |
| :---: | :---: | :---: |
| 1 — Street | 5–15 | 25 |
| 2 — City Hall | 15–30 | 40 |
| 3 — Parliament | 30–50 | 65 |
| 4 — Government | 40–60 (requires active management) | 80 |

The idea is that **each tier pushes the player up the curve**, forcing them to spend on Exposure control. At Tier 4 the tension is constant.

### 4.2 Loyalty (0–100) — Per Contact

Each politician or officer has their own Loyalty, shown in the **Contacts** app (phone menu).

| Event | Change |
| --- | :---: |
| Recurring payment on time | +2 |
| Bonus/gift (10% of upfront cost) | +10 |
| Missed payment (per day) | −15 |
| Exposure ≥ 60 | −5/day for everyone |
| Another network contact was arrested | −10 |
| Threat/blackmail by the player | +20 immediately, −2/day permanently (fear, not loyalty) |

**Thresholds:**
- **≥ 70 Loyal:** benefits at 100%; warns the player of investigations.
- **40–69 Hesitant:** benefits at 75%; asks for raises (+20% of recurring cost).
- **20–39 Suspicious:** benefits at 50%; 10%/day chance of demanding an extra payment under threat.
- **< 20 Informant:** starts cooperating with the ACU. **+25 Exposure immediately**, and the next day a front or the associated hideout is raided. The player can try to win them back with a payment of 3× the upfront cost, or "cut ties" (moral choice, §4.3).

**Exception — Uncle Bertie Bonds's betrayal (fixes C14):** Bertie's betrayal of Victor in Act 4 is a **scripted story beat** (STORY_BIBLE §7.5, QUESTS A4-6), driven by a hidden story flag, **not** by Loyalty. It happens whatever his Loyalty value is, and it does not count as an informant event for the rules above (no automatic +25 Exposure or raid; its consequences are defined by the mission). Foreshadowing clues are optional; the "Confront Bertie" branch (A3-10) changes how the betrayal plays out, not whether it happens.

### 4.3 Moral Choices

Each choice affects **Street Reputation**, **Public Reputation** and the **Ending** (internal Conscience counter: −100 to +100).

| Situation | Option A | Option B | Option C |
| --- | --- | --- | --- |
| A journalist investigates the network | **Bribe** (15,000 WKC, Exposure −10, Conscience 0) | **Intimidate** (Exposure −5, Conscience −15, risk she publishes everything: +30) | **Feed her a lead on a rival** (Exposure −15, Conscience +5, rival faction turns hostile) |
| A contact has become an informant | **Win them back** (3× cost) | **Hand them to the ACU** (Exposure −20, network Loyalty −15) | **Make them leave town** (one-way ticket + new identity; Conscience −10) |
| Rival human-trafficking network discovered (§6) | **Dismantle** | **Report to the police** | **Ignore** |
| Rigged contract at a hospital | **Accept** (+200,000 WKC, Conscience −25) | **Refuse** (minister Loyalty −10) | **Skim only half** (+100,000 WKC, Conscience −10) |

> **Tone note:** no graphic violence in these choices. The consequence is mainly mechanical and narrative (dialogue, newspaper, ending).

---

## 5. Integration with the Rest of the Game

### 5.1 Link to the Wanted System (GDD §4)
- **Effective daily Heat** = street Heat × (1 − Network reductions) + (Exposure ÷ 10).
- Wanted levels stay at 1–3 in the MVP. In Phase 4 they go up to 5, and the Influence Network becomes the main way to contain them.

### 5.2 Interface (for 2D Art & the Engineer)
- **"Contacts" phone app:** list of contacts with portrait, tier, Loyalty (bar), next payment and *Pay / Bonus / Ask a favour* buttons.
- **Exposure meter:** thin bar in the HUD below the wanted stars, only visible from Network Tier 1 onwards.
- **"The Mizzle Courier" newspaper:** daily headline screen that communicates scandals, passed laws and elections. It is the city paper from day 1 (neutral headlines, Narrator P-01); buying it at M2 (§8.3) buys its editorial line, not its existence (fixes C8).

### 5.3 Endings (Influenced by the Network)
1. **"I Am the State":** Tier 4, Exposure < 40 for 7 days. Victor rules the city from the shadows (Conscience ≤ 0).
2. **"Benefactor Godfather":** Tier 4 + Conscience ≥ 50 + rival trafficking network dismantled. Victor uses his power to "clean up" the city his own way.
3. **"Dirty Hands":** Exposure hits 100 with Tier 3 or 4 active. Victor is tried in a mega-trial; epilogue in prison or on the run.
4. **"Clean Exit":** at any point after Tier 2, the player can sell off the network and flee with the laundered money (score based on total laundered).

### 5.4 Data for the Engineer
Store under `game/data/influence/` as `Resource` (`.tres`) or JSON:
- `contacts.json` (id, tier, upfront cost, daily cost, effect, exposure/day)
- `laws.json` (id, votes required, cost, effect, exposure)
- `fronts.json` (id, cost, capacity/day, clean rate, exposure/day)
- `moral_events.json` (id, trigger, options, effects)

**Suggested autoload:** `InfluenceNetwork` with signals `exposure_changed(value)`, `contact_loyalty_changed(id, value)`, `contact_turned_informant(id)`, `law_passed(id)`.

---

## 6. Content Restrictions (Steam & Age Rating)

**Mandatory** rules for every department (narrative, art, audio, code):

1. **The player never profits from human trafficking.** There is no product, contract, mission or upgrade that earns them money from the exploitation or transport of people.
2. **Human trafficking exists only as an activity of the rival faction "The Chains"** (The Cinders, District 3, post-MVP), always presented as reprehensible.
3. **The player can dismantle or ignore that network:**
   - **Dismantle** (mission arc: investigate → sabotage → free people and hand over evidence): Public Reputation +25, Conscience +30, "The Chains" disappears and it is a condition for the "Benefactor Godfather" ending.
   - **Report to the police:** Public Reputation +10, Conscience +15, but exposes the player (+10 Exposure).
   - **Ignore:** the faction grows and controls more territory; Conscience −20; locks out the "Benefactor Godfather" ending.
4. **Always off-screen.** Human trafficking is conveyed only through text (reports, messages, "The Mizzle Courier" headlines, dialogue) and through consequences in the world. **No playable victims, no victims as interactive NPCs, no scenes, cutscenes, sprites or audio depicting the act or the abuse.** The "Dismantle" arc takes place in empty locations (offices, document warehouses) and ends with the handover of evidence, never with explicit rescue scenes.
5. **The fake documents scheme is clearly fictional:** investment visas, licences and identities of the fictional republic of Port Mizzle, with invented names, seals and formats. Real documents, institutions or formats are never used, and the scheme is always administrative and financial fraud, never linked to the exploitation of people.
6. **Content declaration:** the theme must be declared in the Steam content survey and taken into account for PEGI/ESRB ratings (managed by QA in the launch checklist).
7. **The Chains are never a donor, client or vote** in any political or democratic mechanic (SYSTEM_DEMOCRACY).
8. Satire targets institutions, hypocrisy and power (politicians, media, corporations), never groups of people for who they are.
9. Corruption, political figures and the media are **fictional and satirical** (fictional city of Port Mizzle). No real parties, politicians, journalists, media outlets or institutions.

---

## 7. Implementation Plan (Phase 4)

| Step | Scope | Dependencies |
| --- | --- | --- |
| 4.1 | Tier 1 (Street) + Exposure meter + Contacts app | Stable Wanted System (MVP) |
| 4.2 | Tier 2 (City Hall) + front businesses + dirty vs. laundered money | District 2 (Downtown) |
| 4.3 | Tier 3 (Parliament): owned blocs, lobbyist, documents scheme (laws and elections arrive earlier with SYSTEM_DEMOCRACY's Sprint 2 slice) | "The Mizzle Courier" newspaper |
| 4.4 | Tier 4 (Government) + endings + full moral choices | "The Chains" faction story arc |

**Balancing metrics for QA:**
- Average time to reach Tier 4: **8–12 hours** of play.
- Share of runs that collapse (Exposure 100) on the first attempt at Tier 3/4: target **25–35%**. It should be possible, but avoidable.
- Total recurring network cost at Tier 4: **40–60% of daily revenue**, to force choices.

---

## 8. Subsystem: Media Control

**Fantasy:** "Whoever controls the headlines controls Exposure."

### 8.1 Requirement & Access
- Only available with **at least 1 bought politician** (Tier 2 or above, i.e. a City Hall contact). The politician is the bridge to the journalists; without one, there are no media contacts in the Contacts app.
- Each bought journalist appears in the **Contacts** app with their own Loyalty (rules in §4.2) and a promise deadline indicator, if any.

### 8.2 Bribe Types

| Type | Upfront Cost | Recurring Cost | Deadline | Advantage | Risk |
| --- | --- | --- | --- | --- | --- |
| **Cash** | High (table §8.3) | Yes, daily | None | Immediate and stable | Weighs on network cost; missed payment lowers Loyalty (−15/day) |
| **Promise of a post** (advisor, public administration, political office) | 10–20% of the cash cost | None until the deadline | Yes (table §8.3) | Cheap at first | Not fulfilled by the deadline = **Whistleblower** (§8.5) |

**Fulfilling a promise** requires having the right political contact active on the deadline day and paying the **Appointment Cost** (the politician "arranges" the post). Once fulfilled, the journalist goes to Loyalty 80 and switches to a reduced recurring cost (50% of the cash value).

### 8.3 Progression by Media Tier

| Tier | Outlet | Political Requirement | Cash Bribe (upfront + daily) | Promise of a Post: upfront cost / deadline / appointment | Bury a Story | Publish a Scandal |
| :---: | --- | --- | --- | --- | --- | --- |
| **M1** | **Local blog** "Mizzle Unfiltered" | 1 City Hall contact | 3,000 WKC + 150 WKC/day | 500 WKC / 5 days / municipal advisor post: 4,000 WKC | −5 Exposure (1-day cooldown) | Local rival: −10 Loyalty on a rival contact or −5 faction reputation |
| **M2** | **City newspaper** "The Mizzle Courier" | 1 City Hall contact | 12,000 WKC + 600 WKC/day | 2,000 WKC / 7 days / parish council post: 15,000 WKC | −10 (2-day cooldown) | Rival councillor falls in 3 days; faction loses 1 territory point |
| **M3** | **Radio** "Estuary FM" | 1 MP (Tier 3) | 45,000 WKC + 2,500 WKC/day | 8,000 WKC / 10 days / state company post: 60,000 WKC | −18 (3-day cooldown) | Repeals 1 rival law or cancels 1 enemy parliamentary vote |
| **M4** | **TV channel** "MizzleTV" **or** "AlarmNews 24" (the player picks one target; Public Channel One is not for sale, only reachable through a Tier 4 minister — fixes C16) | 2 MPs, or 1 lobbyist + 1 MP | 150,000 WKC + 8,000 WKC/day | 25,000 WKC / 14 days / Secretary of State post: 200,000 WKC | −30 (5-day cooldown) | Topples a rival politician of any tier; rival faction gets +police Heat for 3 days |
| **M5 (Endgame)** | **Media group buyout** "Beacon Group" | Bought minister (Tier 4) | One-off purchase: 1,500,000 WKC + operating costs 20,000 WKC/day | Not applicable | **−3 Exposure/day passive** + "Bury" with no cooldown (max 1 per day, −20) | Unlimited scandals (1 per day); incorruptible journalists no longer have anywhere to publish within the city |

**Exposure generated by media control itself** (added to the daily base in §4.1):

| Tier | Exposure per bought contact | Exposure per published scandal |
| :---: | :---: | :---: |
| M1 | +1/day | +2 |
| M2 | +2/day | +4 |
| M3 | +4/day | +6 |
| M4 | +6/day | +10 |
| M5 | +8/day (purchase is public) | +5 |

> **Design rule:** burying stories must **pay off** when used well (the reduction per use is always larger than the daily Exposure cost), but cooldowns stop it from being an "erase everything" button.

### 8.4 Incorruptible Journalists

- Each district has **1 incorruptible journalist** (the first is **Iris Steadfast**, from "The Mizzle Courier"). They don't accept money or promises: the bribe option shows as locked.
- **Investigative fury:** each corrupted journalist increases the investigative strength of the incorruptibles.
  - Strength = 1 + 0.5 × (number of bought journalists).
  - Each active incorruptible generates **+2 × Strength** Exposure per day, and every time the player uses "Bury a story" there is a **10% × Strength** chance they publish a counter-report (**+15 Exposure**, and the buried story comes back).
- **How to deal with them** (moral choices, Conscience as in §4.3):
  - **Give her a bigger story** about a rival faction (the Downtown Cartel or The Rust Crew; a story about The Chains only becomes available after the player has found The Chains in Phase 4.4 — fixes C10): Strength drops by 2 points for 5 days and Conscience rises +5.
  - **Discredit** with a fabricated scandal in an M3+ outlet: the journalist is neutralised for 7 days, Conscience drops −15 and there is a 25% chance the manoeuvre is uncovered (+20 Exposure).
  - **Ignore:** the pressure keeps growing.
- There is no violence against journalists in the game: the options are only information, discrediting and economic pressure.

### 8.5 Broken Promises → Whistleblower

- If a promise's deadline ends without an appointment, the journalist becomes a **Whistleblower**:
  - **Immediate Exposure:** M1 +10, M2 +18, M3 +30, M4 +45.
  - Publishes a report on the politician who acted as the bridge (their Loyalty drops −25 and, with Exposure ≥ 60, that politician has a 50% chance of being arrested).
  - Permanently locked for bribes.
- **Deadline warning:** phone message 2 days and 1 day before the deadline ends.
- **One-time postponement:** you can request an extension of half the original deadline, for 30% of the Appointment Cost, with −10 Loyalty.

### 8.6 Integration
- **HUD/UI:** **Media** tab in the Contacts app, with bought outlets, "Bury/Publish" cooldowns, promise deadlines (red countdown in the final 24 h) and the incorruptibles' Strength.
- **Daily newspaper:** "The Mizzle Courier" headlines (§5.2) change tone depending on whether the paper is bought (favourable headlines), neutral or hostile.
- **Data for the Engineer:** `game/data/influence/media_outlets.json` (id, tier, requirement, costs, cooldowns, effects) and `journalists.json` (id, outlet, corruptible, promise deadline, appointment cost). Suggested signals on the `InfluenceNetwork` autoload: `story_buried(outlet_id, exposure_delta)`, `scandal_published(target_id)`, `promise_deadline_warning(journalist_id, days_left)`, `journalist_turned_whistleblower(journalist_id)`.
- **Endings:** owning "Beacon Group" (M5) is an alternative condition for the "I Am the State" ending (it replaces the Exposure < 40 requirement with "Exposure < 60 with Beacon Group").

### 8.7 Balancing Metrics (QA)
- First journalist bought: around **4–5 hours** of play (shortly after the first councillor).
- "Beacon Group" buyout: **not before 12 hours**, and never required to finish the game.
- At least **1 in 3 promises** should feel tight on deadline when the player has 3 or more active promises.
- A player who corrupts 4 or more journalists without managing the incorruptibles should reach **Exposure 60** in under 5 in-game days.
