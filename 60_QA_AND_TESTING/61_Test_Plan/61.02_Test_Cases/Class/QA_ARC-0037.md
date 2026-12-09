---
id: QA_ARC-0037
title: Playtest — The Arcana — ids renamed to taxonomy v2 (any level)
type: playtest
subclass: class
build: ARC-0037
status: done
owner: QA Lead
created: 2026-12-07
---

# QA_ARC-0037 · The Arcana — ids renamed to taxonomy v2 (any level)

**Goal:** play every test and mark it on Arcana Test Guides (https://claude.ai/artifact/3us5sESX9EbPDksY6H7W1E); results come
back here at `/sync-test-guides`. **Intent:** ARC-0037 renamed 218 ids in place to `<Type>_Arcana_<Origin>_<Kind>_<Name>`
(OR-59 v2) and the Lua now reads the card's category from those two words. Nothing should play differently, except
Untethered, which is now a utility cast only out of combat (WB68). Every test proves an id still resolves, or its failure
becomes a fix (OR-1).

## Before you start

- ARC-0037 is applied and the Story is compiled: `log.txt` ends with `0 error(s)`.
- One character per subclass (Veilwalker, Kingmaker, Starchild, Windborn) at level 12, a fight with three or
  more enemies. PC edition with Script Extender for A.3–A.6; the console edition for A.8.

## Any level — full run

**Setup:** Each subclass at level 12; a fight with three or more enemies.

### A.1 · The Story compiles clean

- **Rule:** ARC-0037 (12 goals renamed)
- **Steps:** Compile in the Story Editor; open `Mods/AspectClass_…/Story/log.txt`
- **Expected:** It ends with `0 error(s)`
- **Fails if:** Any error
- **Result:** pass — Owner: Story compiled with ARC-0037 and ARC-0038, 0 error(s) (reported in chat).

### A.2 · The Toolkit shows the new names in their old places

- **Rule:** OR-59 v2 (renamed in place, order kept)
- **Steps:** Open the Toolkit; look at the Arcana spells in the Stats Editor (Shout, Target, Projectile, Interrupt) and at Shapeshift / Rulebook
- **Expected:** Each entry sits where it was, with its v2 id (`Arcana_Drawn_Spell_…`, `Arcana_Created_Spell_…`, `Arcana_Util_Spell_…`, `Arcana_Inner_…`); no `New_Stat`, nothing missing after any entry
- **Fails if:** An entry moved or vanished, or an old `Card_` id is left
- **Result:** pass — Owner, 2026-12-09: covered by QA_ARC-0038 A.2 (the Toolkit checked after both renames; ARC-0038 reordered the blocks).

### A.3 · The Lua tests pass

- **Rule:** `U.Category` reads origin + kind (`Const.lua`, `Util.lua`)
- **Steps:** In the Script Extender console, type `!arcanatest`
- **Expected:** Every test passes
- **Fails if:** Any test fails, or the console shows a Lua error while loading
- **Result:** skipped — Owner, 2026-12-09: PC edition (Script Extender) test, skipped as in every subclass QA.

### A.4 · The deck draws and every card casts

- **Rule:** Drawn cards (`Drawn_Spell`, `Drawn_Gen`) are the deck
- **Steps:** With each subclass, start a fight; play three turns, casting every card drawn; cast one card from a higher slot
- **Expected:** The opening hand is 4, one card a turn; cards in hand glow and cast, cards not in hand are locked; the higher-slot cast works (upcast variant)
- **Fails if:** The hand is empty, a card in hand is locked, or a card outside the hand can be cast
- **Result:** skipped — Owner, 2026-12-09: PC edition (Script Extender) test, skipped as in every subclass QA.

### A.5 · Gen cards open their options

- **Rule:** `Drawn_Gen` parent, `Created_Spell_<Parent>_<Option>` children
- **Steps:** Draw and open each Gen card: Weaver Hand: Command; then the created ones, Twice-Told (Veilwalker) and Aeolus' Bag (Windborn)
- **Expected:** every Gen opens its options and they cast
- **Fails if:** The container opens empty, or an option is locked while its parent is in hand
- **Result:** pass

### A.6 · Ready cards arm and Created cards appear

- **Rule:** `Drawn_Passive` / `Drawn_Reaction`; `Created_Spell`
- **Steps:** Play Ready: Gale Deflection (Windborn); then take a ranged weapon attack from an enemy that isn't Windswept. Use Reweave on turn 1; create a card (Twice-Told, Withdraw or Zephyr Strike)
- **Expected:** The Ready card arms its reaction and the reaction prompt appears; Reweave works; the created card is usable
- **Fails if:** No reaction is offered, or a created card is missing or locked
- **Result:** pass

### A.7 · Utilities work out of combat and are locked in it

- **Rule:** `Util_Spell`, `Util_Group` (Faceless, Convene the Court, familiars)
- **Steps:** Out of combat open Faceless and pick a form; open Convene the Court and appoint an ally; summon a familiar. Then start a fight
- **Expected:** All three work out of combat; in combat they are locked
- **Fails if:** A Group opens empty, or a utility casts in combat
- **Result:** pass

### A.8 · Untethered: out of combat only

- **Rule:** WB68 (`Requirements !Combat`)
- **Rule (cont.):** `ARCANA_PreCombatBuffs` removed; `FLY_UNTETHERED` lasts until `OnCombatEnded`
- **Steps:** Windborn, out of combat: cast Untethered and fly. Start a fight and fly in it. In combat, try to cast it again. End the fight. Repeat on the console edition
- **Expected:** Castable out of combat, pays a slot; the flight stays when the fight starts and ends when the fight ends; in combat it cannot be cast
- **Fails if:** It can be cast in combat, not at all out of combat, the flight drops when the fight starts, or it stays after the fight
- **Result:** pass

### A.9 · Texts and tooltip links

- **Rule:** loca kept; LSTag `Tooltip` ids renamed
- **Steps:** Hover the tooltips of a card per subclass and of Untethered; hover each underlined word
- **Expected:** Every name and description shows (no handle or blank); every linked word opens its tooltip
- **Fails if:** A text is blank or shows a handle, or a link opens an empty tooltip
- **Result:** pass

## Log

- 2026-12-07 — written with the ARC-0037 apply. Status ready.
- 2026-12-09 — The Heartsong and the Palerider parts removed (Weave Surge, Hemoplague, Ready: Compassion): both go through
  an audit to the subclass standard, which writes a new QA (Owner, 2026-12-09). None had been played.
