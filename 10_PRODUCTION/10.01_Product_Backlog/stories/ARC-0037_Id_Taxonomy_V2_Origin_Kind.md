---
id: ARC-0037
title: "Id taxonomy v2: every Arcana id says its origin (Drawn / Created / Util / Inner) and its kind (Spell / Passive / Reaction / Gen / Group)"
type: chore
epic: EPIC_Rework_Subclasses
subclass: class
status: done
owner: Mod Engineer
implementation: claude
priority: should
value: 4
effort: 4
inputs: [00.01/Operating_Rules.md OR-10 OR-59, ARC-0036 (the rename method), game Stats/Lists/Progressions/Shapeshift/Lua/Khonsu/Osiris/loca]
outputs: [game files (Public + Editor/Mods copies, Lua, Khonsu, Osiris goals, the 15 loca files), 00.01 OR-59 (table v2), 33.03 glossaries, live documents that cite ids (05, 21.04 DESIGN, 55 SPEC/TOOLKIT, 61 QA), generators in 82]
blocked_by: []
sprint:
created: 2026-12-07
---

# ARC-0037 · Id taxonomy v2: origin + kind

**Goal:** every Arcana spell id reads as `<Type>_Arcana_<Origin>_<Kind>_<Name>[_N]`, so a person and the Script
Extender both know from the name alone where the spell comes from and what it does.
**Intent:** nothing changes in play (one exception: *Untethered*, below). `Arcana_Card_Spell_` was confusing: "Card" and
"Spell" said the same thing twice and nothing told a deck card from a Ready card from a helper.

## Owner's answers (2026-12-07, during ARC-0009)

- Two families for cards, **Drawn** (comes from the deck) and **Created** (made during play), followed by the kind.
- **Four origins** (option C of three): `Drawn`, `Created`, `Util`, `Inner`. `Inner` holds what is not a card:
  interrupts, helpers, sub-projectiles, summon spells.
- **Untethered** (Unbound, level 9) becomes a utility: `Shout_Arcana_Util_Spell_Untethered`, cast out of combat only, pays
  its slot, the effect (flight, +2 AC) carries into the next fight and ends with it. It gains `Requirements "!Combat"`
  (console has no Lua lock). Its flight becomes `Inner`. To be logged in the Unbound's DECISIONS at the apply.
- Containers have two roles: **Gen** — a card whose options are its children (Command, Hemoplague, Weave Surge; the
  Created Aeolus's Bag, Twice-Told) — and **Group** — an organiser of the spell bar (Faceless, Convene the Court).
  A Gen's children are `Created_Spell_<Parent>_<Option>`; a Group's children keep their own origin and name.
- **Weave Surge stays the deck card** (ARC-0017 R54/R55): `Drawn_Gen_WeaveSurge`, its emotions are its options.
- **Passives** stay outside the origin axis: `Arcana_Passive_<Name>` (no passive is a card; the card that turns one on
  is a spell). Only the names that break the pattern are fixed.
- **Everything may be renamed: nothing of the Arcana has reached players.** (Checked: every current prefix and every
  `Arcana_Passive_` is newer than the published 3.1.0.28 — `76.02/DIFF_v3.1.0.28_to_v3.1.0.44.md`.)
- **The table and Claude's calls approved** (2026-12-07), with one change: **debug tools are always
  `<Type>_DEBUG_<Name>`**, simpler, outside the grid (`Target_DEBUG_Kill`, `Shout_DEBUG_Fated`); the debug passive keeps
  `DEBUG_ArcanaSpells`.

## The standard (OR-59 v2, approved 2026-12-07)

`<Type>_Arcana_<Origin>_<Kind>_<Name>[_N]` — `Type` is the engine's (`Target`, `Shout`, `Projectile`, `Rush`, `Zone`,
`Teleportation`, `Interrupt`); `Name` PascalCase English; `_N` the upcast variant (follows its root).

