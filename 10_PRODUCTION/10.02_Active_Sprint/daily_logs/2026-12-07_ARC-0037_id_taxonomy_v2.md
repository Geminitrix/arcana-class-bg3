# 2026-12-07 · ARC-0037 — Id taxonomy v2 (origin + kind)

**Done:** during ARC-0009 the Owner asked to replace `Arcana_Card_Spell_` and its siblings with a clearer standard.
Answers, one at a time: four origins (`Drawn`, `Created`, `Util`, `Inner`, option C); Untethered becomes a utility
(out of combat only, `Requirements "!Combat"`); containers are `Gen` (the card's options, children `Created`) or `Group`
(organises the bar, children keep their names); Weave Surge stays the deck card (`Drawn_Gen`); passives stay
`Arcana_Passive_<Name>` with four names fixed; nothing has reached players, so everything may be renamed. Checked the
game first: `.txt` and `.stats` hold the same 1186 entries; the repo copy differs by one stale status. Read-only
`map.pl` proposed a name for all 231 roots (variants follow); ticket ARC-0037 holds the standard, the Lua plan, the
sweep of where the ids live and the full table.

**Next:** the Owner approves the table (or corrects Claude's calls); then OR-59 v2, the dry run and one
`[fechado] ARC-0037` apply like ARC-0036. The Lionheart's ids follow v2.

**Approved (later, 2026-12-07):** the Owner approved the table and Claude's calls, with one change: debug tools are
always `<Type>_DEBUG_<Name>` (7 rows changed; 13 debug ids already fit; the Lua keeps the five deck-test ones drawable
through a small `C.DEBUG_CATEGORY` table). OR-59 now holds the v2 rows; 218 roots change. ARC-0037 → `ready`; the
apply waits for a `[fechado] ARC-0037` message.

**Applied (later, 2026-12-07, `[fechado] ARC-0037`):** backup first (323 files), then 66 game files renamed in place plus the
Splinter root template. Entry count and order kept in every Stats file, XML parses, 0 old ids left outside the compiled
Story. Lua reads origin + kind; Untethered has `Requirements !Combat` (Unbound WB68). Generators follow v2;
`gen_emotion_alchemy` keeps its loca keys at v1 so no text handle changes (340/340 tests). `check_osiris` 0 errors,
`check_castable` 90 = 90 before. 51 synced, catalogs regenerated, 896 ids renamed in 131 live documents; the glossary,
templates and workflow docs teach v2. `QA_ARC-0037` written; ARC-0037 → `in_qa`.
Found on the way: `ARCANA_PreCombatBuffs` removes `FLY_UNTETHERED` when combat starts, so Untethered does not carry
into the fight as the Owner described: question to the Owner. Two generator tests failed before this change too
(`gen_awakening_progress.t` Fool goals 3/4/5 vs the game's, `order_toolkit_guide.t` with the new Interrupt type).
**Next:** the Owner compiles the Story, opens the Toolkit, runs `!arcanatest` and `QA_ARC-0037`.

**Untethered answered (later, 2026-12-07):** the Owner chose to back up and remove `ARCANA_PreCombatBuffs`. Its table held
only `FLY_UNTETHERED`, and the status already lasts until the end of the next fight, so the flight carries into it (WB68,
QA_ARC-0037 A.8). The removal waits for a `[fechado] ARC-0037` message (the gate blocked even the backup copy).
Done the same day under `[fechado] ARC-0037`: backup (identical) in `94_Safety_Backups/ARC-0037_PreCombatBuffs_2026-12-07`,
goal removed, 51 synced, `check_osiris` 33 goals with 0 errors.
