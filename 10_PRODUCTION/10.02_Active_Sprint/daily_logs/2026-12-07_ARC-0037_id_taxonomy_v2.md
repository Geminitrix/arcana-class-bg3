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
