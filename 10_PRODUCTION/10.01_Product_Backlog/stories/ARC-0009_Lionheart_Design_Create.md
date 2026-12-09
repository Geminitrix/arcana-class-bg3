---
id: ARC-0009
title: Create the Lionheart (was the Titan) to the subclass standard (design)
type: design
epic: EPIC_Rework_Subclasses
subclass: lionheart
status: done
owner: Lead Class Designer
implementation: claude
priority: must
value: 5
effort: 4
inputs: [21.04/_SUBCLASS_STANDARD.md, 05.02/Lionheart.md, 21.08_Subclass_Matrix.md, 10.06_Impediments/Open_Questions.md]
outputs: [21.04/Lionheart/DECISIONS.md, 21.04/Lionheart/DESIGN.md, 32.01/Lionheart.md, 21.03/Lionheart.md, 23.02/Lionheart/, 22.05/Lionheart.md, 26.01/Lionheart.md, 31.02/Lionheart.md, 42.04/Lionheart.md, 61.02/Lionheart/QA_ARC-0009.md, 05.02/Lionheart.md, 25.01/SPL_Lionheart_* (7), 25.02/FEAT_Lionheart_* (3), 22.05/2026-12-07_ARC-0009_Lionheart_Balance.md; pending: 55/SPEC_ARC-0009.md, TOOLKIT_ARC-0009.md, QA_ARC-0009.md completed]
blocked_by: []
sprint: S01
created: 2026-10-14
---

# ARC-0009 · Create the Lionheart (was the Titan) to the subclass standard (design)

**Goal:** design the Lionheart — tarot **VIII · Strength**, the slot the game still calls *Titan* — from the
evaluation questions of `_SUBCLASS_STANDARD.md` to a raising spec, the same path the Resonant (ARC-0002) and
the Kingmaker (ARC-0008) took.
**Intent:** the Lionheart replaces the placeholder copy of the Resonant level-1 kit with a kit of its own, so
the subclass plays its own fantasy from level 1.

## Where the work goes

The design runs in a separate cloud session (Owner, 2026-10-14). When it is finished, that session commits and
pushes with this ticket's id first in every commit message, and updates:

| What | Where |
|---|---|
| Brainstorm decisions (one id per answer, `LH1`…) | `50_ENGINEERING/55_Implementation_Specs/_wip/Lionheart/decisions.md` |
| Raising spec (§1–15 of the standard) | `20_GAME_DESIGN/21_GDD_Arcana_Class/21.04_Subclasses/Lionheart/` (folder exists, empty) |
| Player-facing texts (draft until the Narrative gate) | `50_ENGINEERING/55_Implementation_Specs/_wip/Lionheart/texts.md` |
| Numbers (ADR-0005: only here) | `20_GAME_DESIGN/25_Master_Data/25.01…` (`SPL_Lionheart_*`), `25.02…` (`FEAT_Lionheart_*`) |
| Balance pass | `20_GAME_DESIGN/22_Balance_DnD5e/22.05_Balance_Reports/` |
| Role and axis column | `20_GAME_DESIGN/21_GDD_Arcana_Class/21.08_Subclass_Matrix.md` |
| Handoffs (Context Keeper, Lore Writer, Localization) | the receiving department's folder, `HANDOFF_LeadClassDesigner_to_<Role>_ARC-0009.md` |
| Implementation spec (no Toolkit guide: Claude writes the Stats, Owner 2026-12-07) | `55/SPEC_ARC-0009.md`; tests `61.02/Lionheart/QA_ARC-0009.md` |
| Ticket progress | this file (criteria, gates, log); then `perl 80_TOOLS_AND_PIPELINE/82_Automation/update_board.pl` |

**Already in the game, not committed yet (Owner, Toolkit, 2026-10-14):** tag `2a90eb1d…` renamed THETITAN →
THELIONHEART, `EQP_CC_Lionheart` in `Equipment.stats`, the class name handle `ha017a8f9…` = "The Lionheart". The
ProgressionDescription still reads *Titan*. They are synced to `51` and wait for this ticket's first commit.

## Acceptance criteria

