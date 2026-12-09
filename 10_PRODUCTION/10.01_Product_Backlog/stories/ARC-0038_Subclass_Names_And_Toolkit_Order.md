---
id: ARC-0038
title: "Subclass names everywhere (Veilwalker, Windborn, Palerider, Heartsong, Lionheart) and the Toolkit stats ordered by subclass"
type: chore
epic: EPIC_Rework_Subclasses
subclass: class
status: done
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

- [x] Dry run of the swap reviewed (counts per word and per file, file renames)
- [x] Backup, apply in one `[fechado] ARC-0038` message; 0 old words left outside history and compiled files
- [x] Every Stats file keeps its entry count; `check_osiris` 0 errors; `check_castable` same count as before
- [x] Toolkit: one block per subclass in the agreed order, Awakening at the end of each block, no orphan in ARCANA
      that a name places
- [x] The Owner compiles the Story (`0 error(s)`), opens the Toolkit, runs `!arcanatest`; the class and subclass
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
- 2026-12-07 — **Applied (`[fechado] ARC-0038`).** Backup of the 4 mod parts (585 files) in
  `94_Safety_Backups/ARC-0038_2026-12-07`; `rename_words.pl --apply`: 108 files written, 36 renamed (16 goals, 20 class
  icons); 0 old words left in the mod outside `*.bak*` and the compiled Story. `sort_stats.pl` v3 applied. Then two
  fixes in the sorter found by re-running it: what a name-placed entry reaches belongs to that subclass (the Heartsong's
  `EMOTION_ANTICIPATION` / `EMOTION_TRUST` unlock On Guard and Shoulder to Shoulder, which sat under WINDBORN), and
  `core_name` reads v2 ids (every `Interrupt_Arcana_Inner_Reaction_*` looked "similar" to every other); re-applied
  (4 files: 2 interrupts to HEARTSONG, 3 entries reordered inside their own block); a second run changes nothing.
  `check_osiris` 33 goals, 0 errors; every Stats file keeps its entries.
- 2026-12-07 — **Tools, tests, documents.** 176 live files and folders renamed with `git mv` (`21.04`, `21.03`, `23.02`,
  `25.01`–`25.04`, `05.02`, `26.01`, `31.02`, `32.01`, `42.04`, `61.02`, test guide data); 2,140 swaps in 237 live
  files (lines pairing an old and a new name were left and reviewed by hand: "(internal: X)" notes removed, "was the
  Titan" history kept). History stays as written (stories, daily logs, ADRs, `_wip`, patch notes, reports, closed
  SPEC/TOOLKIT/QA files). `gen_emotion_alchemy` maps the new words back in its loca keys (`HW_RESONANT_…`): its patch
  against the game adds no entry and no handle; 340/340 tests. Same 2 old failures elsewhere (`gen_awakening_progress`
  Fool goals, `order_toolkit_guide` Interrupt type). `verify_context` finds every subclass file and progression
  (Lionheart 5 granted). ADR-0011 written, ADR-0002 amended, OR-59 names the subclass words; glossaries updated; 51
  synced (16 goals renamed), catalogs regenerated, test guides re-exported; `QA_ARC-0038` written. → `in_qa`.
- Found, not changed (older than this ticket): 40 Weave Surge texts in `gen_emotion_alchemy` and 3 subclass panel
  texts in `subclass_texts.pl` differ from the game's newer wording (same handles; the game is right); `05.02`
  Veilwalker lists 2 v1 ids (`Shout_Arcana_Double_Splinter`, `Projectile_Arcana_Splinter_Explosion`); the Arcana Test
  Guides page needs `/sync-test-guides` to load the renamed folders.
- 2026-12-07 — **Owner's checks:** Story compiled, `0 error(s)` (QA A.1 pass); Toolkit blocks and order right (A.2 pass);
  class and subclass icons with the right names (A.3 pass). `!arcanatest` and the Script Extender tests (A.4) wait for
  the SE build test; A.5–A.6 still to play. `/sync-test-guides` run: Test Guides page republished with the renamed
  folders and QA_ARC-0037/0038; 37 ARC-0020 results came in from the page (its L1.4 FAIL note is now pass, as the
  Owner set it on the page).
- 2026-12-09 — Owner: QA_ARC-0038 A.4 skipped (PC edition, as in every subclass QA). Left to play: A.5 (Aeolus' Bag, a courtier) and A.6 (texts).
- 2026-12-09 — **Done.** QA_ARC-0038 passes whole (6 tests); A.4 (`!arcanatest`, PC edition) skipped (Owner). The rename touched the Heartsong, Kingmaker and Starchild DECISIONS without a new decision: their 25 dossier artifacts reviewed, `reviewed:` lines refreshed; `check_propagation` OK.
