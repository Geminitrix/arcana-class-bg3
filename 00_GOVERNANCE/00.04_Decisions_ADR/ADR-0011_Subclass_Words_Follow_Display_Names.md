# ADR-0011 · Subclass words follow the display names

- **Status:** Accepted · 2026-12-07 · Owner (ARC-0038) · amends ADR-0002 (subclass words only)

## Context
ADR-0002 kept the mod's internal names, so after the Owner renamed the subclasses for the player (ARC-0021,
2026-10-16) the ids, goals, progressions, files and folders still said `Deceiver`, `Unbound`, `Eternal`, `Resonant` and
`Titan`. Every reader had to translate (`Unbound` = the Windborn), notes like "(internal: Deceiver)" spread through the
documents, and the Toolkit showed blocks under names the player never sees. ARC-0037 had already renamed 218 ids to
taxonomy v2, so the mod was being renamed anyway.

## Decision (Owner answers, 2026-12-07)
1. A subclass word is its display name everywhere: `Deceiver`→`Veilwalker`, `Unbound`→`Windborn`,
   `Eternal`→`Palerider`, `Resonant`→`Heartsong`, `Titan`→`Lionheart` (`Spinner`→`Kingmaker` had no hit). The swap is
   case-sensitive and covers the CAPS form (`DECEIVER_`→`VEILWALKER_`). Lowercase words in sentences are not touched.
2. **Only `Resonant`** becomes Heartsong: `Resonance` is the Temperance Tier I Awakening and keeps its name.
3. **"Palerider"** in every place, the player's text included.
4. Reach: the game (Stats, Lists, Progressions, ClassDescriptions, Lua, Khonsu, Osiris goals, loca, class icons), the
   tools and the live documents. History stays as written: tickets, daily logs, ADRs, `_wip` snapshots, patch notes,
   balance and review reports, the specs and Toolkit guides of closed tickets.
5. Still from ADR-0002: the folder `AspectClass_9d734fbd-…` and the prefixes `ARCANA_` / `Arcana_` stay.

## Consequences
- OR-59 names the subclass words. `82/rename_words.pl` does the swap (dry run, then `--apply` under `[fechado]`).
- Loca keys of the generators keep the old words (`HW_RESONANT_…`): `stats_add.pl` derives a handle from its key, so a
  new key would mint new handles for texts the game already has.
- A save made before ARC-0038 may hold the old ids (as with ARC-0037). The Story is compiled again by the Owner.
- Translations keep their own names (FR *Trompeur*, PT-BR *Enganador*…) until the localization pass.