- [x] Every evaluative question of §3 answered for the Lionheart. (`21.04/Lionheart/DESIGN.md`)
- [x] Every Owner decision recorded in `55/_wip/Lionheart/decisions.md`; open points listed in the spec. Moved to `21.04/Lionheart/DECISIONS.md` (LH1–LH95); P13 closed by LH95.
- [x] Raising spec written in `21.04/Lionheart/` (§1.5 sections, Identity Sheet complete).
- [x] Role and axis in `21.08` without duplicating another subclass (note: the class lacks a magical burst/DPR subclass — `10.06`, ARC-0008).
- [x] Balance pass: numbers in `25.01`–`25.02`, arithmetic in `22.05`.
- [x] Handoffs sent (Context Keeper `05.02/Lionheart.md`, Lore Writer, Localization). Done as propagation in each role (00.08, ARC-0027 and later); 0 open handoffs.
- [x] `SPEC_ARC-0009` written (2026-12-07); `TOOLKIT_ARC-0009` not written — the Owner chose no typing file, Claude writes the Stats into the mod (OR-3, see the log).

## Gates

- [x] Design gate (`21.04/_SUBCLASS_STANDARD.md` §15) — the Owner accepted the built subclass after QA_ARC-0009 (2026-12-09; OR-3, logged below)
- [x] Narrative gate (`32.04`) — `32.04/ARC-0009_Lionheart.md`, pass
- [x] DoD (`00.03`)

## Log

- 2026-10-14 — created (Owner request during ARC-0008). Design in a separate cloud session; the Toolkit changes
  above stay out of the ARC-0008 commit.
- 2026-10-14 — brainstorm (cloud session): direction **D · Two Hands, One Foe** chosen over A–C and E–F;
  decisions LH1–LH19 in `55/_wip/Lionheart/decisions.md` (Aspect of Courage, the Villain by highest maximum HP,
  One Labour at a Time, Stand Before the Beast, cards as Lion / Maiden containers, Finisher, Fang and Shield,
  Strength secondary). Next: chassis (saves, armour, weapons, skills), progression, Awakening, pool.
