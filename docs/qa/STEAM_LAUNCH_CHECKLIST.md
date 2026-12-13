# Steam Launch Checklist (Steamworks)

**Project:** Top-Down Crime Sim (GTA 2 × Schedule I)  
**Engine:** Godot 4.3  
**Target platforms:** Windows (`x86_64`), macOS (`Universal`), with Linux / Steam Deck (Proton or native) under evaluation  
**Owner:** QA & Steam Launch  

---

## Phase 1 — Steamworks Account, AppID and Legal Setup

- [ ] Register the **Steamworks** partner account (Homolander's company/entity).
- [ ] Pay the **Steam Direct** fee ($100 USD) and reserve the game's official **AppID**.
- [ ] Complete tax forms (W-8BEN / W-8BEN-E for Portugal/EU) and bank details.
- [ ] Fill in Valve's **Mature Content Survey** accurately:
  - *Note:* The game deals with urban crime, police, and illicit production/distribution (*GTA 2* × *Schedule I* style). Clearly declare references to drugs (fictional or real), stylised 2D violence, language, political corruption and the off-screen human trafficking theme tied to the rival faction (see `docs/design/SYSTEM_INFLUENCE.md` §6), to avoid review rejection or unexpected regional blocks (e.g. Germany/Australia).
  - Plan for PEGI / ESRB / IARC ratings with the same declarations.
- [ ] Check commercial availability of the final game name (Steam, domains and trademarks).
- [ ] Review the in-game currency name ("Woke Coin", `WKC`) for trademark conflicts and for its tone on the store page and in reviews.

---

## Phase 2 — Store Page ("Coming Soon") and Wishlist Strategy

*Goal: Publish the "Coming Soon" page as early as possible (once there is a visually coherent vertical slice) to start collecting wishlists.*

### Required Graphics (coordinated with 2D Art & Assets)
- [ ] **Header Capsule:** 920 × 430 px (no promotional text, discounts or awards).
- [ ] **Small Capsule:** 462 × 174 px (logo very readable at small size).
- [ ] **Main Capsule:** 1232 × 706 px.
- [ ] **Vertical Capsule:** 748 × 896 px.
- [ ] **Library Capsule:** 600 × 900 px.
- [ ] **Library Hero:** 3840 × 1240 px (no text in the centre).
- [ ] **Library Logo:** transparent PNG (max width 1280 px).
- [ ] **Screenshots:** at least 5 real gameplay captures at **1920×1080** (driving, management/production, police chase, city by night/day and empire progression).
- [ ] **Main trailer:** 45–60 seconds; first 5 seconds already in real gameplay (no slow studio logos); music 100% copyright-free for streaming/YouTube.

### Copy, Metadata and Discovery
- [ ] Short description (≤ 300 characters) focused on the main hook (*top-down arcade driving + criminal empire management*).
- [ ] Long description with 2–3 short GIFs (< 5 MB) showing the core loop, driving and police escapes.
- [ ] Well-chosen **Steam tags** (the first 5 carry the most weight): e.g. *Top-Down*, *Crime*, *Management*, *Driving*, *Sandbox*, *Action*, *Indie*, *2D*.
- [ ] Supported languages defined and tested: **English** (default) and **Portuguese (Portugal)** as second language; evaluate Brazilian Portuguese, Spanish, German, French and Simplified Chinese. Only list a language on the store once it is fully translated in-game.
- [ ] System requirements (Minimum and Recommended) measured on real Windows and macOS hardware.

---

## Phase 3 — Steamworks Technical Integration & Compatibility

- [ ] Choose the Steamworks integration for Godot 4.3 (e.g. **GodotSteam**, compatible with Windows/macOS/Linux exports without breaking CI).
- [ ] Configure **SteamPipe** with per-platform depots (`Windows x64`, `macOS Universal`, optional `Linux x64`) and branches (`default`, `beta`, `qa-staging`).
- [ ] **Steam Cloud saves:**
  - Store saves in `user://` with a versioned format (JSON/Resource with a version number and safe migration).
  - Configure Auto-Cloud in Steamworks and test sync between Windows and macOS (including case-sensitive file names).
  - Protect against save corruption (atomic write: write `.tmp` → validate → replace main save + keep `.bak`).
- [ ] **Steam Achievements:**
  - Define 15–30 balanced achievements (district progression, first sale, escaping wanted level 3, upgrades, driving challenges).
  - Provide unlocked (colour) and locked (greyscale) icons at 256×256 px.
- [ ] **Controller & Steam Deck support:**
  - Full gamepad support (Xbox / DualSense / Steam Deck) with no mouse needed in menus.
  - Dynamic glyphs (keyboard/mouse vs. controller).
  - **Steam Deck Verified** checklist: native 1280×800, text readable without zoom, stable 60 FPS, no external launcher, Steam Cloud support.
  - Steam Deck "Exit game" may kill the process without a close request: autosave must keep progress loss within the autosave interval.

---

## Phase 4 — Build Quality, Signing and Licensing

- [ ] **macOS code signing & notarisation:** Set up an Apple *Developer ID Application* certificate and notarisation in the release pipeline (required to avoid Gatekeeper blocks for macOS players).
- [ ] **Windows build:** Test on clean Windows 10 and Windows 11; check for critical Windows Defender false positives; evaluate Authenticode signing.
- [ ] **Release audit:**
  - Remove debug keys, test cheats, excessive logging and unused assets.
  - Confirm the game starts offline (no active internet connection required).
  - Confirm video, audio (Master/Music/SFX) and control settings persist between sessions.
- [ ] **Legal asset audit:** Full record of commercial licences for all art, fonts, SFX, music and third-party libraries.

---

## Phase 5 — Playtest, Demo and Steam Next Fest

- [ ] **Steam Playtest (closed):** Gather feedback from 20–50 external players on police difficulty curve, economy balance and driving feel.
- [ ] **Public demo (linked Demo AppID):**
  - 30–45 minutes of polished content in District 1 (Docas Velhas), ending with a clear hook + *Add to Wishlist* button.
  - Keep demo and full game save files separate (or support a clean import).
- [ ] **Steam Next Fest:** Enter the edition right before launch (a game can only take part once).
- [ ] Track metrics before setting the final date: wishlist conversion, demo retention (median playtime) and community feedback.

---

## Phase 6 — Valve Review (Store & Build Review)

*Critical rule: Submit the store page and build for Valve review at least **2–3 weeks** before the launch date.*

- [ ] Store page "Ready for Review" approved by Valve (no forbidden external links to other stores).
- [ ] Final build uploaded via SteamPipe and tested through the Steam client itself (not only outside Steam).
- [ ] Every feature declared on the store page (Cloud Saves, Achievements, Controller Support, languages) is actually active in the submitted build.
- [ ] Set base price (USD + Valve's recommended regional prices, adjusted for EUR/BRL/etc.) and launch discount (typically 10%–15% for 7–14 days).

---

## Phase 7 — Launch and Post-Launch

- [ ] **Day 0 (launch):**
  - Verify clean download and startup from Steam on Windows and macOS right after pressing *Release*.
  - Monitor Steam forums, crash reports and first reviews in real time.
- [ ] **Week 1 (hotfixes):**
  - Have the pipeline ready for fast patches (QA `beta` branch → promote to `default`).
  - Publish transparent patch notes in Steam News/Events.
- [ ] **Month 1:**
  - Analyse balance bottlenecks reported by players (economy, police curve, upgrade costs).
  - Evaluate extra translations, Steam Trading Cards (when eligible) and content updates.
