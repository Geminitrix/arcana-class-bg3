---
id: ARC-0039
title: "Remove the mod's unreferenced entries and stray files"
type: chore
epic: EPIC_Rework_Subclasses
subclass: all
status: ready
owner: Mod Engineer
implementation: owner
priority: should
value: 2
effort: 2
inputs: [50_ENGINEERING/51_Mod_Source (synced 2026-12-08), the scan below]
outputs: [game files (Stats, a root template, GUI icons), 90_ARCHIVE/94_Safety_Backups/ARC-0039_<date>/, 05_LIVE_CONTEXT catalogs, 25.05_inventory]
blocked_by: []
sprint:
created: 2026-12-08
---

# ARC-0039 · Remove the mod's unreferenced entries and stray files

**Goal:** the mod holds nothing that no progression, list, template, Stats entry, Osiris goal, Lua or Khonsu script
calls or instantiates.
**Intent:** the Toolkit and the catalogs show only what plays; nothing dead is translated, typed or tested again.

## Decision (Owner, 2026-12-08)

Remove **everything in the list below except the DEBUG tools**, published entries included: an exception to OR-10's
"a published entry is never deleted", taken for these entries only (they do nothing in a save: no progression grants
them, nothing applies them). Everything goes to `94_Safety_Backups/ARC-0039_<date>/` first (OR-12, OR-60).

## The scan (2026-12-08, after `sync_data`)

Every Stats entry of `Public/…/Stats/Generated/Data/*.txt`, searched as a whole word in the other Stats entries, every
LSX of `Public/…`, the 13 root templates (converted with Divine), the Osiris goals (comments stripped), the
`ScriptExtender` Lua/JSON and `ArcanaHelpers.khn`; then reachability from those roots, so an entry used only by an
unreferenced entry is unreferenced too. Script: `55/_wip/ARC-0039/orphans.pl`.

### Remove

| Area | Entries |
|---|---|
| Veilwalker | `Arcana_Passive_Aspect_HighPriestess_Awakened_III_Damage`, `Projectile_Arcana_Inner_Spell_TwiceTold_Veilstep_Explosion_3`; `Arcana_Passive_Aspect_HighPriestess_Awakened_III` once ARC-0020 moves its `UnlockSpell` to `ASPECT_AWAKENED_HIGHPRIESTESS_III` (DV45) |
| Base class, levels 13–20 (no progression grants them) | `Arcana_Passive_ArcaneOverflow` + `ARCANE_OVERFLOW_USED`, `Arcana_Passive_ArcaneAvatar`, `Arcana_Passive_ArcaneMastery` + `ARCANE_MASTERY_USED`, `Arcana_Passive_ArcaneVeil` |
| Windborn | `Interrupt_Arcana_Inner_Reaction_FoolsLuck` (and the `ArcanaFoolsLuck` resource if nothing else uses it), `GALE_DEFLECT_MISSILES`, `WANDERLUST_HIT_TECH` |
| Others | `REJUVENATION_HELPER`, `REAPER_MARK`; `Shout_Arcana_Util_Spell_ComprehendMystery` (+ `_2`–`_6`) and `COMPREHEND_MISTERY`; `Shout_Arcana_Util_Spell_ComprehendRobbery` (+ `_2`–`_6`) and `COMPREHEND_ROBBERY` |
| Items | root template `ARCANA_BOON_EQP_Head_Liandry` (`c55ef028-1883-416a-8e23-eb34bbc01618`) |
| GUI | icons `ArcaneEssence.DDS`, `ArcaneShards.DDS` (both resolutions) |
| Stray files in `Data` (OR-10) | the 41 `*.bak*` in `Mods/…/Localization/*/`, `Mods/…/GLOSSARY.md` — moved to the backup, not deleted |
| Loca strings no entry uses (ARC-0028, 2026-12-09) | Up to 436 English handles that no text file of the mod references, listed in `55/_wip/ARC-0039/loca_orphans_en_2026-12-09.txt`. The LSF root templates were not searched, so check each one with `orphans.pl` before removing it. They include the seven that still link to ids that no longer exist: `h1e5b5d84gf8fag7d7bgc878g960616bd7ae2` (`ARCANA_WINDSWEPT`), `h109466bcgc911g6210gc459g04b8e29932cc` and `h858daf1egc1d7gac8ega25fg58232679746e` (`…_GaleDeflection_EX`), `h718218cag1da8gb8c6g6b87g1756dcd6c412` (`Shout_IND_HowlOfTheDead_EX`), `hfda61488g9163gb8a3ga2c2g4f7401c5be55` (`…_Friends_EX`), `h6693458aga404g29cdg6025g75ddd2960218` and `hc07dc50dgffa3g5cceg4396gdf94e1bdc268` (`Target_HypnoticGaze`) |
| Toolkit divider name (ARC-0028) | Rename `Target_KINGMAKER SPELL` to `Target_KINGMAKER SPELLS` (every other divider ends in `SPELLS`), in the Toolkit, then update the anchor in `82/stats/gen_lionheart.pl` line 84 |

### Keep (they look unreferenced but work)

| Entry | Why |
|---|---|
| `Interrupt_AttackOfOpportunity` | Overrides the vanilla interrupt of the same name |
| `FELLOW_TRAVELLERS`, `KINGMAKER_NEMESIS`, `KINGMAKER_ANTICIPATION` | The Awakening's named tier statuses (`_SUBCLASS_STANDARD` §7.1): the *Awakening* passive's LSTags show them |
| `Arcana_Passive_TwiceTold_Eidolon` | Goes into the level 7 progression (ARC-0020, DV39) |
| `DEBUG_ArcanaSpells` and the DEBUG spells and statuses | Test tools (Owner, 2026-12-08) |

## Acceptance criteria

- [ ] Every entry above backed up, then removed in the Toolkit (Stats) and in both copies outside it (OR-12)
- [ ] Their text handles removed from the loca of every language, and the orphan strings confirmed by the scan
- [ ] The scan run again: only the "Keep" rows remain
- [ ] The game loads, the Toolkit saves without truncation (count entries before and after)
- [ ] `05.03`/`05.04` catalogs and `25.05_inventory` regenerated; `check_propagation` OK

## Log

- 2026-12-08 — created from the Owner's request in the ARC-0020 session; the scan and the decision above.
- 2026-12-09 — ARC-0028 handed over two rows: orphan loca strings (seven of them link to ids that no longer exist) and the `KINGMAKER SPELL` divider name.