- 2026-10-15 — brainstorm continued in the cloud session up to LH61 (chassis, Awakening, ultimate, capstone
  *Lion's Judgement*, full 1–12 progression, form dice and defences). Hand-off to the Claude Desktop session:
  open questions, T2 checks and next topics at the end of `55/_wip/Lionheart/decisions.md`.
- 2026-10-17 — Propagated (00.08) by ARC-0027 in each role: decisions and texts moved out of `55/_wip` (`21.04/Lionheart/DECISIONS.md`, `32.01/Lionheart.md`), design renamed `DESIGN.md`; `21.03`, `21.08` column, 15 sheets in `23.02/Lionheart/`, `22.05` (no balance pass yet) and `26.01`, `31.01` rows (Titan → Lionheart), `31.02`, `33.03` terms, `42.04`, `61.02/Lionheart/TC_ARC-0009.md`, `05.02` with the Depth audit, `05.00`, README. Still due (work flow stage 3): the Owner's design review, then the balance pass (`25`, `22.05`).
- 2026-10-17 — ARC-0027 (Producer, phase D): stage 3 — design written and propagated; waiting for the Owner's design review, then the balance pass.
- 2026-12-07 — Owner review started (Claude Desktop): level map v2 LH77 (option A — every level carries something, the forms' ranks at 4 and 8, The Garland I at 2), propagated to DESIGN §5.1/§6/§7.3/§9, 21.03, 23.02, 26.01, 05.02. Next: the remaining review questions, then the balance pass; the Owner wants the Stats entries in a separate file to paste while the Toolkit is unavailable.
- 2026-12-07 — LH78: card levels (highest slot on arrival) and upcast option A (Lion +1 die, Maiden more control; a slot never pays Courage), propagated.
- 2026-12-07 — **The Owner approved the design** (stage 3, LH1–LH78); next: the balance pass (25, 22.05), then the ids for review. **Owner: no separate file — Claude writes the Stats straight into the mod** (implementation: owner → claude; each write still needs `[fechado] ARC-0009`, OR-11; a step outside the usual Toolkit flow, logged per OR-3).
- 2026-12-07 — Before the ids: the Owner asked for a clearer id standard → **ARC-0037** (taxonomy v2, origin + kind). The Lionheart's id table is written in v2 once the Owner approves ARC-0037's table.
- 2026-12-07 — **Balance pass approved by the Owner** (game-balance, Power Budget 22.06): 10 master-data files (`FEAT_Lionheart_Courage`, `_Forms`, `_AspectAwakening`; seven `SPL_Lionheart_*`), report `22.05/2026-12-07_ARC-0009_Lionheart_Balance.md`, verdicts in `22.05/Lionheart.md`. Owner decisions LH79–LH83: the Maiden deals Strength modifier × slot level Bludgeoning (the Owner's idea; by slot used, Grip by the cantrip steps), crowd control on *Throw* (lands on another creature) and *Palm* (each enemy in reach), *Strangle* without a save, *Seal* and *Palm* Strength saves, Lion reduction 2 / 3 / 4. Propagated to DESIGN §4–§6, §12–§14, 23.02 sheets, 21.03, 21.08, 26.01, 05.00, 05.02. Next: the ids in taxonomy v2 for the Owner's review, then the Stats into the mod under `[fechado] ARC-0009`.
- 2026-12-07 — **Ids approved by the Owner** (LH84): the table in `DESIGN.md` §12.5, taxonomy v2. Next: `SPEC_ARC-0009` and the completed `QA_ARC-0009` (stage 4), then the Stats into the mod under `[fechado] ARC-0009`.
- 2026-12-07 — **Stage 4 (build kit) done:** `SPEC_ARC-0009` (status ready, 17 features in implementation order, probes P1–P16 with plan B, the level grants) and `QA_ARC-0009` (status ready, 123 tests level by level). **OR-3:** `TOOLKIT_ARC-0009` skipped by the Owner's decision (Claude writes the Stats straight into the mod). The SPEC proposes **new ids for the Owner's OK** (beyond LH84): `LIONHEART_POUNCE`/`_2`…`_6`, `LIONHEART_SECOND_EDGE`/`_Q`, `LIONHEART_THROWN_TECH`, `LIONHEART_THROW_LANDING_TECH`. Next: those ids, then the build under `[fechado] ARC-0009`.
- 2026-12-07 — **LH85, the Owner's corrections to the build kit:** one Osiris goal per feature (the Kingmaker's pattern), the Awakening's goal `ARCANA_Aspect_Strength`; the new ids for Pounce, Second Edge and the thrown helper approved; the Throw's landing on alert (P10) with the Owner's idea (helper status → position → a spell cast there). `SPEC_ARC-0009` and DESIGN §12.1 / §12.5 updated. Waiting: the OK on the landing spell id `Projectile_Arcana_Inner_Spell_RendThrow_Landing`.
- 2026-12-07 — **LH86:** the landing spell id approved; one goal per feature is now the studio rule **OR-16** (`00.01`). Every id of the build is approved; next: the build under `[fechado] ARC-0009`.
- 2026-12-07 — **Build (stage 5) written into the mod under `[fechado] ARC-0009`** (backup `90/94_Safety_Backups/ARC-0009_2026-12-07/`). Stats from `82_Automation/stats/gen_lionheart.pl` (patches in `55/_wip/Lionheart/arc0009/`, applied with `stats_add.pl`, both copies); tables in both copies by `apply_lsx.pl` (progression 1–12 + a multiclass row, 5 spell lists, the skill list *The Lion Tamer*, the preset *Heart and Hand*, `EQP_CC_Lionheart`, default abilities and skills, the class and panel texts; new UUIDs in `52.04/UUID_Registry.md`); upcast variants generated; the Awakening countdown (Strength rows in `ARCANA_Aspect_Common`, `gen_awakening_progress.pl`); the 7 Osiris goals (OR-16, `check_osiris` 40 goals 0 errors); the PC deck (`CardDB.lua`). `check_cards`: the Landing got the `ARCANA_IS_SPELL` mark. Not built: *Maiden's Palm*'s group part (needs a new id). Unverified: *Turn the Blow*'s `Force(OBSERVER_SOURCE,…)`. Next: the Owner reloads the Toolkit, compiles the Story (then `Story/log.txt`), runs `QA_ARC-0009`.
- 2026-12-07 — The Owner reloaded the Toolkit and compiled the Story: `Story/log.txt` 0 errors, 0 warnings (the 7 Lionheart goals included). Next: `QA_ARC-0009` in the game, probes P1–P16 first.
- 2026-12-08 — First playtest (Owner, levels 1–3) synced from Arcana Test Guides: 47 done, 7 failed (L1.32, L1.39, L2.1, L2.4, L3.2, L3.3, L3.8), 69 left. Fixes, the Rend and Pounce damage cut, and the Awakening on the §7.1 model go to ARC-0040.
- 2026-12-09 — **done.** QA_ARC-0009 played whole on Arcana Test Guides: 130 tests, 124 pass, 6 skipped, 0 failed (fixes
  through ARC-0040, ARC-0041, ARC-0042; last decision LH95). The Owner declared the Lionheart ready to play in English;
  the Design gate is recorded as that acceptance (OR-3: the §15 checklist was not filled as a separate step). DoD:
  criteria and gates met; Narrative gate `32.04/ARC-0009_Lionheart.md`; 05.00, 05.02 and README updated (Implemented —
  done); daily log; `check_propagation` OK; `sync_data` run. English only (other languages: ARC-0013 round); not yet
  published (release work).
