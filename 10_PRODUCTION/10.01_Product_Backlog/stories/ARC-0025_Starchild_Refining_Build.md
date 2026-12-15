---
id: ARC-0025
title: "Starchild refining build: the game plays SC0–SC32"
type: rework
epic: EPIC_Rework_Subclasses
subclass: starchild
status: done
owner: Mod Engineer
implementation: claude
priority: must
value: 5
effort: 5
inputs: [21.04/Starchild/DESIGN.md, 21.04/Starchild/DECISIONS.md, 25 (*_Starchild_*, pending_build), 22.05/Starchild.md, 61.02/Starchild/]
outputs: [55/SPEC_ARC-0025.md, 55/_wip/Starchild/arc0025/, game files (Stats, LSX, Osiris, loca), 05.02/Starchild.md, 61.02/Starchild/QA_ARC-0025.md (89 of 89), 10.02/daily_logs/2026-12-15_ARC-0025_starchild_done.md]
blocked_by: []
sprint:
created: 2026-10-17
---

# ARC-0025 · Starchild refining build

**Goal:** apply the ARC-0023 refining (SC0–SC32) to the game, stage by stage, following `55/SPEC_ARC-0025.md`.
**Intent:** the game plays the Starchild as `21.04/Starchild/DESIGN.md` describes it, in both editions.

## Acceptance criteria

- [x] Design gate (`_SUBCLASS_STANDARD` §15) and Narrative gate (`32.04`) recorded — Owner, 2026-12-09 (SC45)
- [x] Stage 0: the sizes of `25` (`‹…›` in `pending_build`) decided with the Owner, round by round; arithmetic in `22.05/Starchild.md`
- [x] Probes P1–P6 recorded, plan B applied where one failed — the probes ran in the stage tests and in `QA_ARC-0025` (P1–P13 in its Rule lines)
- [x] Stages 1–5 applied, one `[fechado] ARC-0025` message each; Story compiled with 0 errors after each goal change — features 1–15 and rounds 1–7 in the Log
- [x] `61.02/Starchild/` rows pass in game — `QA_ARC-0025` 89 of 89 done (87 pass, 2 skipped, 0 failed), Owner 2026-12-15
- [x] Stage 6: `25` holds no Starchild `pending_build` block; `05.02` synced; `check_propagation` OK — 2026-12-15

## Gates

- [x] Design gate (`21.04/_SUBCLASS_STANDARD.md` §15) — Owner, 2026-12-09 (SC45); answers below; ids of DESIGN §12.5 approved
- [x] Narrative gate (`32.04`) — `32.04/ARC-0025_Starchild.md`, pass (Owner, 2026-12-09); vanilla names checked
- [x] DoD (`00.03`) — 2026-12-15: QA_ARC-0025 passed whole, propagation OK, cooldowns back in the game

## Log

- 2026-10-17 — created from ARC-0023 at the Owner's go-ahead ("pode prosseguir"); spec skeleton written. Stage 0
  round 1 (the heal core) proposed. Nothing in the game changed.
- 2026-10-17 — R1 (the heal core) approved with the Sun brake amended (SC33); written in `25` and `22.05`. R2 (the Awakening) proposed.
- 2026-10-17 — R2 (the Awakening) approved (SC34); written in `25` and `22.05`. R3 (the cards) proposed.
- 2026-10-17 — R3 (the cards) approved (SC35); written in `25` and `22.05`. R4 (Lantern, Light in the Dark) proposed.
- 2026-10-17 — R4 approved (SC36); every Starchild size is set in `25`. Next: stage 0 preparation — the probe patch for stage 1.
- 2026-10-17 — SC33–SC36 propagated (00.08): DESIGN and the Hymns sheet carry the amended Sun brake, 26.01 the goals and Hesperus charges; other artifacts checked, no change. check_propagation Starchild OK.
- 2026-10-17 — Stage 1 prepared: `_wip/Starchild/arc0025/00_probes.patch` (dry run clean: 27 strings, 18 entries) and the probe goal; guide `61.02/Starchild/GUIDE_ARC-0025_probes.json`, playtest `QA-0003`. Next: `[fechado] ARC-0025` applies stage 1.
- 2026-10-17 — ARC-0027 (Producer, phase D): stage 4 — the probe patch prepared before the rulebook stays as the technical source; the Owner types the build (OR-11). Carries the Design and Narrative gates from ARC-0023.
- 2026-12-09 — Back to the design (stage 3) for the standards pass of `_SUBCLASS_STANDARD` v2.1: SC37–SC42 decided with
  the Owner (level map v2 with Outpouring ranks at 4 and 8, tier names First Star / Starfall / Eclipse, Undying Hope's
  deepest mark, Dawnbringer the capstone at 11, the Great Star answering by itself, Tether a bonus action); DESIGN.md
  rewritten in the Lionheart's layout (Osiris goals per feature, ids in taxonomy v2 for the Design gate); 21.03 and `25`
  updated. Open: Flare at 10 is a level-6 card before the L6 slot (11).
- 2026-12-09 — **Owner exception to OR-4 / OR-11 for this ticket (OR-3):** Claude implements the whole build; **no
  `TOOLKIT_ARC-0025`** — the kit is `SPEC_ARC-0025` and `QA_ARC-0025` only. Writes to `Data` still need a `[fechado]
  ARC-0025` message each (the jt-gate hook); OR-12 holds (both copies, backup, `sync_data`). In the game files the
  Starchild's entries are **grouped by category and, inside each, in the order the player receives them by level**, so
  the Toolkit lists them that way.

## Design gate (`_SUBCLASS_STANDARD` §15) — approved by the Owner 2026-12-09 (SC45)

| # | Question | Answer |
|---|---|---|
| 1 | Pillar and fantasy | *"A healer whose magic is starlight given purpose"*: every card heals or protects the wounded, and the mechanic is hope in the darkest hour (DESIGN §1, §2.2) |
| 2 | Role, no duplicate (`21.08`) | The only healer-first subclass; no other answers allies' HP thresholds (Lionheart and Kingmaker read enemies) |
| 3 | Resource and recharge (`26.01`) | Woven Spell Slots (long rest); Outpouring also costs 10% of her HP unless Afterglow (Comet refills it); the Hymn is a daily choice; marks are a state, not a currency |
| 4 | Power on the curve (`22.05`) | R1–R4 sizes in band (SC33–SC36); the standards pass moves levels only, plus Flare's base (SC43); watch V5 (Dawnbringer at 11), V6 (the Great Star at 3) |
| 5 | One tooltip read; complexity budget | Each child's tooltip speaks for its light only (SC22); 16 buttons on the hotbar (13 containers, Sing a Hymn, Lantern, The Great Star); counters: the marks on portraits and the Awakening countdown |
| 6 | Interactions | Concentration: none in the kit; bonus action: Outpouring, Halo, Elpis' Jar, Sing a Hymn while Unsung — control and set-up on the action (SC44); first-heal gate caps Starfall / Eclipse to one per round (SC19); no refund loop (Final Spark leaves) |
| 7 | 1–12 without 13–20 | Yes: the whole kit lives in 1–12; 13–20 reserved like the class |
| 8 | Intent in one sentence | *The Starchild sings one light a day and answers allies in their darkest hour — Dusk, Nightfall, and the Dawn her heal brings.* |

**One-page checklist** (✅ unless marked): I1–I8 ✅ · S1–S6 ✅, S7 ⚠️ (Waite 1910 and the Orphic Hymns to cite) · W1–W2 ✅ ·
M1–M7 ✅ · K1–K7 ✅ (K7: Elpis' Jar reads every mark) · P1–P12 ✅, P8 ✅ (the AI ignores marks; effects work regardless), P12 🧪
(deck odds of Comet + Outpouring, B6 in `22.05`) · J1–J7 ✅ (J4: level 1 carries ~6 concepts, as the Lionheart) · A1–A3 ✅ ·
B1–B7 ✅, B2 🧪 (Eclipse best case), B5 🧪 (Hymns equal, V3) · X1–X3 ✅ · T1 ✅, T2 🧪 (probes P1–P6: containers locked by
status, marks, StartTurn gate, pull an ally, Lantern off in combat, Undying Hope) · T3–T4 ✅ (ids §12.5 for approval) ·
D1–D2 ✅ · Texts: draft for the Narrative gate · Test plan: `QA_ARC-0025` draft, level by level at the build kit.

## Log (continued)

- 2026-12-09 — SC43 (Flare a level-5 card at 10) and SC44 (Tether and Dawnbringer Actions, correcting Claude's SC40 /
  SC42 reasoning: Outpouring is a bonus action). Propagation done (23.02 regenerated, 22.05, 26.01, 21.08, 31.02,
  32.01, 33.03, 42.04, QA draft D1–D8, 05.02); `check_propagation` Starchild OK. Vanilla name check against
  `english.xml` and the Stats of Shared / Gustav / GustavX: only Comet (a weapon action) and Lantern (items) match.
  Design gate answers above; texts draft `55/_wip/Starchild/arc0025/01_texts.md` for the Narrative gate. Both gates
  wait for the Owner.
- 2026-12-09 — **Design gate and Narrative gate passed** (Owner: "Aprovo os dois"; SC45): ids of DESIGN §12.5
  approved, texts `01_texts.md` approved (`32.04/ARC-0025_Starchild.md`), Comet and Lantern keep their names. Stage 3
  closed; next: the build kit (stage 4) — `SPEC_ARC-0025` rewritten in implementation order and `QA_ARC-0025` level by
  level (no TOOLKIT_ARC, Owner exception above).
- 2026-12-09 — SC46 (Owner): the 3.1 entries that leave are **deleted** from both copies with every reference and
  their unused strings (an Owner exception to OR-10; backup in `94`), and the new entries go in each file's Starchild
  block in level order, card → variants → children, parents first, same order in `.txt` and `.stats`.
- 2026-12-09 — Rulebook (Owner: "Sim, registre"; OR-58): **OR-61** Stats organized by subclass block and level, **OR-62**
  3.1 entries that leave are deleted until 4.0 ships (OR-10 points to it). SC46 now follows OR-61 / OR-62.
- 2026-12-09 — Stage 4 (build kit): `SPEC_ARC-0025` rewritten on the Lionheart's layout (OR-5): feature 0 removes the
  3.1 kit (93 entries, the goal rows, lists, progression, CardDB), features 1–19 in level order with anchors from the
  vanilla Stats (read with Divine, 2026-12-09) and the mod, 13 probes inline with plan B, lists / progression / level map,
  the PC deck. New ids beyond DESIGN §12.5 listed for the Owner's OK. DESIGN §12.2 / §12.3 corrected (cost on the
  container; the level map in `LevelMapValues.lsx`). Next: `QA_ARC-0025` level by level.