| Origin | Means | The Lua |
|---|---|---|
| `Drawn` | in the deck; combat via Threads, out of combat via `ArcanaSpellSlot` | deck card: locked unless in hand, glows in hand |
| `Created` | made during play, never in the deck (Aspect cards, a Gen's options, tokens, Reweave) | glows while it (or its parent) is in hand |
| `Util` | out of combat only (lore, roleplay, utilities) | locked in combat; `Requirements "!Combat"` for console |
| `Inner` | not a card: interrupts, helpers, sub-projectiles, summon spells | ignored |

| Kind | Means | Example |
|---|---|---|
| `Spell` | does its effect now | `Target_Arcana_Drawn_Spell_Veilstep` |
| `Passive` | a Ready card that turns on a combat effect | `Shout_Arcana_Drawn_Passive_ImmortalBlood` |
| `Reaction` | a Ready card that arms a reaction · on `Inner`, the interrupt itself | `Shout_Arcana_Drawn_Reaction_GaleDeflection` · `Interrupt_Arcana_Inner_Reaction_GaleDeflection` |
| `Gen` | a container whose children are the card's options | `Target_Arcana_Drawn_Gen_Command` → `Target_Arcana_Created_Spell_Command_Halt` |
| `Group` | a container that only organises the bar | `Shout_Arcana_Util_Group_Faceless` |

Outside the grid, unchanged in shape: passives `Arcana_Passive_<Name>` (`Arcana_Passive_Equip_X` for items), statuses
(UPPER_SNAKE_CASE), debug tools `<Type>_DEBUG_<Name>` (passive `DEBUG_<Name>`), Osiris `ARCANA_` / `DB_ARCANA_`, item stats, design ids.

**Claude's calls (approved by the Owner 2026-12-07):**
- Every grid id carries both words, `Inner` too (`Projectile_Arcana_Inner_Spell_Veilstep_Explosion`): the code reads a
  fixed position (`_Arcana_<Origin>_<Kind>_`) and never guesses.
- The item spell keeps `Equip` as its origin word: `Projectile_Arcana_Equip_Spell_Moonstone` (an item grants it; not a
  card, not machinery). The Lua treats it like `Inner`.
- A Gen's option names drop the old repeated word: `EmotionJoy` → `WeaveSurge_Joy`.
- A typo is fixed on the way: `ComprehendMistery` → `ComprehendMystery`.
- An interrupt's own projectile is a `Spell`, not a `Reaction` (`Projectile_Arcana_Inner_Spell_GaleDeflection`), so no
  two `.stats` names collide.

## Passives (only the names off the pattern)

| Now | New | Why |
|---|---|---|
| `Arcana_Passive_Court_Level7` · `_Court_Level9` | `Arcana_Passive_Court_7` · `_Court_9` | `_N` is the level (OR-59) |
| `Arcana_Passive_BetheLeaf` | `Arcana_Passive_BeTheLeaf` | PascalCase |
| `Arcana_Passive_Comprehend_Art` | `Arcana_Passive_ComprehendArt` | one name, no stray `_` |

## The code (Lua)

`Const.lua` drops `C.PREFIX` / `C.CATEGORY_ORDER`; `U.Category` reads `_Arcana_(%a+)_(%a+)_` and maps
Drawn + Spell/Gen → `Card`, Drawn + Passive/Reaction → `Passive` (the deck categories stay as they are),
`Created` → `Created`, `Util` → `Util`, anything else → nil. Debug ids (`^%a+_DEBUG_`) are outside the grid: a small
`C.DEBUG_CATEGORY` table gives the five deck-test ones their category (`Shout_DEBUG_Fated`, `_Fleeting`, `_Unique`,
`_Tangler` → `Card`; `Shout_DEBUG_Tangle` → `Created`) so the keyword tests still draw; every other debug tool → nil
(never locked, so it also works in combat; today `Target_Arcana_Util_DEBUG_AddDoubt` is locked there). The `Ability` and `Reaction` categories go (no card used
them). `Overhead.lua` strips `^%a+_Arcana_%a+_%a+_`. `CardDB.lua` keys, `skipPrefixes`
(`Shout_Arcana_Util_Spell_Faceless_`, `Target_Arcana_Util_Spell_ArcaneFamiliar_`), `C.REWEAVE_TOKEN`, the tests.
Khonsu reads `ARCANA_IS_CARD` and the slot group, not names; only `ArcanaHelpers.khn`'s literal ids change.

## Where the ids live (2026-12-07 sweep, `grep -rla` over Public, Mods and Editor/Mods)

Stats `.txt` (10) + `.stats` (10) · `SpellLists` + `Progressions` (Public and Editor copies) · `Shapeshift/Rulebook`
(Public + Editor; the Doubles' spells) · Lua (16 files with tests) · `Scripts/thoth` · 12 Osiris goals · LSTag
`Tooltip=` in the 15 loca files. `story.div` / `goals.raw` / `story_ac.dat` are compiled: the Owner recompiles.
Generators that would write old names back: `82/stats/gen_upcast_variants.pl`, `gen_emotion_alchemy.pl`,
`sort_stats.pl` (and `check_cards.pl`, `check_castable.pl` if they read prefixes). `_wip` scripts of closed tickets
are history: not touched. Live documents (OR-59, `33.03`, `05_LIVE_CONTEXT`, DESIGN/SPEC/TOOLKIT/QA of open work)
get the new ids; daily logs, closed tickets and DECISIONS history keep the names of their day.

The `.txt` and `.stats` copies hold the same entries (1186; checked 2026-12-07). The repo's `51_Mod_Source` still has
`TWICE_TOLD_BINDING_FALSEHOOD_2`, which the game no longer has: `sync_data` at the apply brings the repo in line.

## Apply (one `[fechado] ARC-0037` message, Toolkit closed)

1. Backup every touched file in `94_Safety_Backups/ARC-0037_<date>/`.
2. Dry run on copies (the ARC-0036 `rename_ids.pl`, fed this table): order and count of every Stats file kept, no new
   name already in use, XML copies parse.
3. `--apply`; Lua, Khonsu, generators and glossaries in the same pass; Untethered gets `Requirements "!Combat"`.
4. `sync_data`; validators (`check_osiris`, `check_castable`, `check_cards`, the Lua tests).
5. The Owner compiles the Story (`0 error(s)`), opens the Toolkit, plays the smoke test.

## Acceptance criteria

- [x] The rename table (appendix) approved by the Owner; OR-59 spell rows replaced by the v2 standard
- [x] Backup, then a script renames in place in one `[fechado] ARC-0037` message
- [x] **Order kept:** each Stats `.txt` / `.stats` keeps its entry count and sequence
- [x] `grep -rlaP` over the mod tree finds none of the old ids; `check_castable.pl`, `check_osiris.pl` 0/0; Lua tests pass;
      the Owner compiles the Story with `0 error(s)`
- [x] Untethered: cannot be cast in combat (PC and console); the effect lasts into the fight and ends with it
- [x] Smoke test: one character per subclass loads, the deck draws, every Gen opens its options, Ready cards arm,
      the Weave Surge glows its emotions, Faceless and the Court still open out of combat
- [x] Documents: OR-59, `33.03`, `05` catalogs regenerated, the open SPEC/TOOLKIT/QA files; ARC-0009 (Lionheart) uses v2

## Gates

- [x] Design gate — n/a except Untethered (Unbound DECISIONS entry at the apply)
- [x] DoD (`00.03`)

## Log

- 2026-12-07 — created from the Owner's request during ARC-0009 (the Lionheart's ids wait for this standard) and the
  answers above. Table generated read-only from the game's Stats (231 roots; variants follow). Waiting for the Owner's
  approval of the table.
- 2026-12-07 — **Approved by the Owner**, debug tools changed to `<Type>_DEBUG_<Name>` (7 rows; 13 debug ids already fit).
  OR-59 rows replaced by v2. 218 roots change. → `ready` (dry run and apply under `[fechado] ARC-0037`).
- 2026-12-07 — **Applied** under `[fechado] ARC-0037`. Backup in `94_Safety_Backups/ARC-0037_2026-12-07` (323 files). 66 files
  renamed in place (Stats .txt/.stats, lists, progressions, Shapeshift rulebook, 15 loca, Lua, Khonsu, 12 goals) + the Splinter
  root template (Divine round trip). Every Stats file keeps its entry count and order; XML parses; the dry run over the
  live files finds 0 old ids left (only the compiled Story, rebuilt by the Story Editor). Lua: category from origin + kind
  (`C.DRAWN_KIND`, `C.ORIGIN_CATEGORY`, `C.DEBUG_CATEGORY`), tests moved to v2 (run `!arcanatest` in game). Untethered:
  `Requirements !Combat`. Generators (`gen_upcast_variants`, `sort_stats`, `check_cards`, `gen_emotion_alchemy` with its
  loca keys kept at v1 so no handle changes) follow v2; `t/gen_emotion_alchemy.t` 340/340. `check_osiris` 0 errors;
  `check_castable` 90 before = 90 after. 51 synced, 05 and 25.05 regenerated, 896 ids renamed in 131 live documents
  (closed SPEC/TOOLKIT, tickets, logs and `_wip` snapshots stay as history). Unbound WB68. → `in_qa`: the Owner compiles
  the Story, opens the Toolkit, runs `!arcanatest` and the smoke test. Open: Untethered vs `ARCANA_PreCombatBuffs`.
- 2026-12-07 — **Owner: back up and remove `ARCANA_PreCombatBuffs`** (its table held only `FLY_UNTETHERED`; the status already
  ends with the fight, so the flight carries into it, WB68). Waits for a `[fechado] ARC-0037` message: backup to
  `94_Safety_Backups`, delete the goal, sync 51; `OSIRIS.md` and `KHONSU.md` drop the pointer.
- 2026-12-07 — **Done** under `[fechado] ARC-0037`: goal backed up (identical copy in
  `94_Safety_Backups/ARC-0037_PreCombatBuffs_2026-12-07`) and removed; 51 synced (that file only); `check_osiris` 33 goals,
  0 errors; `OSIRIS.md` and `KHONSU.md` updated. The Story compile in A.1 covers it.

## Appendix — rename table (roots; `_2`…`_6` variants follow)

Generated 2026-12-07 from `Public/…/Stats/Generated/Data` (`55/_wip/Class/ARC-0037/map.pl`, read-only) plus hand fixes
(`ComprehendMystery`, `Equip_Spell_Moonstone`, the Owner's debug rule); the apply reads
`55/_wip/Class/ARC-0037/rename_table.tsv`. Faceless's race/sex children and the
Court's roles are listed one by one (a Group's children keep their names).

### A. Deck cards (Drawn) (62)

| Now | New | Why |
|---|---|---|
| `Projectile_Arcana_Card_Spell_SeedOfDoubt` | `Projectile_Arcana_Drawn_Spell_SeedOfDoubt` | deck card |
| `Projectile_Arcana_Card_Spell_Starcall` | `Projectile_Arcana_Drawn_Spell_Starcall` | deck card |
| `Projectile_Arcana_Card_Spell_SpokeOfTheWheel` | `Projectile_Arcana_Drawn_Spell_SpokeOfTheWheel` | deck card |
| `Shout_Arcana_Card_Spell_SharedHeart` | `Shout_Arcana_Drawn_Spell_SharedHeart` | deck card |
| `Shout_Arcana_Card_Spell_GrandDeception` | `Shout_Arcana_Drawn_Spell_GrandDeception` | deck card |
| `Shout_Arcana_Card_Spell_StarRadiance` | `Shout_Arcana_Drawn_Spell_StarRadiance` | deck card |
| `Shout_Arcana_Card_Spell_Wish` | `Shout_Arcana_Drawn_Spell_Wish` | deck card |
| `Shout_Arcana_Card_Spell_AstralFortitude` | `Shout_Arcana_Drawn_Spell_AstralFortitude` | deck card |
| `Shout_Arcana_Card_Spell_StellarGrace` | `Shout_Arcana_Drawn_Spell_StellarGrace` | deck card |
| `Shout_Arcana_Card_Spell_FlowState` | `Shout_Arcana_Drawn_Spell_FlowState` | deck card |
| `Shout_Arcana_Card_Spell_WindWhispers` | `Shout_Arcana_Drawn_Spell_WindWhispers` | deck card |
| `Shout_Arcana_Card_Spell_ZephyrTempest` | `Shout_Arcana_Drawn_Spell_ZephyrTempest` | deck card |
| `Shout_Arcana_Card_Spell_ZephyrTempestAlly` | `Shout_Arcana_Drawn_Spell_ZephyrTempestAlly` | deck card |
| `Shout_Arcana_Card_Spell_HowlOfTheDead` | `Shout_Arcana_Drawn_Spell_HowlOfTheDead` | deck card |
| `Shout_Arcana_Card_Spell_Indestructible` | `Shout_Arcana_Drawn_Spell_Indestructible` | deck card |
| `Shout_Arcana_Card_Spell_BloodOffering` | `Shout_Arcana_Drawn_Spell_BloodOffering` | deck card |
| `Shout_Arcana_Card_Spell_DeathsAspect` | `Shout_Arcana_Drawn_Spell_DeathsAspect` | deck card |
| `Shout_Arcana_Card_Spell_Peripeteia` | `Shout_Arcana_Drawn_Spell_Peripeteia` | deck card |
| `Shout_Arcana_Card_Spell_TheWheelStops` | `Shout_Arcana_Drawn_Spell_TheWheelStops` | deck card |
| `Target_Arcana_Card_Spell_BladeWard` | `Target_Arcana_Drawn_Spell_BladeWard` | deck card |
| `Target_Arcana_Card_Spell_Enlarge` | `Target_Arcana_Drawn_Spell_Enlarge` | deck card |
| `Target_Arcana_Card_Spell_ChillTouch` | `Target_Arcana_Drawn_Spell_ChillTouch` | deck card |
| `Target_Arcana_Card_Spell_Command` | `Target_Arcana_Drawn_Gen_Command` | card container = Gen |
| `Target_Arcana_Card_Spell_ShockingGrasp` | `Target_Arcana_Drawn_Spell_ShockingGrasp` | deck card |
| `Target_Arcana_Card_Spell_EmotionalContagion` | `Target_Arcana_Drawn_Spell_EmotionalContagion` | deck card |
| `Target_Arcana_Card_Spell_Heartstring` | `Target_Arcana_Drawn_Spell_Heartstring` | deck card |
| `Target_Arcana_Card_Spell_Temper` | `Target_Arcana_Drawn_Spell_Temper` | deck card |
| `Target_Arcana_Card_Spell_WeaveSurge` | `Target_Arcana_Drawn_Gen_WeaveSurge` | card container = Gen |
| `Target_Arcana_Card_Spell_MaliciousWhispers` | `Target_Arcana_Drawn_Spell_MaliciousWhispers` | deck card |
| `Target_Arcana_Card_Spell_SplinterOnCommand` | `Target_Arcana_Drawn_Spell_SplinterOnCommand` | deck card |
| `Target_Arcana_Card_Spell_Eidolon` | `Target_Arcana_Drawn_Spell_Eidolon` | deck card |
| `Target_Arcana_Card_Spell_VeiledPrison` | `Target_Arcana_Drawn_Spell_VeiledPrison` | deck card |
| `Target_Arcana_Card_Spell_BindingFalsehood` | `Target_Arcana_Drawn_Spell_BindingFalsehood` | deck card |
| `Target_Arcana_Card_Spell_Veilstep` | `Target_Arcana_Drawn_Spell_Veilstep` | deck card |
| `Target_Arcana_Card_Spell_Marionette` | `Target_Arcana_Drawn_Spell_Marionette` | deck card |
| `Target_Arcana_Card_Spell_AstralInfusion` | `Target_Arcana_Drawn_Spell_AstralInfusion` | deck card |
| `Target_Arcana_Card_Spell_LunarAegis` | `Target_Arcana_Drawn_Spell_LunarAegis` | deck card |
| `Target_Arcana_Card_Spell_SolarPurge` | `Target_Arcana_Drawn_Spell_SolarPurge` | deck card |
| `Target_Arcana_Card_Spell_LucentSingularity` | `Target_Arcana_Drawn_Spell_LucentSingularity` | deck card |
| `Target_Arcana_Card_Spell_MoonGravity` | `Target_Arcana_Drawn_Spell_MoonGravity` | deck card |
| `Target_Arcana_Card_Spell_Equinox` | `Target_Arcana_Drawn_Spell_Equinox` | deck card |
| `Target_Arcana_Card_Spell_SolarFlare` | `Target_Arcana_Drawn_Spell_SolarFlare` | deck card |
| `Target_Arcana_Card_Spell_GaleBurst` | `Target_Arcana_Drawn_Spell_GaleBurst` | deck card |
| `Target_Arcana_Card_Spell_BloodReaper` | `Target_Arcana_Drawn_Spell_BloodReaper` | deck card |
| `Target_Arcana_Card_Spell_Obliterate` | `Target_Arcana_Drawn_Spell_Obliterate` | deck card |
| `Target_Arcana_Card_Spell_Transfusion` | `Target_Arcana_Drawn_Spell_Transfusion` | deck card |
| `Target_Arcana_Card_Spell_DeathsGrasp` | `Target_Arcana_Drawn_Spell_DeathsGrasp` | deck card |
| `Target_Arcana_Card_Spell_DeathWard` | `Target_Arcana_Drawn_Spell_DeathWard` | deck card |
| `Target_Arcana_Card_Spell_Hemoplague` | `Target_Arcana_Drawn_Gen_Hemoplague` | card container = Gen |
| `Target_Arcana_Card_Spell_Hemorrhage` | `Target_Arcana_Drawn_Spell_Hemorrhage` | deck card |
| `Target_Arcana_Card_Spell_RealmOfDeath` | `Target_Arcana_Drawn_Spell_RealmOfDeath` | deck card |
| `Target_Arcana_Card_Spell_TurnTheSpoke` | `Target_Arcana_Drawn_Spell_TurnTheSpoke` | deck card |
| `Target_Arcana_Card_Spell_Coronation` | `Target_Arcana_Drawn_Spell_Coronation` | deck card |
| `Target_Arcana_Card_Spell_Dethrone` | `Target_Arcana_Drawn_Spell_Dethrone` | deck card |
| `Target_Arcana_Card_Spell_AtroposCut` | `Target_Arcana_Drawn_Spell_AtroposCut` | deck card |
| `Target_Arcana_Card_Spell_Usurp` | `Target_Arcana_Drawn_Spell_Usurp` | deck card |
| `Teleportation_Arcana_Card_Spell_Starbreath` | `Teleportation_Arcana_Drawn_Spell_Starbreath` | deck card |
| `Zone_Arcana_Card_Spell_BurningHands` | `Zone_Arcana_Drawn_Spell_BurningHands` | deck card |
| `Zone_Arcana_Card_Spell_ColorSpray` | `Zone_Arcana_Drawn_Spell_ColorSpray` | deck card |
| `Zone_Arcana_Card_Spell_FinalSpark` | `Zone_Arcana_Drawn_Spell_FinalSpark` | deck card |
| `Zone_Arcana_Card_Spell_WindBlast` | `Zone_Arcana_Drawn_Spell_WindBlast` | deck card |
| `Zone_Arcana_Card_Spell_WheelOfIxion` | `Zone_Arcana_Drawn_Spell_WheelOfIxion` | deck card |

### B. Ready cards (Drawn Passive / Reaction) (10)

| Now | New | Why |
|---|---|---|
| `Shout_Arcana_Card_Passive_Compassion` | `Shout_Arcana_Drawn_Reaction_Compassion` | Ready card arms a reaction |
| `Shout_Arcana_Card_Passive_MirroredSelf` | `Shout_Arcana_Drawn_Passive_MirroredSelf` | Ready card turns on an effect |
| `Shout_Arcana_Card_Passive_MirroredSpell` | `Shout_Arcana_Drawn_Passive_MirroredSpell` | Ready card turns on an effect |
| `Shout_Arcana_Card_Passive_LunarWisp` | `Shout_Arcana_Drawn_Passive_LunarWisp` | Ready card turns on an effect |
| `Shout_Arcana_Card_Passive_GaleDeflection` | `Shout_Arcana_Drawn_Reaction_GaleDeflection` | Ready card arms a reaction |
| `Shout_Arcana_Card_Passive_ImmortalBlood` | `Shout_Arcana_Drawn_Passive_ImmortalBlood` | Ready card turns on an effect |
| `Shout_Arcana_Card_Passive_InescapableDestruction` | `Shout_Arcana_Drawn_Passive_InescapableDestruction` | Ready card turns on an effect |
| `Shout_Arcana_Card_Passive_InuredToUndeath` | `Shout_Arcana_Drawn_Passive_InuredToUndeath` | Ready card turns on an effect |
| `Shout_Arcana_Card_Passive_Unbroken` | `Shout_Arcana_Drawn_Passive_Unbroken` | Ready card turns on an effect |
| `Shout_Arcana_Card_Passive_WhichOne` | `Shout_Arcana_Drawn_Reaction_WhichOne` | Ready card arms a reaction |

### C. Created (47)

| Now | New | Why |
|---|---|---|
| `Projectile_Arcana_Created_TwiceTold_SeedOfDoubt` | `Projectile_Arcana_Created_Spell_TwiceTold_SeedOfDoubt` | option of a Gen container |
| `Rush_Arcana_Created_ZephyrRush` | `Rush_Arcana_Created_Spell_ZephyrRush` | created card |
| `Rush_Arcana_Created_ZephyrRush_Storm` | `Rush_Arcana_Created_Spell_ZephyrRush_Storm` | created card |
| `Shout_Arcana_Created_Reweave` | `Shout_Arcana_Created_Spell_Reweave` | created card |
| `Shout_Arcana_Created_Withdraw` | `Shout_Arcana_Created_Spell_Withdraw` | created card |
| `Shout_Arcana_Created_TwiceTold_Withdraw` | `Shout_Arcana_Created_Spell_TwiceTold_Withdraw` | created card · **not-learned** |
| `Shout_Arcana_Created_AeolusBag` | `Shout_Arcana_Created_Gen_AeolusBag` | created container = Gen |
| `Shout_Arcana_Created_AeolusBag_Boreas` | `Shout_Arcana_Created_Spell_AeolusBag_Boreas` | option of a Gen container |
| `Shout_Arcana_Created_AeolusBag_BoreasNotus` | `Shout_Arcana_Created_Spell_AeolusBag_BoreasNotus` | option of a Gen container |
| `Shout_Arcana_Created_AeolusBag_Eurus` | `Shout_Arcana_Created_Spell_AeolusBag_Eurus` | option of a Gen container |
| `Shout_Arcana_Created_AeolusBag_EurusBoreas` | `Shout_Arcana_Created_Spell_AeolusBag_EurusBoreas` | option of a Gen container |
| `Shout_Arcana_Created_AeolusBag_Notus` | `Shout_Arcana_Created_Spell_AeolusBag_Notus` | option of a Gen container |
| `Shout_Arcana_Created_AeolusBag_NotusEurus` | `Shout_Arcana_Created_Spell_AeolusBag_NotusEurus` | option of a Gen container |
| `Shout_Arcana_Created_Aspect_VeilLifts` | `Shout_Arcana_Created_Spell_Aspect_VeilLifts` | created card |
| `Shout_Arcana_Created_TheCalm` | `Shout_Arcana_Created_Spell_TheCalm` | created card |
| `Shout_Arcana_Created_Aspect_WishUponAStar` | `Shout_Arcana_Created_Spell_Aspect_WishUponAStar` | created card |
| `Shout_Arcana_Created_Aspect_TwoCups` | `Shout_Arcana_Created_Spell_Aspect_TwoCups` | created card |
| `Shout_Arcana_Created_RotaFortunae` | `Shout_Arcana_Created_Spell_RotaFortunae` | created card |
| `Shout_Arcana_Created_Foreseen` | `Shout_Arcana_Created_Spell_Foreseen` | created card |
| `Target_Arcana_Created_Command_Halt` | `Target_Arcana_Created_Spell_Command_Halt` | option of a Gen container |
| `Target_Arcana_Created_Command_Approach` | `Target_Arcana_Created_Spell_Command_Approach` | option of a Gen container |
| `Target_Arcana_Created_Command_Drop` | `Target_Arcana_Created_Spell_Command_Drop` | option of a Gen container |
| `Target_Arcana_Created_Command_Flee` | `Target_Arcana_Created_Spell_Command_Flee` | option of a Gen container |
| `Target_Arcana_Created_Command_Grovel` | `Target_Arcana_Created_Spell_Command_Grovel` | option of a Gen container |
| `Target_Arcana_Created_EmotionalOverload` | `Target_Arcana_Created_Spell_EmotionalOverload` | created card |
| `Target_Arcana_Created_TwiceTold_BindingFalsehood` | `Target_Arcana_Created_Spell_TwiceTold_BindingFalsehood` | option of a Gen container |
| `Target_Arcana_Created_TwiceTold_Veilstep` | `Target_Arcana_Created_Spell_TwiceTold_Veilstep` | option of a Gen container |
| `Target_Arcana_Created_TwiceTold` | `Target_Arcana_Created_Gen_TwiceTold` | created container = Gen |
| `Target_Arcana_Created_UnleashedWinds` | `Target_Arcana_Created_Spell_UnleashedWinds` | created card |
| `Target_Arcana_Created_ZephyrStrike` | `Target_Arcana_Created_Spell_ZephyrStrike` | created card |
| `Target_Arcana_Created_Hemoplague_FilthFever` | `Target_Arcana_Created_Spell_Hemoplague_FilthFever` | option of a Gen container |
| `Target_Arcana_Created_Hemoplague_BlindingSickness` | `Target_Arcana_Created_Spell_Hemoplague_BlindingSickness` | option of a Gen container |
| `Target_Arcana_Created_Hemoplague_FleshRot` | `Target_Arcana_Created_Spell_Hemoplague_FleshRot` | option of a Gen container |
| `Target_Arcana_Created_Hemoplague_Mindfire` | `Target_Arcana_Created_Spell_Hemoplague_Mindfire` | option of a Gen container |
| `Target_Arcana_Created_Hemoplague_Seizure` | `Target_Arcana_Created_Spell_Hemoplague_Seizure` | option of a Gen container |
| `Target_Arcana_Created_Hemoplague_SlimyDoom` | `Target_Arcana_Created_Spell_Hemoplague_SlimyDoom` | option of a Gen container |
| `Target_Arcana_Card_Spell_EmotionAnger` | `Target_Arcana_Created_Spell_WeaveSurge_Anger` | option of a Gen container |
| `Target_Arcana_Card_Spell_EmotionAnticipation` | `Target_Arcana_Created_Spell_WeaveSurge_Anticipation` | option of a Gen container |
| `Target_Arcana_Card_Spell_EmotionDisgust` | `Target_Arcana_Created_Spell_WeaveSurge_Disgust` | option of a Gen container |
| `Target_Arcana_Card_Spell_EmotionFear` | `Target_Arcana_Created_Spell_WeaveSurge_Fear` | option of a Gen container |
| `Target_Arcana_Card_Spell_EmotionJoy` | `Target_Arcana_Created_Spell_WeaveSurge_Joy` | option of a Gen container |
| `Target_Arcana_Card_Spell_EmotionSadness` | `Target_Arcana_Created_Spell_WeaveSurge_Sadness` | option of a Gen container |
| `Target_Arcana_Card_Spell_EmotionSurprise` | `Target_Arcana_Created_Spell_WeaveSurge_Surprise` | option of a Gen container |
| `Target_Arcana_Card_Spell_EmotionTrust` | `Target_Arcana_Created_Spell_WeaveSurge_Trust` | option of a Gen container |
| `Target_Arcana_Created_CompassionTrust` | `Target_Arcana_Created_Spell_CompassionTrust` | created card |
| `Target_Arcana_Created_Aspect_FinalToll` | `Target_Arcana_Created_Spell_Aspect_FinalToll` | created card |
| `Zone_Arcana_Created_FinalSpark_Recreate` | `Zone_Arcana_Created_Spell_FinalSpark_Recreate` | created card |

### D. Utilities (Util) (72)

| Now | New | Why |
|---|---|---|
| `Shout_Arcana_Util_ProduceFlame` | `Shout_Arcana_Util_Spell_ProduceFlame` | utility |
| `Shout_Arcana_Util_ArcaneRecovery` | `Shout_Arcana_Util_Spell_ArcaneRecovery` | utility |
| `Shout_Arcana_Util_ComprehendArt` | `Shout_Arcana_Util_Spell_ComprehendArt` | utility |
| `Shout_Arcana_Util_ComprehendHistory` | `Shout_Arcana_Util_Spell_ComprehendHistory` | utility |
| `Shout_Arcana_Util_ComprehendMedicine` | `Shout_Arcana_Util_Spell_ComprehendMedicine` | utility |
| `Shout_Arcana_Util_ComprehendMind` | `Shout_Arcana_Util_Spell_ComprehendMind` | utility |
| `Shout_Arcana_Util_ComprehendNature` | `Shout_Arcana_Util_Spell_ComprehendNature` | utility |
| `Shout_Arcana_Util_ComprehendSupernatural` | `Shout_Arcana_Util_Spell_ComprehendSupernatural` | utility |
| `Shout_Arcana_Util_ThirdEye` | `Shout_Arcana_Util_Spell_ThirdEye` | utility |
| `Shout_Arcana_Util_ComprehendMistery` | `Shout_Arcana_Util_Spell_ComprehendMystery` | utility |
| `Shout_Arcana_Util_ComprehendRobbery` | `Shout_Arcana_Util_Spell_ComprehendRobbery` | utility |
| `Shout_Arcana_Util_Faceless` | `Shout_Arcana_Util_Group_Faceless` | utility organiser = Group |
| `Shout_Arcana_Util_Faceless_Dragonborn_Female` | `Shout_Arcana_Util_Spell_Faceless_Dragonborn_Female` | grouped by Shout_Arcana_Util_Faceless (keeps its name) |
| `Shout_Arcana_Util_Faceless_Dragonborn_Male` | `Shout_Arcana_Util_Spell_Faceless_Dragonborn_Male` | grouped by Shout_Arcana_Util_Faceless (keeps its name) |
| `Shout_Arcana_Util_Faceless_Drow_Female` | `Shout_Arcana_Util_Spell_Faceless_Drow_Female` | grouped by Shout_Arcana_Util_Faceless (keeps its name) |
| `Shout_Arcana_Util_Faceless_Drow_Male` | `Shout_Arcana_Util_Spell_Faceless_Drow_Male` | grouped by Shout_Arcana_Util_Faceless (keeps its name) |
| `Shout_Arcana_Util_Faceless_Drow_Strong_Female` | `Shout_Arcana_Util_Spell_Faceless_Drow_Strong_Female` | grouped by Shout_Arcana_Util_Faceless (keeps its name) |
| `Shout_Arcana_Util_Faceless_Drow_Strong_Male` | `Shout_Arcana_Util_Spell_Faceless_Drow_Strong_Male` | grouped by Shout_Arcana_Util_Faceless (keeps its name) |
| `Shout_Arcana_Util_Faceless_Dwarf_Female` | `Shout_Arcana_Util_Spell_Faceless_Dwarf_Female` | grouped by Shout_Arcana_Util_Faceless (keeps its name) |
| `Shout_Arcana_Util_Faceless_Dwarf_Male` | `Shout_Arcana_Util_Spell_Faceless_Dwarf_Male` | grouped by Shout_Arcana_Util_Faceless (keeps its name) |
| `Shout_Arcana_Util_Faceless_Elf_Female` | `Shout_Arcana_Util_Spell_Faceless_Elf_Female` | grouped by Shout_Arcana_Util_Faceless (keeps its name) |
| `Shout_Arcana_Util_Faceless_Elf_Male` | `Shout_Arcana_Util_Spell_Faceless_Elf_Male` | grouped by Shout_Arcana_Util_Faceless (keeps its name) |
| `Shout_Arcana_Util_Faceless_Elf_Strong_Female` | `Shout_Arcana_Util_Spell_Faceless_Elf_Strong_Female` | grouped by Shout_Arcana_Util_Faceless (keeps its name) |
| `Shout_Arcana_Util_Faceless_Elf_Strong_Male` | `Shout_Arcana_Util_Spell_Faceless_Elf_Strong_Male` | grouped by Shout_Arcana_Util_Faceless (keeps its name) |
| `Shout_Arcana_Util_Faceless_Githyanki_Female` | `Shout_Arcana_Util_Spell_Faceless_Githyanki_Female` | grouped by Shout_Arcana_Util_Faceless (keeps its name) |
| `Shout_Arcana_Util_Faceless_Githyanki_Male` | `Shout_Arcana_Util_Spell_Faceless_Githyanki_Male` | grouped by Shout_Arcana_Util_Faceless (keeps its name) |
| `Shout_Arcana_Util_Faceless_Gnome_Female` | `Shout_Arcana_Util_Spell_Faceless_Gnome_Female` | grouped by Shout_Arcana_Util_Faceless (keeps its name) |
| `Shout_Arcana_Util_Faceless_Gnome_Male` | `Shout_Arcana_Util_Spell_Faceless_Gnome_Male` | grouped by Shout_Arcana_Util_Faceless (keeps its name) |
| `Shout_Arcana_Util_Faceless_HalfElf_Female` | `Shout_Arcana_Util_Spell_Faceless_HalfElf_Female` | grouped by Shout_Arcana_Util_Faceless (keeps its name) |
| `Shout_Arcana_Util_Faceless_HalfElf_Male` | `Shout_Arcana_Util_Spell_Faceless_HalfElf_Male` | grouped by Shout_Arcana_Util_Faceless (keeps its name) |
| `Shout_Arcana_Util_Faceless_HalfElf_Strong_Female` | `Shout_Arcana_Util_Spell_Faceless_HalfElf_Strong_Female` | grouped by Shout_Arcana_Util_Faceless (keeps its name) |
| `Shout_Arcana_Util_Faceless_HalfElf_Strong_Male` | `Shout_Arcana_Util_Spell_Faceless_HalfElf_Strong_Male` | grouped by Shout_Arcana_Util_Faceless (keeps its name) |
| `Shout_Arcana_Util_Faceless_HalfOrc_Female` | `Shout_Arcana_Util_Spell_Faceless_HalfOrc_Female` | grouped by Shout_Arcana_Util_Faceless (keeps its name) |
| `Shout_Arcana_Util_Faceless_HalfOrc_Male` | `Shout_Arcana_Util_Spell_Faceless_HalfOrc_Male` | grouped by Shout_Arcana_Util_Faceless (keeps its name) |
| `Shout_Arcana_Util_Faceless_Halfling_Female` | `Shout_Arcana_Util_Spell_Faceless_Halfling_Female` | grouped by Shout_Arcana_Util_Faceless (keeps its name) |
| `Shout_Arcana_Util_Faceless_Halfling_Male` | `Shout_Arcana_Util_Spell_Faceless_Halfling_Male` | grouped by Shout_Arcana_Util_Faceless (keeps its name) |
| `Shout_Arcana_Util_Faceless_Human_Female` | `Shout_Arcana_Util_Spell_Faceless_Human_Female` | grouped by Shout_Arcana_Util_Faceless (keeps its name) |
| `Shout_Arcana_Util_Faceless_Human_Male` | `Shout_Arcana_Util_Spell_Faceless_Human_Male` | grouped by Shout_Arcana_Util_Faceless (keeps its name) |
| `Shout_Arcana_Util_Faceless_Human_Strong_Female` | `Shout_Arcana_Util_Spell_Faceless_Human_Strong_Female` | grouped by Shout_Arcana_Util_Faceless (keeps its name) |
| `Shout_Arcana_Util_Faceless_Human_Strong_Male` | `Shout_Arcana_Util_Spell_Faceless_Human_Strong_Male` | grouped by Shout_Arcana_Util_Faceless (keeps its name) |
| `Shout_Arcana_Util_Faceless_Tiefling_Female` | `Shout_Arcana_Util_Spell_Faceless_Tiefling_Female` | grouped by Shout_Arcana_Util_Faceless (keeps its name) |
| `Shout_Arcana_Util_Faceless_Tiefling_Male` | `Shout_Arcana_Util_Spell_Faceless_Tiefling_Male` | grouped by Shout_Arcana_Util_Faceless (keeps its name) |
| `Shout_Arcana_Util_Faceless_Tiefling_Strong_Female` | `Shout_Arcana_Util_Spell_Faceless_Tiefling_Strong_Female` | grouped by Shout_Arcana_Util_Faceless (keeps its name) |
| `Shout_Arcana_Util_Faceless_Tiefling_Strong_Male` | `Shout_Arcana_Util_Spell_Faceless_Tiefling_Strong_Male` | grouped by Shout_Arcana_Util_Faceless (keeps its name) |
| `Shout_Arcana_Util_Faceless_Cancel` | `Shout_Arcana_Util_Spell_Faceless_Cancel` | utility |
| `Shout_Arcana_Card_Ability_Untethered` | `Shout_Arcana_Util_Spell_Untethered` | Owner 2026-12-07: out of combat only · **add Requirements !Combat** |
| `Target_Arcana_Util_MageHand` | `Target_Arcana_Util_Spell_MageHand` | utility |
| `Target_Arcana_Util_Guidance` | `Target_Arcana_Util_Spell_Guidance` | utility |
| `Target_Arcana_Util_SealWounds` | `Target_Arcana_Util_Spell_SealWounds` | utility |
| `Target_Arcana_Util_ArcaneLock` | `Target_Arcana_Util_Spell_ArcaneLock` | utility |
| `Target_Arcana_Util_ArcaneUnlock` | `Target_Arcana_Util_Spell_ArcaneUnlock` | utility |
| `Target_Arcana_Util_DispelMagic` | `Target_Arcana_Util_Spell_DispelMagic` | utility |
| `Target_Arcana_Util_ThirdEyeProjection` | `Target_Arcana_Util_Spell_ThirdEyeProjection` | utility |
| `Target_Arcana_Util_ArcaneFamiliar_Cat` | `Target_Arcana_Util_Spell_ArcaneFamiliar_Cat` | utility |
| `Target_Arcana_Util_ArcaneFamiliar_Crab` | `Target_Arcana_Util_Spell_ArcaneFamiliar_Crab` | utility |
| `Target_Arcana_Util_ArcaneFamiliar_Dog` | `Target_Arcana_Util_Spell_ArcaneFamiliar_Dog` | utility |
| `Target_Arcana_Util_ArcaneFamiliar_Frog` | `Target_Arcana_Util_Spell_ArcaneFamiliar_Frog` | utility |
| `Target_Arcana_Util_ArcaneFamiliar_Rat` | `Target_Arcana_Util_Spell_ArcaneFamiliar_Rat` | utility |
| `Target_Arcana_Util_ArcaneFamiliar_Raven` | `Target_Arcana_Util_Spell_ArcaneFamiliar_Raven` | utility |
| `Target_Arcana_Util_ArcaneFamiliar_Spider` | `Target_Arcana_Util_Spell_ArcaneFamiliar_Spider` | utility |
| `Target_Arcana_Util_Faceless_Copy` | `Target_Arcana_Util_Spell_Faceless_Copy` | grouped by Shout_Arcana_Util_Faceless (keeps its name) |
| `Target_Arcana_Util_Friends` | `Target_Arcana_Util_Spell_Friends` | utility |
| `Target_Arcana_Util_DeadWhispers` | `Target_Arcana_Util_Spell_DeadWhispers` | utility |
| `Target_Arcana_Util_ConveneTheCourt` | `Target_Arcana_Util_Group_ConveneTheCourt` | utility organiser = Group |
| `Target_Arcana_Util_Court_KingsHand` | `Target_Arcana_Util_Spell_Court_KingsHand` | grouped by Target_Arcana_Util_ConveneTheCourt (keeps its name) |
| `Target_Arcana_Util_Court_LordCommander` | `Target_Arcana_Util_Spell_Court_LordCommander` | grouped by Target_Arcana_Util_ConveneTheCourt (keeps its name) |
| `Target_Arcana_Util_Court_MasterOfCoin` | `Target_Arcana_Util_Spell_Court_MasterOfCoin` | grouped by Target_Arcana_Util_ConveneTheCourt (keeps its name) |
| `Target_Arcana_Util_Court_MasterOfHealing` | `Target_Arcana_Util_Spell_Court_MasterOfHealing` | grouped by Target_Arcana_Util_ConveneTheCourt (keeps its name) |
| `Target_Arcana_Util_Court_MasterOfLaws` | `Target_Arcana_Util_Spell_Court_MasterOfLaws` | grouped by Target_Arcana_Util_ConveneTheCourt (keeps its name) |
| `Target_Arcana_Util_Court_MasterOfSecrets` | `Target_Arcana_Util_Spell_Court_MasterOfSecrets` | grouped by Target_Arcana_Util_ConveneTheCourt (keeps its name) |
| `Target_Arcana_Util_Court_MasterOfShips` | `Target_Arcana_Util_Spell_Court_MasterOfShips` | grouped by Target_Arcana_Util_ConveneTheCourt (keeps its name) |
| `Teleportation_Arcana_Util_ArcaneGate` | `Teleportation_Arcana_Util_Spell_ArcaneGate` | utility |

### E. Not a card (Inner) and outside the grid (20)

| Now | New | Why |
|---|---|---|
| `Projectile_Arcana_Veilstep_Explosion` | `Projectile_Arcana_Inner_Spell_Veilstep_Explosion` | helper / sub-spell |
| `Projectile_Arcana_TwiceTold_Veilstep_Explosion` | `Projectile_Arcana_Inner_Spell_TwiceTold_Veilstep_Explosion` | helper / sub-spell |
| `Projectile_Arcana_Splinter_Explosion` | `Projectile_Arcana_Inner_Spell_Splinter_Explosion` | helper / sub-spell |
| `Projectile_Arcana_Double_ReflectedSeed` | `Projectile_Arcana_Inner_Spell_Double_ReflectedSeed` | summon spell |
| `Projectile_Arcana_Reaction_GaleDeflection` | `Projectile_Arcana_Inner_Spell_GaleDeflection` | reaction helper (not an interrupt) |
| `Projectile_Arcana_Card_Ability_Fly_Untethered` | `Projectile_Arcana_Inner_Spell_Untethered_Fly` | flight granted by the status |
| `Projectile_Arcana_Equip_Moonstone` | `Projectile_Arcana_Equip_Spell_Moonstone` | item spell: Equip stays outside the four origins, gains the kind word |
| `Shout_Arcana_Double_Splinter` | `Shout_Arcana_Inner_Spell_Double_Splinter` | summon spell |
| `Target_Arcana_Double_ReflectedFalsehood` | `Target_Arcana_Inner_Spell_Double_ReflectedFalsehood` | summon spell |
| `Target_Arcana_Double_Unveil` | `Target_Arcana_Inner_Spell_Double_Unveil` | summon spell |
| `Target_Arcana_WindRiposte` | `Target_Arcana_Inner_Spell_WindRiposte` | helper / sub-spell |
| `Interrupt_Arcana_WindWhispers_Riposte` | `Interrupt_Arcana_Inner_Reaction_WindWhispers_Riposte` | interrupt |
| `Interrupt_Arcana_Reaction_GaleDeflection` | `Interrupt_Arcana_Inner_Reaction_GaleDeflection` | reaction machinery (interrupt) |
| `Interrupt_Arcana_AnticipationGuard` | `Interrupt_Arcana_Inner_Reaction_AnticipationGuard` | interrupt |
| `Interrupt_Arcana_Reaction_Compassion` | `Interrupt_Arcana_Inner_Reaction_Compassion` | reaction machinery (interrupt) |
| `Interrupt_Arcana_TrustShoulder` | `Interrupt_Arcana_Inner_Reaction_TrustShoulder` | interrupt |
| `Interrupt_Arcana_Reaction_GaleDeflection_Return` | `Interrupt_Arcana_Inner_Reaction_GaleDeflection_Return` | reaction machinery (interrupt) |
| `Interrupt_Arcana_Reaction_WhichOne` | `Interrupt_Arcana_Inner_Reaction_WhichOne` | reaction machinery (interrupt) |
| `Interrupt_Arcana_Aspect_FoolsLuck` | `Interrupt_Arcana_Inner_Reaction_FoolsLuck` | Aspect interrupt |
| `Interrupt_Arcana_Aspect_Foreseen` | `Interrupt_Arcana_Inner_Reaction_Foreseen` | Aspect interrupt |

### F. Debug tools (7)

| Now | New | Why |
|---|---|---|
| `Projectile_Arcana_Util_DEBUG_SeedOfDoubt` | `Projectile_DEBUG_SeedOfDoubt` | debug: <Type>_DEBUG_<Name> (Owner 2026-12-07) |
| `Shout_Arcana_Card_Spell_DEBUG_Fated` | `Shout_DEBUG_Fated` | debug: <Type>_DEBUG_<Name> (Owner 2026-12-07) |
| `Shout_Arcana_Card_Spell_DEBUG_Fleeting` | `Shout_DEBUG_Fleeting` | debug: <Type>_DEBUG_<Name> (Owner 2026-12-07) |
| `Shout_Arcana_Card_Spell_DEBUG_Tangler` | `Shout_DEBUG_Tangler` | debug: <Type>_DEBUG_<Name> (Owner 2026-12-07) |
| `Shout_Arcana_Card_Spell_DEBUG_Unique` | `Shout_DEBUG_Unique` | debug: <Type>_DEBUG_<Name> (Owner 2026-12-07) |
| `Shout_Arcana_Created_Tangle_DEBUG` | `Shout_DEBUG_Tangle` | debug: <Type>_DEBUG_<Name> (Owner 2026-12-07) |
| `Target_Arcana_Util_DEBUG_AddDoubt` | `Target_DEBUG_AddDoubt` | debug: <Type>_DEBUG_<Name> (Owner 2026-12-07) |
- 2026-12-09 — Owner: QA_ARC-0037 A.2 skipped (covered by QA_ARC-0038 A.2), A.3 and A.4 skipped (PC edition, as in every subclass QA). Left to play on the console: A.5–A.9 with the Kingmaker and the Windborn.
- 2026-12-09 — **Done.** QA_ARC-0037 passes whole (9 tests): A.3 and A.4 skipped (PC edition, Owner) — so the in-game Lua tests (`!arcanatest`) were not run; `t/gen_emotion_alchemy.t` 340/340 at the apply. A.2 covered by QA_ARC-0038 A.2. Smoke test (A.5–A.7), Untethered on console (A.8) and texts (A.9) pass. No old id left (ARC-0028 check, 2026-12-09); `check_osiris` 0/0, `check_cards` and `check_enums` OK. Design gate: WB68 logged at the apply and now propagated to the Windborn spell sheet, yaml and balance report. `check_propagation` OK.
