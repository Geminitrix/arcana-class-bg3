---
id: QA_ARC-0038
title: Playtest — The Arcana — subclass names everywhere and the Toolkit order (any level)
type: playtest
subclass: class
build: ARC-0038
status: done
owner: QA Lead
created: 2026-12-07
---

# QA_ARC-0038 · The Arcana — subclass names everywhere and the Toolkit order (any level)

**Goal:** play every test and mark it on Arcana Test Guides (https://claude.ai/artifact/3us5sESX9EbPDksY6H7W1E); results come
back here at `/sync-test-guides`. **Intent:** ARC-0038 gave every internal subclass name its display name (Deceiver →
Veilwalker, Unbound → Windborn, Eternal → Palerider, Resonant → Heartsong, Titan → Lionheart; ADR-0011) in the Stats,
Lists, Progressions, ClassDescriptions, Lua, Khonsu, 16 Osiris goals, the English loca and 20 class icons, and sorted
every Stats file into one block per subclass with its Awakening at the end. Nothing should play differently; every test
proves a renamed name still resolves, or its failure becomes a fix (OR-1).

## Before you start

- ARC-0038 is applied and the Story is compiled: `log.txt` ends with `0 error(s)`.
- One character per subclass (Veilwalker, Starchild, Windborn, Kingmaker) at level 12, a fight
  with three or more enemies; the PC edition with Script Extender for A.4.

## Any level — full run

**Setup:** Each subclass at level 12; a fight with three or more enemies.

### A.1 · The Story compiles clean

- **Rule:** ARC-0038 (16 goals renamed, e.g. `ARCANA_Veilwalker_TheVeil`, `ARCANA_Heartsong_Grudge`)
- **Steps:** Compile in the Story Editor; open `Mods/AspectClass_…/Story/log.txt`
- **Expected:** It ends with `0 error(s)`; the goal list shows no `Deceiver`, `Unbound`, `Eternal` or `Resonant`
- **Fails if:** Any error, or a goal is missing
- **Result:** pass — Owner: Story compiled, 0 error(s) (reported in chat).

### A.2 · The Toolkit shows one block per subclass

- **Rule:** `sort_stats.pl` v3 (ARC-0038)
- **Steps:** Open the Toolkit; in the Stats Editor look at Spell_Target, Spell_Shout, Passive, Interrupt and Status_BOOST
- **Expected:** Blocks in this order: DEBUG, ARCANA, VEILWALKER, STARCHILD, WINDBORN, PALERIDER, HEARTSONG, KINGMAKER (LIONHEART when it has entries); each subclass's Awakening (Awakening, I, II, III) at the end of its own block, no AWAKEN block at the end; the Heartsong's reactions On Guard and Shoulder to Shoulder under HEARTSONG
- **Fails if:** An entry vanished, a block has an old name, or `New_Stat` appears after an entry
- **Result:** pass — Owner: Toolkit blocks and order all correct (reported in chat).

### A.3 · Character creation: names and icons

- **Rule:** ClassDescriptions, Progressions and `ClassIcons/<Name>.DDS` renamed together
- **Steps:** Create an Arcana character; open the subclass list; hover each subclass; pick the Lionheart and look at its icon; in game, look at the class icon on the hotbar
- **Expected:** Every subclass shows its name, description and icon (The Palerider, The Heartsong, The Lionheart…); the hotbar shows the class icon
- **Fails if:** A blank name, a handle, a missing or default icon
- **Result:** pass — Owner: icons show with the correct names (reported in chat).

### A.4 · The Lua tests pass and the deck draws

- **Rule:** Lua and CardDB use the new words (`ARCANA_Veilwalker_*` goals, `Veilwalker` ids)
- **Steps:** In the Script Extender console, type `!arcanatest`; then start a fight with each subclass and cast the cards drawn for two turns
- **Expected:** Every test passes; the opening hand is 4 and every card in hand casts
- **Fails if:** A test fails, a Lua error shows while loading, or a card in hand is locked
- **Result:** skipped — Owner, 2026-12-09: PC edition (Script Extender) test, skipped as in every subclass QA.

### A.5 · Subclass features fire

- **Rule:** renamed statuses and goals (`ARCANA_Veilwalker_*`, `ARCANA_Windborn_*`)
- **Steps:** Veilwalker: create Doubles and apply Doubt. Windborn: touch an enemy and use Aeolus' Bag. Kingmaker: appoint a courtier
- **Expected:** Every feature works as before; the statuses show their names and icons
- **Fails if:** A feature does nothing, or a status shows a handle or no icon
- **Result:** pass

### A.6 · Texts

- **Rule:** English loca swapped (handles kept); translations follow in the localization pass
- **Steps:** Hover the tooltips of a card per subclass, the Aspect Awakening passive, and the subclass panel line
- **Expected:** English texts say Veilwalker, Windborn, Palerider, Heartsong, Lionheart; no handle or blank
- **Fails if:** An old name shows in English, or a text is blank
- **Result:** pass

## Log

- 2026-12-07 — written with the ARC-0038 apply. Status ready.
- 2026-12-09 — The Palerider and Heartsong steps of A.5 removed: both go through an audit to the subclass standard,
  which writes a new QA (Owner, 2026-12-09). Their names in A.3 and A.6 stay (the rename is done either way).