- 2026-12-09 — SC47 (Owner: "Aprovo os ids"): the SPEC's extra ids approved. `QA_ARC-0025` status `ready`: 77 level
  tests L1.1–L12.3 and 10 full-run tests from the SPEC (probes P1–P13 in the Rule lines); the earlier drafts moved to
  its appendix; `playtests.pl check` OK. Stage 4 (build kit) done; next: stage 5, the build, one `[fechado] ARC-0025`
  message per step, starting with feature 0 (remove the 3.1 kit).
- 2026-12-09 — **Stage 5, feature 0 applied** (`[fechado] ARC-0025`; OR-62, SC46). Backup
  `94_Safety_Backups/ARC-0025_2026-12-09/` (Public and Editor Stats, english.xml, the two goals, lists, progression,
  CardDB and the three Lua tests). `stats_add` removed the 91 entries of the Starchild blocks from both copies (counts
  match per file: Passive −8, Projectile −7, Shout −17, Target −27, Teleportation −4, Zone −2, Status_BOOST −25,
  Status_DOWNED −1; selftest 1249 equal) and unset four dangling fields of the kept Awakening entries (`_Star_I`
  StatsFunctors, `ASPECT_AWAKENED_STAR` Boosts and Passives, `_III` Passives). Seven Starchild spell lists emptied and
  Stellar Anchor out of the level-1 progression (lsx + tbl); 55 family rows out of `ARCANA_CardFamilies` (edited, not
  regenerated: the generator would also add 5 variants elsewhere); CardDB's Starchild rows and their Lua test cases
  removed; 77 unused English strings deleted (3 still used elsewhere kept; other languages wait for ARC-0013).
  `ARCANA_Aspect_Star` left for §19. check_cards OK, check_osiris 40 goals 0 errors, validate 0 errors, sync_data.
  **The Owner compiles the Story** (the families goal changed); the Lua tests were not run here (no Lua on this machine).
- 2026-12-09 — The Story compiled with 0 errors after feature 0 (Owner, `[fechado] ARC-0025`).
- 2026-12-09 — **Stage 5, feature 1 applied** (*Sing a Hymn*). Backup `94_Safety_Backups/ARC-0025_2026-12-09_f1/`.
  `10_hymns.patch`: `Target_Arcana_Util_Gen_SingAHymn`, the three Hymn children, `STARCHILD_HYMN_STARS/_SUN/_MOON`,
  `STARCHILD_UNSUNG`, 11 English strings (texts B1–B6); goal `ARCANA_Starchild_Hymns` (Unsung on every long rest and
  on first learning the spell). Counts per file: Target +1, Shout +3, Status_BOOST +4 on both sides; selftest 1257
  equal; check_castable 4 OK; check_osiris 41 goals 0 errors; check_cards and validate OK; sync_data. P3 built as
  plan B (always a bonus action: same behaviour, since she can only sing while Unsung) — QA L1.2/L1.4 updated.
  **Tool fix (OR-61):** `stats_add.pl` put `using` siblings in reverse order and every new `.stats` object at the end
  of the file; now siblings keep the patch order and each new object goes next to its `.txt` neighbour. Feature 1 was
  removed and reapplied with the fixed tool; all 19 stats files now list their entries in the same order on both
  sides. **The Owner compiles the Story** (new goal).
- 2026-12-09 — The Story compiled with 0 errors after feature 1 (Owner, `[fechado] ARC-0025`).
- 2026-12-09 — **Stage 5, feature 2 applied** (*Dusk*). Backup `94_Safety_Backups/ARC-0025_2026-12-09_f2/`.
  `20_dusk.patch`: `Arcana_Passive_Dusk`, `STARCHILD_DUSK`, `STARCHILD_NIGHTFALL`, `STARCHILD_ANSWERED_DUSK_TECH`,
  `STARCHILD_ANSWERED_NIGHTFALL_TECH`, 6 English strings (texts C1–C3, C5); goal `ARCANA_Starchild_Dusk` (marks on
  downward crossings, step back, lift, Downed, the answer event; already reads Nightfall, Light in the Dark and Long
  Twilight / Blue Hour, so features 8, 13 and 16 need no goal change). The answer count moves to §19 (it needs the new
  Star tier rows). Counts: Passive +1, Status_BOOST +4 on both sides, same order; selftest 1262 equal; check_osiris
  42 goals 0 errors; check_cards and validate OK (4 old warnings: vanilla handles of other subclasses); sync_data.
  **The Owner compiles the Story** (new goal).
- 2026-12-09 — Story compiled by the Owner after feature 2: 0 errors.
- 2026-12-09 — **Stage 5, feature 3 applied** (*Comet*). Backup `94_Safety_Backups/ARC-0025_2026-12-09_f3/`.
  `30_comet.patch`: `Target_Arcana_Drawn_Gen_Comet`, the Projectile children Shooting Star / Sunspark / Crescent Dart
  (`using "Projectile_GuidingBolt"`, Hymn lock P2), `STARCHILD_COMET_SLOW`, `STARCHILD_AFTERGLOW`, 10 English strings
  (texts D1–D3); 20 variants from `gen_upcast_variants.pl` (`SPL_Starchild_Comet.yaml`: `game_ids`, `upcast_die: each`;
  `STA_Starchild_Afterglow.yaml` moved from `pending_build`). Damage is R3 (N×1d8, SC35), not the 1d6 the YAML had.
  **P5 → plan A**: `StarchildMarkedAllyNear()` added to `ArcanaHelpers.khn` (vanilla `HasAllyWithinRange` pattern); QA L1.16.
  **Tool fix:** `gen_upcast_variants.pl` appended every variant of every subclass to the end of its file and rewrote
  their field order on each run (OR-61). Now each variant goes right after its base, in level order, and a variant
  that says the same thing keeps its old text; tested on a copy of Data: a second run changes nothing, and removing the
  Comet variants and running again gives the same bytes. Still open, outside this ticket: the generator also wants
  `Shout_Arcana_Drawn_Passive_MirroredSelf_5`, `…MirroredSpell_5`, `…Reaction_WhichOne_4/5/6` (Veilwalker), which the
  game does not have; they were removed again after the run (stats and `ARCANA_CardFamilies`), so Veilwalker is unchanged.
  Counts: Spell_Target +1+5, Spell_Projectile +3+15, Status_BOOST +2 on both sides, same order; outside Comet the four
  Spell files are byte-identical to the backup; selftest 1288 equal; check_castable 4 OK; check_osiris 42 goals 0
  errors; check_cards and validate OK (4 old warnings); sync_data. `ARCANA_CardFamilies` gained 27 rows (Comet and its
  variants; the three Hymns, missing since feature 1 because the generator had not run). **The Owner compiles the Story**
  (a goal changed) and reloads stats (Khonsu changed).
- 2026-12-09 — Story compiled by the Owner after feature 3: 0 errors.
- 2026-12-09 — Owner decisions for feature 4 (new ids approved): the tide's chill is a hidden `OnAttacked` passive
  `Arcana_Passive_RisingTideChill` giving vanilla `RAY_OF_FROST`; Noonday Pour's fire is an inner explosion
  `Projectile_Arcana_Inner_Spell_Outpouring_Sunburn` (1.5 m); the Dawn tide uses `STARCHILD_TIDE_7`…`_12`; Afterglow is
  not consumed (Outpouring free while it lasts, text D3 changed); `STARCHILD_SPILL_TECH` keeps the target out of its spill.
