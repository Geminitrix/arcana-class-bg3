---
id: ARC-0038
title: "Subclass names everywhere (Veilwalker, Windborn, Palerider, Heartsong, Lionheart) and the Toolkit stats ordered by subclass"
type: chore
epic: EPIC_Rework_Subclasses
subclass: class
status: in_progress
owner: Mod Engineer
implementation: claude
priority: should
value: 4
effort: 4
inputs: [ARC-0037 (rename method), ADR-0002, 82/stats/sort_stats.pl, game Stats/Lists/Progressions/ClassDescriptions/Lua/Khonsu/Osiris/loca/ClassIcons]
outputs: [82/rename_words.pl, 82/stats/sort_stats.pl v3, game files, ADR-0011, live documents and tools that name a subclass]
blocked_by: []
sprint:
created: 2026-12-07
---

# ARC-0038 · Subclass names everywhere and the Toolkit stats ordered by subclass

**Goal:** (1) every internal name of a subclass becomes its display name, in the game files, the Osiris goals, the tools
and the live documents; (2) every Stats file in the Toolkit reads as one block per subclass, in progression order, with
the subclass's Awakening at the end of its block.
**Intent:** nothing changes in play. The Toolkit is hard to read: entries sit far from their subclass (57 "orphans" no
root reaches stay wherever they were, e.g. a dozen `RESONANT_*` statuses under ARCANA) and the Awakening is a block of
its own at the end. The internal names (Deceiver, Unbound, Eternal, Resonant, Titan) no longer match what the player sees.

## Owner's answers (2026-12-07)

- Swaps, **case-sensitive**, the CAPS form too: `Deceiver`→`Veilwalker`, `Unbound`→`Windborn`, `Eternal`→`Palerider`,
  `Resonant`→`Heartsong`, `Spinner`→`Kingmaker`, `Titan`→`Lionheart` (and `DECEIVER`→`VEILWALKER`, …). Osiris goals too.
- **Only `Resonant`** becomes Heartsong: `Resonance` is the name of the Temperance Tier I Awakening and stays.
- **"Palerider" everywhere**, the player's text included ("The Palerider", "Palerider's Plate").
- Reach: **game + tools + live documents**; history (tickets, logs, ADRs, `_wip` snapshots, patch notes) stays as written.
  A new ADR (ADR-0011) records that subclass words follow the display names; the folder name and the `ARCANA_` /
  `Arcana_` prefixes of ADR-0002 stay.
- Toolkit order: `VEILWALKER`, `STARCHILD`, `WINDBORN`, `PALERIDER`, `HEARTSONG`, `KINGMAKER`, `LIONHEART` (when it
  has entries); spells by progression level; passives and statuses the same; the **Awakening at the end of each
  subclass's block** (no AWAKEN group at the end of the file).

## Found while reading (2026-12-07)

- `Spinner` occurs **0** times in the mod: nothing to swap in the game.
- `Titan` (39): the class name in `ClassDescriptions`, progressions, presets, 2 loca lines, and **8 icon files**
  (`ClassIcons/[hotbar/]Titan.DDS` in `Assets` and `AssetsLowRes`). The icon files are renamed with the class;
  `GUI/metadata.lsf` is rebuilt by the Toolkit when packing.
- Translations use their own names (FR *Trompeur*, *L'Éternel*; PT-BR *Enganador*): the English swap does not reach
  them; they follow in the localization pass.
- `Localization/English/english.xml.bak-*` (3 files) are backups living in the mod folder (OR-10): skipped by the swap.
- `New_Stat_Resonant` is a Toolkit leftover entry: reported, not part of this ticket.

## Plan

1. `82/rename_words.pl` — case-sensitive substring swap over the mod's text files (content) and file names; skips
   `*.bak*`, binaries and the compiled Story; `--dry` lists every hit per file and every file rename; `--apply` writes
   (`[fechado] ARC-0038`). Backup first in `94_Safety_Backups`.
2. `82/stats/sort_stats.pl` v3 — groups renamed, LIONHEART added, AWAKEN folded into each subclass (Aspect →
   subclass: HighPriestess→Veilwalker, Star→Starchild, Fool→Windborn, Death→Palerider, Temperance→Heartsong,
   WheelOfFortune→Kingmaker), orphans placed by their name, same order on both sides (`.txt` and `.stats`).
3. Tools and tests that name a subclass follow; live documents through the same swap; ADR-0011.

## Acceptance criteria

- [ ] Dry run of the swap reviewed (counts per word and per file, file renames)
- [ ] Backup, apply in one `[fechado] ARC-0038` message; 0 old words left outside history and compiled files
- [ ] Every Stats file keeps its entry count; `check_osiris` 0 errors; `check_castable` same count as before
- [ ] Toolkit: one block per subclass in the agreed order, Awakening at the end of each block, no orphan in ARCANA
      that a name places
- [ ] The Owner compiles the Story (`0 error(s)`), opens the Toolkit, runs `!arcanatest`; the class and subclass
      icons still show in character creation and on the hotbar

## Log

- 2026-12-07 — created from the Owner's request; answers above. Read-only counts and the current sorter report taken.
- 2026-12-07 — Tools written and dry-run (read-only on Data). **`rename_words.pl`**: 1,874 swaps in 88 files, 36 files
  renamed (20 class icons, 16 goals), 138 ids (report in the scratch `arc38_dry/REPORT.md`); `Spinner` 0; the 8 `.lsf`
  go through Divine (same content back, only internal bytes differ); 37 XML files parse. **`sort_stats.pl` v3** run on
  top of that dry run (`SORT_OVERLAY`): every file in the agreed order (DEBUG, ARCANA, VEILWALKER, STARCHILD, WINDBORN,
  PALERIDER, HEARTSONG, KINGMAKER, then EQUIPMENT / WEAPON / VANILLA as before), Awakening at the end of each block
  (Awakening, I, II, III), 7 AWAKEN dividers dropped, 15/15 files with the same entries in the same order on `.txt` and
  `.stats`, 0 shared, 23 orphans left (class-wide or already in their subclass). Found: the Lionheart placeholder
  progression copies the Heartsong's level 1 (a root two subclasses grant now counts for the first). v3 refuses to run
  before the swap. Apply waits for `[fechado] ARC-0038`; at the apply, tools/tests/docs follow (`gen_emotion_alchemy`
  keeps its v1 loca keys, as in ARC-0037), ADR-0011.