- 2026-12-09 — **Stage 5, feature 4 applied** (*Outpouring*, rank I). Backup `94_Safety_Backups/ARC-0025_2026-12-09_f4/`.
  `40_outpouring.patch`: the container, Lodestar Balm / Noonday Pour / Rising Tide (Hymn lock, 10% cost unless Afterglow,
  11% lock, Dusk and Dawn answers, first-heal tech), the Sunburn explosion, the chill passive, `STARCHILD_TIDE_1`…`_12`,
  `STARCHILD_SPILL_TECH`, `STARCHILD_FIRST_HEAL_TECH`; 10 new English strings and Afterglow's text (version 2). 20 variants
  from `gen_upcast_variants.pl`, which now also scales a status number (`upcast_status: STARCHILD_TIDE`: `_1` -> `_N`,
  Dawn `_2` -> `_2N`). `check_castable.pl` now exempts the Inner origin (taxonomy v2). Counts: Spell_Target +4+20,
  Spell_Projectile +1, Passive +1, Status_BOOST +14 on both sides, same order; outside the new entries every file is
  byte-identical to the backup except Afterglow's text handle; selftest 1328 equal; check_castable 5 OK; check_osiris
  42 goals 0 errors; validate 0 errors, 6 warnings (the 4 old ones + the two vanilla "Slowed" texts of Comet's slow);
  `ARCANA_CardFamilies` +24 rows; sync_data. The Veilwalker extras were removed again after the run.
  **Open (gate opened mid-step, 2026-12-10):** `check_cards` flags the Sunburn: its `TargetConditions` needs
  `not HasPassive('ARCANA_IS_SPELL', context.Source)` so its damage detonates SIGIL. The patch file has it; the game
  copy gets it as a copy-paste block or under the next `[fechado]`. **The Owner compiles the Story** (a goal changed)
  and reloads stats.
- 2026-12-10 — Feature 4 fix under `[fechado]`: the Sunburn's `TargetConditions` now carries
  `not HasPassive('ARCANA_IS_SPELL', context.Source)` (both copies; backup `94_Safety_Backups/ARC-0025_2026-12-10_f4fix/`);
  check_cards OK; selftest equal; sync_data.
- 2026-12-10 — **Correction (Owner):** SIGIL is now SEED (ARC-0036), and other subclasses' spells must not burst it.
  The `check_cards` rule was stale (it asked every `_Arcana_` damage spell for `ARCANA_IS_SPELL`); it now asks only the
  VEILWALKER block, and warns when the mark sits outside it. The Sunburn's mark is undone in the patch file; the game copy
  goes back to `not Dead()` as a copy-paste block (gate open), or under the next `[fechado]`. The warning also lists four
  older spells with the mark, outside this ticket: Gale Deflection, Rend Throw landing, Emotional Overload, Dead Whispers.
- 2026-12-10 — Under `[fechado]`: the Sunburn's `TargetConditions` is back to `not Dead()` in both copies (backup
  `94_Safety_Backups/ARC-0025_2026-12-10_f4unmark/`); both files are byte-identical to the state before the mark;
  check_cards OK (4 warnings, outside this ticket); selftest equal; sync_data.
- 2026-12-10 — Story compiled by the Owner after feature 4: 0 errors.
- 2026-12-10 — Owner decisions for feature 5: the aura gives the allies their own status (new ids
  `STARCHILD_LANTERN_STARS_ALLY`, `_SUN_ALLY`, `_MOON_ALLY`); light radii 7.5 / 15 / 3 m (vanilla Light, Daylight, Faerie Fire).
- 2026-12-10 — **Stage 5, feature 5 applied** (*Lantern*). Backup `94_Safety_Backups/ARC-0025_2026-12-10_f5/`.
  `50_lantern.patch`: the container `Target_Arcana_Util_Gen_Lantern`, Wayfinder / Noonlight / Moonshadow (Shout, Hymn
  lock, `Requirements "!Combat"`, vanilla Light's presentation), `STARCHILD_LANTERN_STARS/SUN/MOON` (light, two skills
  +1, aura 6 m) and the three `_ALLY` statuses; 14 new English strings (the six status texts are drafts). New goal
  `ARCANA_Starchild_Lantern` (P8 plan A): off on her `EnteredCombat`, back on her `LeftCombat`, `Dying` drops it.
  Counts: Spell_Target +1, Spell_Shout +3, Status_BOOST +6 on both sides, same order; outside the new entries every file
  is byte-identical to the backup; selftest 1338 equal; check_castable 4 OK; check_cards OK; check_osiris 43 goals
  0 errors; validate 0 errors, 6 warnings (as before); sync_data. No upcast variants (a cantrip). **The Owner compiles
  the Story** (a new goal) and reloads stats.
- 2026-12-10 — Story compiled by the Owner after feature 5: 0 errors.
- 2026-12-10 — Owner decisions for feature 6: new ids `Target_Arcana_Inner_Spell_Hesperus_Hesperus` / `_LastRay` /
  `_Moonrise`, resource `ArcanaReactHesperus`, counter `STARCHILD_HESPERUS_SPENT`; 2 uses a fight, 1 a round; Moonrise =
  the base heal + a 1-turn tide (`STARCHILD_TIDE_N`); upcasting changes nothing (as Gale Deflection).
- 2026-12-10 — **Stage 5, feature 6 applied** (*Hesperus*). Backup `94_Safety_Backups/ARC-0025_2026-12-10_f6/`.
  `60_hesperus.patch`: the card and its three Shout children, the three heals, `STARCHILD_HESPERUS` and
  `STARCHILD_HESPERUS_SPENT`, the new `STARCHILD INTERRUPTS` block (before `VANILLA MODIFICATIONS`) with the three
  reactions; 13 new English strings (status, reactions and the card's ExtraDescription are drafts). `ArcanaReactHesperus`
  (`Turn`, hidden) in `ActionResourceDefinitions.lsx` + `.tbl`. 20 variants from `gen_upcast_variants.pl` (+20 rows in
  `ARCANA_CardFamilies`, +3 for Lantern's children, as Sing a Hymn's; the Veilwalker extras removed again). Counts:
  Spell_Target +9, Spell_Shout +18, Status_BOOST +2, Interrupt +4 on both sides, same order; outside the new entries
  every file is byte-identical to the backup; selftest 1371 equal; check_castable 7 OK; check_cards OK; check_osiris
  43 goals 0 errors; validate 0 errors, 6 warnings (as before); sync_data. **The Owner compiles the Story**
  (`ARCANA_CardFamilies` changed) and reloads stats.
- 2026-12-10 — Story compiled by the Owner after feature 6: 0 errors.
- 2026-12-10 — Owner decisions for feature 7: unmarked removes the vanilla Lesser Restoration list (the functors can't
  pick one condition); the marked list is 3.1 Solar Purge's without `SG_Polymorph`; Moondew is immune to the list the
  cast removed (new id `STARCHILD_MOONDEW_FULL`).
- 2026-12-10 — **Stage 5, feature 7 applied** (*Cleansing Rain*). Backup `94_Safety_Backups/ARC-0025_2026-12-10_f7/`.
  `70_cleansing_rain.patch` (written by `70_mk_rain.pl`): the container, Starwater / Sunshower / Moondew,
  `STARCHILD_MOONDEW` and `_FULL`; 11 new English strings (ExtraDescription and Moondew texts are drafts). 16 variants
  (`upcast_die each`; +16 rows in `ARCANA_CardFamilies`, nothing else changed there; the Veilwalker extras removed again).
  Counts: Spell_Target +20, Status_BOOST +2 on both sides, same order; outside the new entries every file is
  byte-identical to the backup; selftest 1393 equal; check_castable 4 OK; check_cards OK; check_osiris 43 goals
  0 errors; validate 0 errors, 6 warnings (as before); sync_data. **The Owner compiles the Story**
  (`ARCANA_CardFamilies` changed) and reloads stats.
- 2026-12-10 — Story compiled by the Owner after feature 7: 0 errors. Owner: features two at a time from now on.
- 2026-12-10 — **Stage 5, features 8 and 9 applied** (*Nightfall*, *Rekindle*). Backup
  `94_Safety_Backups/ARC-0025_2026-12-10_f8f9/`. `80_nightfall.patch`: `Arcana_Passive_Nightfall` (text C4; the name
  reuses the Nightfall status's string). `90_rekindle.patch`: the container and Nova / Phoenix Light / New Moon, a
  `Target` spell on a dead ally (vanilla `Target_RiseUndead_DeathShepherd`; plan B the 3.1 Teleportation form);
  8 new English strings. `gen_upcast_variants.pl` learned `upcast_resurrect` (the revive percentage per slot, capped);
  12 variants (+12 rows in `ARCANA_CardFamilies`, nothing else changed there; the Veilwalker extras removed again).
  Counts: Spell_Target +16, Passive +1 on both sides, same order; outside the new entries every file is
  byte-identical to the backup; variants checked (Nova_4 20%, PhoenixLight_5 5d4 + 20%, NewMoon_6 24% + TIDE_6);
  selftest 1410 equal; check_castable 4 OK; check_cards OK; check_osiris 43 goals 0 errors; validate 0 errors,
  6 warnings (as before); sync_data. **The Owner compiles the Story** (`ARCANA_CardFamilies` changed) and reloads stats.
- 2026-12-11 — Story compiled by the Owner after features 8–9: 0 errors.
- 2026-12-11 — Owner decisions for features 10–11: new ids `Arcana_Passive_HaloCorona`, `STARCHILD_GUIDING_LIGHT_POLARIS`
  / `_SUNDOG` / `_MOONPATH`, `Arcana_Passive_GuidingLight` / `_Polaris`, goal `ARCANA_Starchild_GuidingLight` (Sun Dog,
  P11 plan B); Corona burns all the Halo long, marked or not; the Guiding Light heal's modifier is checked in QA.
- 2026-12-11 — **Stage 5, features 10 and 11 applied** (*Halo*, *Guiding Light*). Backup
  `94_Safety_Backups/ARC-0025_2026-12-11_f10f11/`. `100_halo.patch`: the card and its three children,
  `STARCHILD_HALO` / `_STARSHIELD` / `_CORONA`, `Arcana_Passive_HaloCorona`. `110_guiding_light.patch`: the card and its
  three children, the four statuses and two heal passives. New goal `ARCANA_Starchild_GuidingLight` (Sun Dog's jump).
  23 new English strings (status texts are drafts). 28 variants (+28 rows in `ARCANA_CardFamilies`, nothing else changed
  there; the Veilwalker extras removed again). Counts: Spell_Target +36, Status_BOOST +7, Passive +3 on both sides, same
  order; outside the new entries every file is byte-identical to the backup; selftest 1456 equal; check_castable 8 OK;
  check_cards OK; check_osiris 44 goals 0 errors; validate 0 errors, 6 warnings (as before); sync_data. **The Owner
  compiles the Story** (new goal, `ARCANA_CardFamilies` changed) and reloads stats.
- 2026-12-11 — Owner decisions for features 12–13: new id `STARCHILD_TIDE_HARVEST` (Harvest Moon's 1d6 tide);
  Midsummer's d6 is everyone's base heal; Light in the Dark on the main heal of Outpouring, Hesperus, Cleansing Rain
  (Dusk ally) and Elpis' Jar, not on spills, tides or Phoenix Light; Elpis' Jar heals her but never answers her mark,
  and Cleansing Rain on herself never answers it.
- 2026-12-11 — **Stage 5, features 12 and 13 applied** (*Elpis' Jar*, *Light in the Dark*). Backup
  `94_Safety_Backups/ARC-0025_2026-12-11_f12f13/`. `120_elpis_jar.patch` and `130_light_in_the_dark.patch`, both written
  by `120_mk_elpis_litd.pl`: the card (Target container on herself, three Shout children), `STARCHILD_TIDE_HARVEST`,
  `Arcana_Passive_LightInTheDark`, and `@set` on the nine heals (the +mod branch; Cleansing Rain's answer `not Self()`).
  10 new English strings. 8 variants (+8 rows in `ARCANA_CardFamilies`, nothing else changed there; the Veilwalker
  extras removed again); the Outpouring and Cleansing Rain variants regenerated with the new functors. Counts:
  Spell_Target +3, Spell_Shout +9, Passive +1, Status_BOOST +1 on both sides, same order; outside the new entries only
  the nine heals and their variants differ from the backup; selftest 1470 equal; check_castable 4 OK; check_cards OK;
  check_osiris 44 goals 0 errors; validate 0 errors, 6 warnings (as before); sync_data. **The Owner compiles the Story**
  (`ARCANA_CardFamilies` changed) and reloads stats. The previous message did not say whether features 10–11 compiled.
- 2026-12-11 — Owner decisions for features 14–15: new ids `STARCHILD_UNDERTOW`, `STARCHILD_STILLNESS_FIXED`,
  `STARCHILD_STILLNESS_AURA_FIXED`, `STARCHILD_STILLNESS_AURA_WIDE`; Stillness restrains as the 3.1 Equinox (an enemy who
  walks out early also makes the save).
- 2026-12-11 — **Stage 5, features 14 and 15 applied** (*Tether*, *Stillness*). Backup
  `94_Safety_Backups/ARC-0025_2026-12-11_f14f15/`. `140_tether.patch`: the card and its three children (the pull in the
  Shelter's proven form), `STARCHILD_STARLINE`, `STARCHILD_UNDERTOW`. `150_stillness.patch`: the card and its three
  children (the Silence summon), `STARCHILD_STILLNESS` (+ `_FIXED`), `STARCHILD_STILLNESS_AURA` (+ `_FIXED`, `_WIDE`).
  19 new English strings (status texts are drafts). 12 variants (+12 rows in `ARCANA_CardFamilies`, nothing else changed
  there; the Veilwalker extras removed again). Counts: Spell_Target +20, Status_BOOST +7 on both sides, same order;
  outside the new entries every file is byte-identical to the backup; VerbalIntent `Utility` checked against the enums;
  selftest 1497 equal; check_castable 8 OK; check_cards OK; check_osiris 44 goals 0 errors; validate 0 errors,
  6 warnings (as before); sync_data. **The Owner compiles the Story** (`ARCANA_CardFamilies` changed) and reloads stats.
- 2026-12-11 — Owner decision for feature 17: the Flare's inner explosions approved (`Projectile_Arcana_Inner_Spell_FlareCore`
  and per-child explosions, with a generator change). As built only FlareCore was needed: Flame Strike's form (a Target
  spell on a point whose area rolls the save per creature) carries the dice in the children, so `upcast_die each`
  scales them and the generator is unchanged.
- 2026-12-11 — **Stage 5, features 16 and 17 applied** (*Long Twilight*, *Flare*). Backup
  `94_Safety_Backups/ARC-0025_2026-12-11_f16f17/`. `160_long_twilight.patch`: the card (Target on herself) and its three
  Shout children, `STARCHILD_LONG_TWILIGHT` (+ `_BLUE`); no goal change. `170_flare.patch`: the card and its three
  children (Flame Strike's form, the answer in both save branches), `Projectile_Arcana_Inner_Spell_FlareCore`.
  18 new English strings (status texts are drafts). 8 variants (+8 rows in `ARCANA_CardFamilies`, nothing else changed
  there; the Veilwalker extras removed again); Moonburn_6 checked (6d6, 6d4 + mod). Counts: Spell_Target +10,
  Spell_Shout +6, Spell_Projectile +1, Status_BOOST +2 on both sides, same order; outside the new entries every file is
  byte-identical to the backup; selftest 1516 equal; check_castable 9 OK; check_cards OK; check_osiris 44 goals
  0 errors; validate 0 errors, 6 warnings (as before); sync_data. Open: the 3 copies of Flare are a deck matter.
  **The Owner compiles the Story** (`ARCANA_CardFamilies` changed) and reloads stats.
- 2026-12-13 — Owner decisions for features 18–19: Dawnbringer as proposed (the 15 answering heals read Dusk as Nightfall
  while it lasts, counted 2; Daystar +N×1d4 on the Dawn; new ids `STARCHILD_DAWNBRINGER_DAYSTAR`, `_SUNRISE`); Sunrise:
  the Sun's spill heals +N×1d4 instead of reaching 6 m (D27 changed); feature 19 split: 19a (count, tiers, Undying
  Hope, The Great Star) with 18, 19b (Starfall, Eclipse) next.
- 2026-12-13 — **Stage 5, feature 18 applied** (*Dawnbringer*). Backup `94_Safety_Backups/ARC-0025_2026-12-13_f18/`.
  `180_dawnbringer.patch` (written by `180_mk_dawnbringer.pl` from the live entries): the card and its three Shout
  children, `STARCHILD_DAWNBRINGER` (+ `_DAYSTAR`, `_SUNRISE`), and the Dawn branch in the 15 answering heals (their
  variants regenerated; Noonday Pour_4 checked: Daystar and Sunrise 4d4). 11 new English strings. No variants (level 6);
  +4 rows in `ARCANA_CardFamilies`, nothing else changed there. Changed outside the new entries: only those 15 heals and
  their variants (and Solar Flare_6, which writes the inherited fire). Counts: Spell_Target +1, Spell_Shout +3,
  Status_BOOST +3 on both sides, same order; selftest 1523 equal; check_castable 4 OK; check_cards OK; check_osiris
  44 goals 0 errors; validate 0 errors, 6 warnings (as before); sync_data.
- 2026-12-13 — **Stage 5, feature 19a applied** (the Awakening's count, tiers and First Star). Backup
  `94_Safety_Backups/ARC-0025_2026-12-13_f19a/`. `ARCANA_Aspect_Common.txt`: STAR goals 3 / 5 / 8, shown as COUNT.
  `gen_awakening_progress.pl`: STAR in the Windborn model (its 3 Star tests updated, 47 pass). `190a_awakening.patch`
  (written by `190_mk_awakening.pl`): the Awakening and tier passives and the tier / progress statuses rewritten in
  place (same ids and handles), `FIRST_STAR`, `STARFALL`, `ECLIPSE`, `STARCHILD_UNDYING_HOPE` (+ `_DOWNED`),
  `STARCHILD_GREAT_STAR`, `Shout_Arcana_Created_Spell_Aspect_TheGreatStar`, `Target_Arcana_Inner_Spell_TheGreatStar_Answer`.
  Goals: `ARCANA_Aspect_Star.txt` rewritten (the old healing count, Moonlit / Sunlit and the old Undying Hope go),
  `ARCANA_Starchild_TheGreatStar.txt` new. +12 English strings (Undying Hope's and the star's status texts are drafts);
  +1 row in `ARCANA_CardFamilies`. Changed outside the new entries: only the 12 Star Awakening entries. Selftest 1531
  equal; check_castable 2 OK; check_cards OK; check_osiris 45 goals 0 errors; validate 0 errors, 6 warnings (as before);
  sync_data. Open: The Great Star's cost (built as an Action, SC44; the Owner confirms), P12, P13.
- 2026-12-13 — Found by `check_enums.pl`: `Projectile_Arcana_Inner_Spell_Outpouring_Sunburn` has `ExplodeRadius "1.5"`
  (feature 4) in an Integer field; vanilla never uses a decimal there, and the Toolkit drops every entry after a bad
  value (21 entries after it in `Projectile.stats`). Not changed yet: the radius is a design value (the Owner decides).
- 2026-12-13 — **Owner: Sunburn's radius 1.5 m -> 2 m** (`ExplodeRadius` is an Integer field). `195_sunburn_radius.patch`
  (one `@set`); backup `94_Safety_Backups/ARC-0025_2026-12-13_sunburn/`. check_enums: 4370 values, all valid; selftest
  1531 equal; validate 0 errors, 6 warnings; sync_data. YAML, SPEC and QA L1 say 2 m.
- 2026-12-13 — **The Toolkit would not open** (Owner: "Destination buffer too small to read line! Buffer size 4096,
  needed 5320", `ls::FileReader::ReadLine`). Cause: stats lines of 4096 characters or more. Feature 18's Dawn transform
  spelled the Cleansing Rain's "Dusk or Nightfall" as "(Dusk-only or Dawn)" 17-19 times per child (5321 / 6384 / 5842
  characters, 15 entries with the variants), and The Great Star's answer (19a) had an unmarked branch (5501).
  `196_line_length.patch` (by `196_mk_line_length.pl`): the same logic, shorter — (DUSK and not DB) or NIGHTFALL or
  (DUSK and DB) is DUSK or NIGHTFALL; the answer drops the unmarked branch (the goal only answers marked allies). Now
  2761 / 3824 / 2984 and 3604; the longest line in the mod is 3907 (`Target.stats`). `180_mk_dawnbringer.pl` and
  `190_mk_awakening.pl` write the short forms. Backup `94_Safety_Backups/ARC-0025_2026-12-13_linelen/`.
  `check_enums.pl` now also fails on a line of 4000 characters or more (.stats and .txt; it flags the 32 lines of the
  backup). Selftest 1531 equal; check_cards OK; check_enums OK; validate 0 errors, 6 warnings; sync_data.
- 2026-12-13 — **Stage 5, features 19b and 20 applied.** Owner: the four single-target cards carry Starfall / Eclipse;
  Eclipse joins the two missing shapes at the card's slot level; ids approved (Starfall passives and `_12` statuses,
  `Projectile_Arcana_Inner_Spell_EclipseSpill_1..6` instead of `STARCHILD_ECLIPSE_1..6`, `STARCHILD_RAIN_CLEANSE`).
  19b: `191b_starfall_eclipse.patch` (by `191_mk_starfall.pl`; backup `ARC-0025_2026-12-13_f19b`): the 12 heal children
  (48 entries with variants), +6 passives, +8 statuses, +6 projectiles, The Great Star's ExtraDescription, +13 strings.
  Found while building: the tier passives are also granted by level, so the riders read the tier status (`ASPECT_AWAKENED_STAR_II`
  / `_III`). `gen_upcast_variants.pl`: `upcast_status` takes several prefixes (Outpouring, Cleansing Rain, Rekindle YAMLs).
  20: `200_apply_lsx.pl` (backup `ARC-0025_2026-12-13_f20`): lists for 1, 2, 3, 5, 6, 7, 9, 10, 11 (three new), the empty
  Level 12 list deleted; Dusk at 1 (the CosmicOmen passives leave), Nightfall at 4, Light in the Dark at 8; matches DESIGN
  §9 (`dump_progression.pl`). No level map (19a). Checks: longest line under 3900, check_enums 4402 valid, selftest 1551,
  check_cards OK, check_osiris 45 goals 0 errors, validate 0 errors / 6 warnings, the four LSX / TBL parse; sync_data.
  Open: P14 (status cleanse on apply; spill target), the Great Star's cost (SC44), P12, P13; feature 21 (PC edition).
- 2026-12-13 — **Stage 5, feature 21 applied (last feature).** `CardDB.lua`: the 13 container cards (Unique: Cleansing
  Rain, Rekindle, Elpis' Jar, Dawnbringer), their 39 children, The Great Star (card + `ASPECT_AWAKENED_STAR` conjure);
  Sing a Hymn kept out of the combat lock (`D.skipPrefixes`, deviation noted in the SPEC); `CardDBTest.lua` +1 case.
  `ARCANA_CardFamilies` already complete (generated); `gen_upcast_variants.pl` dry run: no Starchild variant changes
  after feature 20. Backup `ARC-0025_2026-12-13_f21`. Checks: every CardDB id exists in the stats, check_cards OK,
  check_osiris 45 goals 0 errors, validate 0 errors / 6 warnings, sync_data. Not run here (no Lua on this machine):
  `!arcanatest` in game. Next: the Owner's playtest of QA_ARC-0025 (levels 1-12, both editions).
- 2026-12-13 — Lua 5.4.6 installed (winget `DEVCOM.Lua`, Owner's request): the deck suite passes offline on the synced
  copy (`53.03_Validators/run_tests.lua`: 139 passed, 0 failed); the Starchild case fails as it should when Rekindle
  loses Unique (mutation in the scratchpad). `!arcanatest` in game is no longer needed for feature 21.
- 2026-12-13 — **Playtest, first results** (test guides sync): L1.1–L1.5 pass; **L1.6 FAIL** (no Dusk on the ally).
  Owner: Sing a Hymn's cooldown taken off in the Toolkit only to switch Hymns while testing; to be restored when the
  tests end. Cause, from the Toolkit's osirislog (15:06): the goal ran; the ally went 100 → **50.0** exactly, and the
  goal reads 50 as "above half" (`_New >= _Dusk` lifts, `_New < _Dusk` marks), so no mark; the next hit took her to 0
  (Downed: no mark, by design), and the first fight's ally went 100 → 0 in one hit, then rose to 14 (no downward
  crossing: no mark, by design, DESIGN §4.1). Bug to fix (OR-11): a line counts as reached — exactly ½ is Dusk, exactly
  ¼ Nightfall (DESIGN's table "¼–½ Dusk"); small HP pools land on exact halves often. Fixed goal ready in
  `_wip/Starchild/arc0025/ARCANA_Starchild_Dusk.txt` (6 comparisons; Long Twilight's ⅔ / ⅓ follow the same rule);
  waits for `[fechado] ARC-0025` and a Story compile.
- 2026-12-13 — **Dusk fixed and extended (Owner, `[fechado] ARC-0025`)**: (1) the L1.6 fix — a line counts as reached;
  (2) Owner's request: the marks work out of combat too. Decisions (Owner, asked): a mark outlives the fight (ends by
  rising, Downed or her heal); the whole party is marked, wherever they are. Built: goal `ARCANA_Starchild_Dusk`
  (Starchild = `DB_Players` with the passive; readings kept, seeded on EnteredCombat / CharacterJoinedParty /
  SavegameLoaded; no reset), `STARCHILD_DUSK` / `_NIGHTFALL` without `RemoveEvents "OnCombatEnded"` (`.txt` + `.stats`).
  Backup `ARC-0025_2026-12-13_dusk_fix`. check_osiris 45 goals 0 errors; validate 0 errors / 6 warnings; check_enums
  OK; check_cards OK; sync_data run. New test QA L1.22; L1.6 to replay. DESIGN §4.1, SPEC §2 updated. Story compile:
  Owner (OR-15).
- 2026-12-13 — **Dusk second pass (Owner retest: no mark in or out of combat)**. Cause from the osirislog (15:42, the
  Toolkit test level): `DB_Players` held only Karlach, never the created characters, so the reworked goal found no
  Starchild. Fix: the goal keeps its own `DB_ARCANA_Starchild_Known` (seen with `Arcana_Passive_Dusk` on joining the
  party, gaining control, levelling, entering a fight, loading, or any HP change); `ARCANA_Starchild_Hymns` (Unsung
  after a long rest) had the same gap and reads it too. Review of the subclass: the 6 goals read, every STARCHILD_ /
  Arcana spell / passive / loca reference resolves (scripted cross-check, 0 missing), check_castable fails only the old
  PROBE spells (no longer in the game), validate's 2 Starchild warnings are STARCHILD_COMET_SLOW's vanilla texts (by
  design). Backup `ARC-0025_2026-12-13_dusk_fix2`; check_osiris 45 goals 0 errors / 0 warnings; validate 0 errors.
  Outside ARC-0025, left for its own ticket: `ARCANA_Heartsong_Overload` reads `DB_Players` the same way. Story
  compile: Owner (OR-15); L1.6 and L1.22 to replay.
- 2026-12-13 — **QA notes fixed (Owner, `[fechado] ARC-0025`; "Mover para o Story", "Tirar o nome")**. Bugs (OR-11)
  from the Owner's QA notes and results: (1) Lodestar Balm, Rising Tide and Noonday Pour healed two allies and took
  10% twice; (2) Noonday Pour burned an enemy twice; (3) Comet Sunspark hit 3 times (target twice, allies too);
  (4) L1.13: below 10 maximum HP the cost was 0 and 1 HP did not lock the spell; (5) L1.16: Afterglow's extra turn near
  a marked ally never fired, so the Owner cut it; (6) the Toolkit warned about Gale Deflection's handle. Causes
  (osirislog 16:19): an `AreaRadius` / `ExplodeRadius` on a spell runs its whole property list on every creature in
  the area (Noonday Pour, Sunspark); Lodestar Balm / Rising Tide reached a second ally in 12 of 21 casts, the Eclipse
  `CreateExplosion` in their list the suspect; (6) four hidden statuses of other subclasses (`WANDERLUST_HIT_TECH`,
  `PALERIDER_DREAD_AURA`, `HARVEST_SPENT`, `FINAL_TOLL_TECH`) carried Gale Deflection's name at version 1 (found under
  ARC-0025; their DisplayName removed, Public + Editor). Built: new goal `ARCANA_Starchild_Outpouring` (the answer, the
  Tier II / III riders, Noonday Pour's spill and Sunburn, the Eclipse spill, the first-heal gate, Sunspark's splash);
  the 18 Outpouring children keep only cost, heal and the spill status (one target, no `AreaRadius`); Sunspark single
  target + `STARCHILD_SUNSPARK_TECH`; 18 new projectiles (`…_Outpouring_Spill_N`, `_SpillDouble_N`,
  `…_Comet_SunsparkSplash_N`); `ArcanaMaxHPLessThan` replaces `StarchildMarkedAllyNear` in `ArcanaHelpers.khn`;
  Afterglow 2 turns on all 18 Comets. `_wip/Starchild/arc0025/202_mk_outpouring_story.pl` →
  `202_outpouring_story.patch` (stats_add, `.txt` + `.stats`). Backup `ARC-0025_2026-12-13_outpouring_story`.
  check_osiris 46 goals 0 errors / 0 warnings; validate 0 errors (the 6 old warnings); check_enums, check_cards,
  check_castable (18) OK; no line over 4096; the XML parses; sync_data run. QA: L1.13 and L1.16 rewritten (to replay),
  new L1.23–L1.25; L1.17 expected updated. DESIGN, SPEC §3 / §4 / goals, SPL_Comet / SPL_Outpouring and the master data
  updated. Story compile and Toolkit reload: Owner (OR-15). Left as is: Hesperus, Cleansing Rain and Rekindle still
  carry their Eclipse `CreateExplosion` in Stats (same suspect, Tier III only, not reported yet); the Owner's test-only
  edit of Sing a Hymn's cooldown is untouched.
- 2026-12-13 — **Eclipse spill of Hesperus, Cleansing Rain and Rekindle to the Story (Owner: "Sim, mover já")** —
  prepared, waiting for `[fechado] ARC-0025`. The 20 children (Cleansing Rain Starwater / Moondew, Rekindle Nova /
  New Moon, Hesperus / Moonrise) swap their `CreateExplosion(EclipseSpill_N)` between SPILL_TECH on/off for
  `STARCHILD_SPILL_TECH` + `STARCHILD_ECLIPSE_SPILL_TECH_N` (new, hidden, N 2–6) on the ally under the same Tier III /
  first-heal gate; `ARCANA_Starchild_Outpouring` answers the second on `StatusApplied` with the explosion and clears
  both (Hesperus is cast by `UseSpell` from its interrupt, so the goal does not rely on the cast events).
  `_wip/Starchild/arc0025/203_mk_eclipse_story.pl` → `203_eclipse_story.patch`; goal edit `204_goal_eclipse.pl` (the
  `_wip` copy is updated; check_osiris 46 goals 0 errors on the 51 copy). Found while preparing it, not yet fixed: the
  Sun children of the same cards (Hesperus Last Ray, Cleansing Rain Sunshower, Rekindle Phoenix Light) carry
  `AreaRadius 3`, the cause of Noonday Pour's doubled cost / heal / answer — same bug class, to confirm with the Owner.
- 2026-12-13 — **Sun children to one target (Owner: "Sim, incluir")** — prepared with the Eclipse move, waiting for
  `[fechado] ARC-0025`. Last Ray, Sunshower (+_3–_6) and Phoenix Light (+_4–_6) lose `AreaRadius 3` and `TARGET:`; each
  AOE spill becomes its own projectile `Projectile_Arcana_Inner_Spell_<Hesperus|CleansingRain|Rekindle>_Spill[_k]`
  (copy of the Outpouring spill: ExplodeRadius 3, same functors as before), and the spell puts `STARCHILD_SPILL_TECH` +
  `STARCHILD_<HESPERUS|RAIN|REKINDLE>_SPILL_TECH[_k]` (new, hidden) on the ally. The goal table becomes
  `DB_ARCANA_Starchild_Burst(Status, Spill, N)` for both the Eclipse and these spills.
  `205_mk_sun_children.pl` → `205_sun_children.patch` + `205_goal_rows.txt`; goal edit `206_goal_burst.pl`.
  check_castable 10 OK; check_osiris 46 goals 0 errors (51 copy). Apply order: 203 patch, 205 patch, goal copy, then
  docs (DESIGN, SPEC §3/§4, SPL files) and QA_ARC-0025 replays.
- 2026-12-13 — **Applied (`[fechado] ARC-0025`)**: `203_eclipse_story.patch` (20 children, 5 statuses) and
  `205_sun_children.patch` (10 children, 10 projectiles, 10 statuses) with stats_add `--apply`; goal
  `ARCANA_Starchild_Outpouring.txt` copied from `_wip`. Backup `90_ARCHIVE/94_Safety_Backups/ARC-0025_2026-12-13_eclipse_sun_story/`.
  Checks: check_enums OK (4473), check_cards OK, check_castable 10 OK, check_osiris 46 goals 0 errors, validate 0 errors
  (6 old warnings), no line over 4095, XML parses, selftest 1596 equal (+25). Docs: SPEC goals row, §4 note, §6/§7/§9/§19
  paragraphs; DESIGN goal entry. QA_ARC-0025: L2.8, L3.11, L5.5, L12.4 added. Not verified in game: the Osiris burst
  (StatusApplied → CreateExplosion) and that the spill skips the chosen ally.
- 2026-12-13 — **QA notes, second round** (Owner, pasted list) — prepared, waiting for `[fechado] ARC-0025`
  (`_wip/Starchild/arc0025/207_mk_qa_notes2.pl` → `207_qa_notes2.patch`):
  - Lantern, Wayfinder, Noonlight, Moonshadow: LSTags on Long Rest and the six skills (tooltip ids checked in the game's
    english.loca: `LongRest`, `Perception`, `Investigation`, `Insight`, `Persuasion`, `Deception`, `SleightOfHand`).
  - Hesperus: the Stars child is **Evening Star** (Owner; one loca string shared by the card child, its interrupt and its
    heal; ids stay — Owner: "Only the shown name").
  - **Bug — Hesperus interrupt never fired.** osirislog 18:00–18:53: `STARCHILD_HESPERUS` up (Sun, then Moon), Dusk
    landed on the ally three times (two in combat), no reaction; the only heals were Outpourings. Cause (likely, not
    proven): the condition read `StatusId('STARCHILD_DUSK')`; the three vanilla `OnStatusApplied` interrupts all read
    `HasStatus(…, context.Target)`. Fix: the same, Owner chose it; if it still fails, SPEC P9 plan B (the goal casts it).
  - Last Ray, Sunshower, Phoenix Light: the Noonday Pour preview (AreaRadius 3 + `AoEConditions "HasStatus('NO_ONE');"`).
  - Owner's own Toolkit changes recorded in SPEC §4 (Noonday Pour and Sunspark previews).
  - Seen in passing, not ARC-0025: three `LStag` typos in english.xml (h73964a1a…, h7c05d104…, h91f6d816…) fail to parse
    in game (Toolkit log: "Parsing for tag LSTag has failed").
- 2026-12-13 — **Applied (`[fechado] ARC-0025`)**: `207_qa_notes2.patch` (5 loca strings to `;2`, the Hesperus interrupt
  condition, 3 previews). Backup `90_ARCHIVE/94_Safety_Backups/ARC-0025_2026-12-13_qa_notes2/`. Checks: check_enums OK
  (4482), check_cards OK, check_osiris 46 goals 0 errors, validate 0 errors (6 old warnings), selftest 1597 equal, XML
  parses, no line over 4095, no `;1` reference left. Docs: Evening Star in DESIGN, SPL_Hesperus (+ index, yaml), the
  descriptions table, the glossary, SPEC §6 (paragraph + table); QA L2.5 and L2.7. Other languages still say Hesperus
  for the Stars child (the loca pass comes with ARC-0006). Not verified in game: the interrupt now firing.
- 2026-12-13 — **`LStag` typos fixed (`[fechado] ARC-0025`; Owner: "corrija os LStag dos outros textos")** — not Starchild
  text, fixed under this ticket at the Owner's word. Four English strings opened with `<LStag`, which the game fails to
  parse: h73964a1a… (Woven slot regain, `;11`), h518e5fd0… (Thread + Woven slot, `;3`), h7c05d104… (no Threads nor Woven
  slots, `;6`), h91f6d816… (reflection without a spell slot, `;2`). Only the tag changed
  (`_wip/Starchild/arc0025/210_lstag_typos.patch`); the other 14 languages had none. Backup
  `90_ARCHIVE/94_Safety_Backups/ARC-0025_2026-12-13_lstag/`. Checks: check_enums, check_cards, validate 0 errors,
  selftest 1597 equal, XML parses; every `<LSTag` is closed except one self-closing image tag (by design).
- 2026-12-13 — **QA third round, prepared (gate closed)**: `_wip/Starchild/arc0025/211_qa_notes3.patch`. Hesperus now
  fires but offered all three reactions under the Stars Hymn: osirislog 19:13 shows three `ReactionInterruptAdded` when
  `STARCHILD_HESPERUS` landed, so the `IF(HasStatus(hymn))` before each `UnlockInterrupt` is not honoured. Fix: the Hymn
  check goes into each interrupt's `Conditions` and `EnableCondition`; the status unlocks the three plainly. LSTags on
  Sing a Hymn, Outpouring, Hesperus, Cleansing Rain; the Star Awakening passive rewritten to the other subclasses'
  mould (3 / 5 / 8 answers). Docs (SPEC §6 and §19, QA L2.5/L2.7) follow at apply.
- 2026-12-13 — **Applied (`[fechado] ARC-0025`)**: `211_qa_notes3.patch` (Hesperus Hymn gate in the 3 interrupts, the
  status unlocks plainly; 7 loca strings). Backup `90_ARCHIVE/94_Safety_Backups/ARC-0025_2026-12-13_qa_notes3/`.
  Checks: check_enums OK, check_cards OK, check_osiris 0 errors, validate 0 errors, selftest 1597 equal, XML parses, no
  old loca version left. Docs: SPEC §6 note; QA L2.7, L3.1. Not verified in game: one reaction per Hymn, the greyed-out
  panel, the `DISEASED` tooltip.
- 2026-12-13 — **Awakening count missed Outpouring answers, prepared (gate closed)**. Owner: at level 3, two heals on
  an ally in Dusk gave no Awakening progress. osirislog 19:55: the two Rising Tide (`_2`) casts healed the ally from
  11% to 100%; `HitpointsChanged` ran before `CastSpell`, the Dusk goal's rising rule lifted the mark, and
  `PROC_ARCANA_Starchild_PourRead` (called on `CastSpell`) found no mark, so no answer and no count. The level 2 Lodestar
  Balm cast shows the same. (The five Hesperus answers earlier in the log were at level 2, before the Awakening passive.)
  Fix in `_wip/Starchild/arc0025/ARCANA_Starchild_Outpouring.txt`: the mark is read on `UsingSpellOnTarget`, before the
  heal lands; a new target clears the previous unfinished cast's read. check_osiris on the 51 goals + this copy: 0
  errors. Apply with `[fechado] ARC-0025` (copy the goal, then the Owner recompiles the Story).
- 2026-12-13 — **Applied (`[fechado] ARC-0025`)**: `ARCANA_Starchild_Outpouring.txt` copied from `_wip` (the mark is
  read on `UsingSpellOnTarget`). Backup `90_ARCHIVE/94_Safety_Backups/ARC-0025_2026-12-13_pour_read/`. check_osiris 46
  goals 0 errors, validate 0 errors. SPEC §4 note, QA L3.2. Needs the Owner's Story recompile; not verified in game.
- 2026-12-13 — **QA round 4, prepared (gate closed)**. Owner answers: marks persist ("Toda cura responde"); Sunshower
  neighbours lose what the target lost ("Igual ao alvo"). `_wip/Starchild/arc0025/213_marks_stay.patch` (written by
  `213_mk_marks_stay.pl` from the 51 copy): the 56 `IF(...):RemoveStatus(STARCHILD_DUSK|NIGHTFALL)` functors of 28 heal
  entries go (Cleansing Rain, Elpis' Jar, Flare, the Hesperus heals, The Great Star, with upcasts); Sunshower puts the
  hidden `STARCHILD_RAIN_FULL_TECH` on her when the target is marked and the rain spill then applies
  `STARCHILD_RAIN_CLEANSE` (new status). Goal copy `_wip/.../ARCANA_Starchild_Dusk.txt`: the Answered -> Lift rule goes.
  check_osiris on the 51 goals + this copy: 0 errors; longest patch line 3511.
  Toolkit freeze (Owner: "nada na tela"): no Osiris loop and no mod error at combat start (osirislog 20:14, log 20:12).
  At the moment the Owner quit, a reaction popup (`ReactionsPopup`, Portent icon `Interrupt_Portent_14`) had been open
  10 s; every other popup closed within 1 s. Lead, not proven: an invisible reaction prompt holding the input. Portent
  comes from the Arcana base class at level 2 (by design). Other findings (not ARC-0025): `COMPREHEND_MISTERY` boosts
  `MinimumRollResult(SkillCheck,20,X)` fail to parse (expects 2 parameters); the `ArcanaReactHesperus` action resource
  icon is missing (`Assets/Shared/Resources/ArcanaReactHesperus.png`); stale loca versions in Veilwalker and Kingmaker
  descriptions (the game falls back).
- 2026-12-13 — **QA round 4 applied** (`[fechado] ARC-0025`; backup `90_ARCHIVE/94_Safety_Backups/ARC-0025_2026-12-13_marks_stay`).
  The first dry run left 18 removals in Flare's `SpellSuccess`/`SpellFail`; the generator now reads those fields too:
  74 mark functors removed in all (0 left), Sunshower ×5 + spill ×5, `STARCHILD_RAIN_FULL_TECH`; goal `ARCANA_Starchild_Dusk`
  without the Answered -> Lift rule. Checks: check_enums OK (4484), check_cards OK, check_osiris 46 goals 0 errors,
  validate 0 errors (6 old warnings), selftest 1600/1 (the known label), no line over 4095, the 4 .stats parse.
  The Owner's Toolkit edits (debug spells Target_DEBUG_Poison/Petrify, Last Ray preview) kept. Story recompile needed.
  DESIGN §4.1/§6, FEAT/STA Dusk and Nightfall, SPL_CleansingRain, SPEC §2/§7, QA L1.11 (reset), L3.5, L3.11 (rewritten), B1.
- 2026-12-13 — **Card rules to the Story, prepared (gate closed)**. Owner: crowded `SpellProperties` should move to
  goals per mechanic; heals stay in the spells; the spell keeps reading the mark. Design `_wip/.../214_story_rules_design.md`,
  plan `214_story_rules_plan.md`. Prepared: `215_story_rules.patch` (by `215_mk_story_rules.pl`, 51 copy) — 30 first-heal
  entries (Hesperus 3, Cleansing Rain 15, Rekindle 12) lose their riders and gate and apply `STARCHILD_HEAL_TECH_<N>`
  (the generator asserts every old rider set equals the Outpouring rule for its Hymn and N); Cleansing Rain's short
  list → `STARCHILD_RAIN_PURGE` (15 children, 5 spills); The Great Star's answer split into `_Answer`, `_5`, `_7`, `_9`,
  `_11`; `STARCHILD_ECLIPSE_SPILL_TECH_2..6` removed. Goal copies: `ARCANA_Starchild_Outpouring.txt` (shared
  `PROC_ARCANA_Starchild_FirstHeal`, `StatusApplied` trigger on the heal tech, Eclipse rule puts `STARCHILD_SPILL_TECH`)
  and `ARCANA_Starchild_TheGreatStar.txt` (answer by `GetLevel` band). check_osiris 46 goals 0 errors; longest line 1793.
  Note: `GetLevel` is the character level (equal to Arcana unless multiclassed).
- 2026-12-13 — **Card rules to the Story applied** (`[fechado] ARC-0025`; backup `ARC-0025_2026-12-13_story_rules`). The
  game's Spell_Target had the Owner's lower Cleansing Rain heals (Starwater 1d6…5d6, Sunshower/Moondew 1d4…5d4, from the
  Toolkit); the generator now takes `ARC_PUB` and read the game copy, so they stay (the patch differs only there). In
  the commit those 15 lines keep the old dice, so the Owner's edit stays unstaged. Checks: check_enums OK (4487),
  check_cards OK, check_osiris 46 goals 0 errors, validate 0 errors (6 old warnings), selftest 1605/1 (the known
  label), no line over 4095, the 3 .stats parse; 0 gated riders and 0 `ECLIPSE_SPILL_TECH` left. SPEC §19, QA L3.5,
  L12.4, new L7.7. Story recompile needed.
- 2026-12-13 — Owner: Story compiled with the story-rules refactor, 0 errors. **QA notes round 5 prepared** (gate
  closed): Nightfall passive LSTags on "hit points" and "Dawn"; Rekindle LSTag on "Nightfall"; the three children say
  the revive percentage ([1] from each variant's own `Resurrect`, 10–24%) with "hit points" tagged. Bug "no way to see
  the Dawn" → Owner: "Status Dawn no aliado": new visible `STARCHILD_DAWN` (also the "Dawn" tooltip), put on and taken
  off by `ARCANA_Starchild_Dusk` (region Dawn) on Nightfall, and on Dusk while a Starchild who marks them has
  Dawnbringer; the heals still read the marks. `_wip/.../216_mk_dawn_texts.pl` → `216_dawn_texts.patch`, goal copy
  `ARCANA_Starchild_Dusk.txt` (check_osiris 46 goals 0 errors). Apply on `[fechado] ARC-0025`.
- 2026-12-13 — **QA notes round 5 applied** (`[fechado] ARC-0025`; backup `ARC-0025_2026-12-13_dawn`). The Owner had
  edited the game since the sync (Cleansing Rain TooltipDamageList, Noonday Pour text + DescriptionParams, Rekindle and
  Nova `Cooldown` removed, `STARCHILD_GREAT_STAR` TickType StartTurn, a Passive text); none overlaps the patch, all
  kept and left unstaged. Applied `216_dawn_texts.patch` and the Dusk goal copy. Checks: check_enums OK (4487),
  check_cards OK, check_osiris 46 goals 0 errors, validate 0 errors (6 old warnings), selftest 1606/1 (the known
  label), no line over 4095, Target/Status_BOOST/english.xml parse; text versions bumped in both stats copies. SPEC
  §8/§9, QA new L4.6, L5.6, L11.5. Story recompile needed.
- 2026-12-13 — **Goals split by feature (OR-16) prepared** (Owner: "Sim, separar tudo"; gate closed). Outpouring kept
  only Outpouring; new `ARCANA_Starchild_Comet` (Sunspark splash), `_Hesperus`, `_CleansingRain`, `_Rekindle` (each its
  Sun child's spill, own table and timer); Starfall/Eclipse riders, the first-heal gate and the HEAL_TECH answer moved
  to `ARCANA_Aspect_Star` (defines `PROC_ARCANA_Starchild_FirstHeal` / `_HealSpent`; Outpouring still reads the gate
  before its heal and calls them). Dusk kept Dusk + Nightfall (+ Dawn); new `ARCANA_Starchild_LightInTheDark` (answers
  `QRY_ARCANA_Starchild_Marks`), `_LongTwilight` (hook `PROC_ARCANA_Starchild_LinesMove`), `_Dawnbringer` (its triggers
  + hook `PROC_ARCANA_Starchild_DawnWhy`); Dusk pins the shared DBs. Rule-by-rule diff against the live goals: every
  rule kept or moved, the only changes are the hooks, renamed tables (PourSpill, EclipseShape, *Burst) and own spill
  timers. check_osiris on all 53 goals: 0 errors, 0 warnings. Copies in `_wip/Starchild/arc0025`. Apply on
  `[fechado] ARC-0025` (copy 10 goals, Story recompile, replay the card/tier QA cases).
- 2026-12-13 — **Goals split applied** (`[fechado] ARC-0025`): the 10 goals copied into the game (53 goals, check_osiris
  0 errors / 0 warnings), synced to 51, SPEC goal table rewritten. Owner: recompile the Story and replay Outpouring,
  Sunspark, the Hesperus / Cleansing Rain / Rekindle spills, Starfall / Eclipse (Tiers II–III), Long Twilight, Light in
  the Dark and Dawn (L4.6, L11.5).
- 2026-12-14 — **QA round 6 prepared** (Owner's notes after the goals split; gate closed). Owner's calls: Guiding Light
  heals any ally who hits the star, 2 (Polaris 4); Halo always on, +2 AC (Starshield +3). `218_mk_round6.pl` →
  `218_round6.patch`: LSTags (Guiding Light, Halo, Elpis' Jar), Starfall's Moon condition named *Undertow*
  (`STARCHILD_UNDERTOW`, not vanilla Hamstrung), Halo AC and texts, Corona burns an enemy that ends its turn within 3 m
  (aura → hidden `STARCHILD_CORONA_HEAT`, `TickType EndTurn`, DARKNESS_RISE's form; `Arcana_Passive_HaloCorona`
  removed; tooltip Burning 2 turns), Guiding Light passives (`Enemy()`, 2 / 4), Rekindle children keep only the
  revive. Bugs (osirislog 2026-12-14 14:30): **first Dusk** — the ally joined before the Starchild was known, so the
  first blow only recorded 33% → the first reading now counts as a fall from 100% (`PROC_ARCANA_Starchild_FirstReading`);
  **Rekindle** — Nightfall, spill, tide and tech were tried on the ally still dead (StatusAttempt before Resurrected)
  → `ARCANA_Starchild_Rekindle` applies them on RESURRECTING (Tier III heal = `STARCHILD_REKINDLE_FOCUS_<N>`);
  **Sun Dog** — at Dying `HasActiveStatus` already reads 0 → check dropped, turns left or 2 turns. Checked on a scratch
  copy: check_osiris 53 goals 0 errors, check_enums OK (4506). Apply on `[fechado] ARC-0025`.
- 2026-12-14 — **QA round 6 applied** (`[fechado] ARC-0025`; backup `ARC-0025_2026-12-14_round6`): patch regenerated
  from the game (same as the prepared one) and applied, 3 goals copied. Checks: check_osiris 53 goals 0 errors,
  check_enums OK (4506), check_cards OK, validate 0 errors (6 old warnings), selftest 1610 equal / 1 different (the
  known label), english.xml parses, no line over 4095. Only this round's lines staged; the Owner's Toolkit edits stay
  unstaged. SPEC notes in §2, §9, §10, §11, §12, §19. Owner: recompile the Story and retest Halo / Corona, Guiding
  Light (any ally, Sun Dog), Rekindle's three children, the first Dusk at level 1, the texts.
- 2026-12-15 — **QA round 7 prepared** (Owner's notes; gate closed). `219_mk_round7.pl` → `219_round7.patch`: LSTags on
  Light in the Dark, Tether (Opportunity Attacks, Dusk, Nightfall, Stunned, Restrained, Paralysed), Stillness
  (Silenced, Restrained, Disadvantage, Dusk, Nightfall), Flare (Burning, Dusk, Nightfall), Long Twilight (Dusk, hit
  points; statuses too), Dawnbringer (Dawn, Dusk, Nightfall) and Daystar (Dawn); Moonburn "slowed" → *Undertow*;
  Supernova says the centre's extra damage (`DescriptionParams DealDamage(3d6,Fire)`, the FlareCore explosion: enemies
  within 1 m, Dexterity save halves). **High Noon** (Owner: "Todos no fim: Burning"): normal 6 m zone and summon
  (`edca6656…`, the larger one did not match its visual), new `STARCHILD_STILLNESS_AURA_NOON` / `STARCHILD_STILLNESS_NOON`
  (every enemy still inside at the end Burning 2 turns, then the Strength save or Restrained);
  `STARCHILD_STILLNESS_AURA_WIDE` removed. **Tether:** the Owner fixed its stats in the Toolkit and it works (kept as
  is, only its text here). Checked on a scratch copy: check_enums OK (4517), check_cards OK. Apply on `[fechado] ARC-0025`.
- 2026-12-15 — **QA round 7 applied** (`[fechado] ARC-0025`; backup `ARC-0025_2026-12-15_round7`): patch regenerated
  from the game (unchanged) and applied. Checks: check_enums OK (4517), check_cards OK, check_osiris 53 goals 0 errors,
  validate 0 errors (6 old warnings), selftest 1613 equal / 1 different (the known label), english.xml parses, no line
  over 4095. Only this round's lines staged (2 rejected hunks next to the Owner's edits fixed by hand); the Owner's
  Toolkit edits (Tether among them) stay unstaged. SPEC notes in §13–§18. Owner: retest the texts and High Noon.
- 2026-12-15 — **The Owner: "testado e funcionando corretamente. A subclasse Starchild está DoD."** Results synced
  (`playtests.pl sync`): `QA_ARC-0025` 89 of 89 done, 87 pass, 2 skipped (L7.4, L9.6), 0 failed; notes on L6.1–L6.4 and
  L9.4 were the Owner's own Toolkit tuning. `QA_ARC-0025` `done`; the Starchild leaves Arcana Test Guides (commit
  `d6d7215`). The Owner's Toolkit edits through the playtests committed as the tested state (`1c6a452`).
- 2026-12-15 — The Owner took the cooldown off Sing a Hymn for the tests: `_wip/Starchild/arc0025/220_hymn_cooldown.patch`
  puts `OncePerRest` back on the container and on Stars (the child Sun and Moon use), on Rekindle Nova (Owner: "Sim,
  voltar na Nova") and `OncePerShortRest` on Cleansing Rain Starwater (the same case, added by analogy). Checked on a
  scratch copy: 4 fields set, check_enums OK (4521), check_cards OK. Apply on `[fechado] ARC-0025`.
- 2026-12-15 — DoD propagation (00.08): DECISIONS SC48–SC53; DESIGN (built and done); `25` sizes of the playtests
  (Halo, Guiding Light, Cleansing Rain, Tether, Stillness High Noon, Flare, Rekindle, The Great Star, marks, features);
  23.02 sheets (In game: built and played); 22.05 current verdict and the playtest changes; 26.01 (the built game);
  32.01 regenerated from the game texts; 33.03 terms; 21.03, 21.08, 31.02, 42.04 reviewed; 05.02 rewritten for the built
  rework, 05.00 and README: Implemented — done. check_propagation OK, verify_context 0 misses, validate 0 errors.
- 2026-12-15 — **Cooldowns applied** (`[fechado] ARC-0025`; backup `94_Safety_Backups/ARC-0025_2026-12-15_cooldowns/`):
  `220_hymn_cooldown.patch` set 4 fields on both sides (Sing a Hymn and Stars, Rekindle Nova `OncePerRest`; Cleansing
  Rain Starwater `OncePerShortRest`); nothing else changed in the four files. check_enums OK (4521), check_cards OK,
  selftest 1613 equal / 1 different (the known label), validate 0 errors (6 old warnings); sync_data. **ARC-0025 done.**
