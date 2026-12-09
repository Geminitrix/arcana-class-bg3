---
id: ARC-0020
title: "Deceiver refining build: the game plays DV18–DV31"
type: rework
epic: EPIC_Rework_Subclasses
subclass: deceiver
status: done
owner: Mod Engineer
implementation: owner
priority: must
value: 5
effort: 4
inputs: [21.04/Deceiver/DESIGN.md, 21.04/Deceiver/DECISIONS.md, 25 (*_Deceiver_*, pending_build), 61.02/Deceiver/QA_ARC-0020.md]
outputs: [55/SPEC_ARC-0020.md, 55/_wip/Deceiver/arc0020/, game files (Stats, LSX, Osiris, loca), 05.02/Deceiver.md]
blocked_by: []
sprint:
created: 2026-10-16
---

# ARC-0020 · Deceiver refining build

**Goal:** apply the ARC-0019 refining (DV18–DV31) to the game, stage by stage, following `55/SPEC_ARC-0020.md`.
**Intent:** the game plays the Deceiver as `21.04/Deceiver/DESIGN.md` describes it, in both editions.

## Acceptance criteria

- [x] Design gate (`_SUBCLASS_STANDARD` §15) and Narrative gate (`32.04`) recorded — carried from the design ticket (Owner approved DESIGN DV1–DV35, 2026-11-25; texts in 32.04)
- [x] Stage 0: the open sizes of `25` (`‹…›` in `pending_build`) decided with the Owner; patches and scripts ready, dry runs clean — sizes approved 2026-10-16 (22.05 §ARC-0020), delta kit 2026-11-25
- [x] Stages 1–4 applied, one `[fechado] ARC-0020` message each; Story compiled with 0 errors after each goal change — stage 1 2026-10-16, the delta build 2026-11-25 (the Owner), fixes through the audit 2026-12-09
- [x] Probes B1–B4 recorded, plan B applied where one failed — B1 = L4.3, B2 = L12.4, B3 = L12.5, B6 = L12.3 pass; B4 not run: Mirrored Self from a Double deferred (DV25, SPEC §Deferred)
- [x] `61.02/Deceiver/QA_ARC-0020.md` rows pass in game — 89 tests: 87 pass, 2 skipped (L4.4, L4.5), 0 failed
- [x] Stage 5: `25` holds no Deceiver `pending_build` block; `05.02` synced; `check_propagation` OK — 2026-12-09

## Gates

- [x] Design gate (`21.04/_SUBCLASS_STANDARD.md` §15) — Owner, 2026-11-25 (DV1–DV35)
- [x] Narrative gate (`32.04`) — `32.04/ARC-0020_Deceiver.md` (stages 1–3 texts); final gate 2026-12-09 in the same file, pass
- [x] DoD (`00.03`)

## Log

- 2026-10-16 — created from ARC-0019 at the Owner's go-ahead ("pode dar sequência"); spec written. Nothing in the
  game changed.
- 2026-10-16 — Stage 0 started: Task 0.4 script `55/_wip/Deceiver/arc0020/20_structure.pl` written, dry run matches DESIGN §9.1; Task 0.1 sizes proposed to the Owner (Splinter Tier III 4 m, Grand Deception 1 Doubt per Double within 3 m, Splinter on command 18 m and 1 Thread, Mirrored Self plan B 9 m) — awaiting approval.
- 2026-10-16 — Task 0.1 sizes approved by the Owner and written in `25` (arithmetic in `22.05/Deceiver.md`). Task 0.2–0.3 draft `arc0020/10_names.patch` (43 strings + 2 new, dry run clean) — awaiting the Narrative gate.
- 2026-10-16 — Narrative gate passed for stage 1 texts (Owner): `32.04/ARC-0020_Deceiver.md`. Stage 0 next: Task 0.5.
- 2026-10-16 — Task 0.5 prepared: `arc0020/30_splinter_command.patch`, `32_goal_splinter_command.pl`, `lua/` (CardDB + test, 138 pass). Next: Tasks 0.6–0.7 (Tier III burst, Grand Deception).
- 2026-10-16 — Tasks 0.6–0.7 prepared: `arc0020/40_tier3.patch` (stats + 4 texts, dry run clean), `42_goal_tier3_grand.pl` (+98 lines on a copy, idempotent). New probes B5 (Grand Deception snapshot timing), B6 (Splinter Tier III condition). Stage 3 texts pending in `32.04`. Stage 0 left: nothing but Task 0.8 (after B4) — stage 1 can run with `[fechado] ARC-0020`.
- 2026-10-16 — Stage 1 applied in the game (`[fechado] ARC-0020`): names and the one-rule text (`10_names.patch`). Pre-apply snapshot `3c87edf`; check_cards OK, selftest 1151/1151, no long lines; `sync_data`, `gen_catalog`, `05.02` updated. Stage 3 texts approved by the Owner. Next: stage 2 (`[fechado] ARC-0020`).
- 2026-10-17 — ARC-0027 (Producer, phase D): stage 4 — stage 1 (names) applied before the rulebook; the rest is typed by the Owner (OR-11). Carries the Design and Narrative gates from ARC-0019.
- 2026-11-25 — Back to the design (stage 3, OR-1): the Owner asked to spread the Veilwalker over levels 1–12 like the Windborn and the Kingmaker and to playtest it 1–12. Three level-4/8 options given (A ranks at 4 and 8 · B only 4 · C both empty); the Owner chose A → **DV35** (level map v2: no empty level; Seed of Doubt 2, Splinter on Command 4, Binding Falsehood 5, Veilstep 6, cap 4 at 8, Mirrored Spell 10). Updated: DESIGN.md §4.2/§5/§6/§9, 21.03, 23.02 (9 sheets + index), 25 (`level_next`/`cap_next` in 7 YAML), 22.05, 26.01, QA_ARC-0020 (note); 21.08, 31.02, 32.01, 33.03, 42.04, 05.02 checked, no change. `check_propagation.pl Deceiver` OK (the checker had skipped every dossier since the map got CRLF line ends — fixed). Status `in_review`: the Owner approves DESIGN.md, then stage 4 (SPEC rewritten, TOOLKIT_ARC-0020, QA_ARC-0020 level by level → `ready` → the Veilwalker tab on the Test Guides page). Nothing in the game changed.
- 2026-11-25 — The Owner approved DESIGN.md with DV35 (design gate, stage 3) and chose a **delta** build kit ("só o que muda") over retyping from zero. Stage 4 written: `55/SPEC_ARC-0020.md` rewritten for the Owner to type (the staged plan of 2026-10-16 archived in `93/2026-11-25_ARC-0020_SPEC_staged_plan/`), `55/TOOLKIT_ARC-0020.md` (23 steps, feature by feature: Splinter on Command, Tier III burst, Grand Deception, The Veil's text, the map, the Doubles goal replaced whole — `check_osiris` 0/0), `QA_ARC-0020` level by level (74 tests, L1–L12 + A.1–A.3) → `ready`; the Veilwalker tab is on Arcana Test Guides. Deferred: Mirrored Self from a Double (DV25, probe B4) — stays as today at level 10. Status `spec_ready`: the Owner types the TOOLKIT, then `[fechado] ARC-0020` for the check and step 23.
- 2026-11-25 — `[fechado] ARC-0020` (Owner: typed the Stats; Osiris is Claude's, one goal per feature, *HighPriestess* — DV36). Stage 5 verification: `sync_data`; Stats steps 01–08 compared with TOOLKIT_ARC-0020 — 3 divergences fixed (`_wip/Deceiver/arc0020/verify/10_stats_fix.patch`, backup `90/94/ARC-0020_2026-11-25/`): The Veil's level-8 text had gone into its Description (restored; ExtraDescription now says level 8), Grand Deception's TooltipStatusApply `DOUBT_2` → `DOUBT_1`, Splinter on Command's leftover `DamageType` cleared; the burst kept its own "Splinter" handle (same text). The Owner also typed the lists and progression (a new list for level 6; the level-7 list deleted) — the level-7 row still pointed to the deleted list: its `Selectors` cleared (lsx + tbl). `dump_progression` matches DESIGN §9.1. Osiris: 6 goals retired (archived in `93/2026-11-25_ARC-0020_Deceiver_goals_split/`), 11 written (`_wip/Deceiver/arc0020/goals/`, rule-by-rule diff: every old rule kept, only this build's rules new), `check_osiris` clean for them. Step 23: `gen_upcast_variants --apply` (goal name updated in the generator; 5 new variants from the earlier grant levels), `sort_stats`, `check_cards` OK (a design exception added for `Projectile_Arcana_SplinterBurst`, no Arcana marker on purpose), `stats_add --selftest` 1188/1188, `CardDB.lua` + `CardDBTest.lua` row (Lua tests not run: no Lua interpreter on this machine). `05.02`/`05.00` updated, catalogs regenerated. Status `in_qa`: the Owner compiles the Story and plays QA_ARC-0020.
- 2026-11-25 — Story compiled clean (16:58, after ARC-0035's three rounds): the Deceiver goals of DV36 are live; QA_ARC-0020 can be played.
- 2026-11-25 — Found by ARC-0036's dry run, both fixed in its apply: (1) Osiris still calls `Shout_Deceiver_Double_Shatter`, but the Splinter is now `Shout_Arcana_Double_Splinter` (Splinter on Command, the Splinter cleanup, The Veil Lifts and Tier III miss it); (2) the Double's slot rules lived only in `Rulebook.lsx`, so the Owner's Toolkit save (18:41) kept `_Slot3` alone with Splinter only — no Reflected Seed/Falsehood (L5) or Unveil (L9) until ARC-0036 applies. Hold QA_ARC-0020 L4–L12 Double tests until then.
- 2026-11-25 — ARC-0036 applied: the Shatter call, the lost Double rules and the Tier III burst id (Osiris exploded `Projectile_Arcana_SplinterBurst`; the Stats have the Owner's `Projectile_Arcana_Splinter_Explosion`) are fixed; ids now follow DV37. Still for this ticket's verification: `check_cards` flags the Splinter's `ApplyStatus(SELF,UNSUMMON_ACTIVE,100,-1)` without GROUND, and the Splinter shout explodes the 4 m burst at every tier (design: 3 m, wider from Tier III). QA_ARC-0020 L4–L12 Double tests can be played after the Story compile.
- 2026-11-25 — **QA_ARC-0020 L1.4 FAIL (bug, OR-1: the build differs from DV7):** three Doubles gave +4 AC; after one died, +2. Likely cause (`ARCANA_Deceiver_TheVeil`): a Double past the cap runs, in one frame, Register → count 4 → `ApplyStatus(VEIL_LAYER_4)`, then Enforce → Retire → count 3 → `ApplyStatus(VEIL_LAYER_3)`; the second apply does not replace the first, so +4 stays until the next count change. Fix to prepare (`[fechado] ARC-0020`): refresh the layer once, after Enforce (not inside SetCount), so a moment above the cap never applies a layer. To confirm with the Owner: was a fourth Double summoned (the oldest vanished)?
- 2026-11-25 — L1.4 confirmed by the Owner (a fourth Double was summoned, the oldest vanished). Fix prepared in `55/_wip/Deceiver/arc0020/fix_L1.4/ARCANA_Deceiver_TheVeil.txt`: `PROC_ARCANA_Doubles_SetCount` applies the layer only when `NOT QRY_ARCANA_Doubles_OverCap`, so the moment above the cap applies nothing and Enforce's retire applies the right layer once. `check_osiris` 0/0 on the 34 goals; `--compare`: only this goal changes (2 code lines). Waits `[fechado] ARC-0020`: backup, copy, `sync_data`, the Owner compiles and replays L1.4 (summon a 4th Double: AC +3).
- 2026-11-25 — `[fechado] ARC-0020`: L1.4 fix applied (`ARCANA_Deceiver_TheVeil.txt`, backup in `94/ARC-0020_2026-11-25_L1.4/`), `sync_data`, `check_osiris` 0/0. Next: the Owner compiles the Story and replays L1.4 (a 4th Double: AC +3).
- 2026-12-08 — **Design feedback (OR-1), DV38–DV45:** the Owner's Toolkit edits (Eidolon one Double, Telepathy back,
  *The Veil: Double*) logged; new: Twice-Told: Eidolon (7, twice at 12), Twice-Told Whispers (8), Veiled gives Advantage
  against the Doubles and Doubt's −1 counts against her only, Splinter 4 m always, Tier III *Pomegranates*, the
  Awakening on the Windborn's model (`_SUBCLASS_STANDARD` §7.1). Bug found: at Tier III every Splinter burst twice (the
  goal's Splinter-cast burst + the shout's own) — the goal rule goes (DV43, step 40). `TOOLKIT_ARC-0020` Part 2 (steps
  24–40), `QA_ARC-0020` +10 tests, 25 updated. Cleanup split to ARC-0039. Game open: nothing written in `Data`.
- 2026-12-08 — `[fechado] ARC-0020`: Part 2 (steps 24–40) applied by Claude at the Owner's request
  (`_wip/Veilwalker/arc0020/apply_part2.sh`): backup `94_Safety_Backups/ARC-0020_2026-12-08_part2`, every file
  identical to the dry run, `sync_data`, `validate` 0 errors, `check_osiris` 40 goals OK. Next: the Owner compiles the
  Story, then plays the Part 2 tests.
- 2026-12-08 — **Bug (OR-11), QA L11.2 FAIL:** Grand Deception cast with two Doubles within 3 m of an enemy that
  failed its save gave it 1 Doubt, not 2 (DV22: one per Double before the cast). Owner: a bug to fix. Not investigated
  yet; the test's plan B is to snapshot the Doubles on the card's technical status instead of UsingSpell.
- 2026-12-08 — **L11.2 root cause:** Grand Deception counts both Doubles and raises Doubt twice in one frame; the
  Doubt goal applied `DOUBT_1` then `DOUBT_2` in that frame and the engine keeps the first status of a StackId
  (as L1.4 showed with the AC layers): the count was 2, the foe showed Doubt (1). Same risk in The Veil Lifts from
  1 Doubt. Fix (Owner chose option A): the Doubt goal keeps the count at once and shows the stack, or Deluded, once,
  100 ms after the last raise (`_wip/Veilwalker/arc0020/doubtfix/`, `check_osiris` OK). Tests L3.9, L11.7 added.
  Waiting for `[fechado] ARC-0020`.
- 2026-12-08 — `[fechado] ARC-0020`: the Doubt fix applied (`ARCANA_Veilwalker_Doubt.txt`, backup
  `94_Safety_Backups/ARC-0020_2026-12-08_doubtfix`), `sync_data`, `check_osiris` 40 goals OK; L3.9 and L11.7 on the
  test page. Next: the Owner compiles the Story and plays L11.2, L11.7, L3.9.
- 2026-12-08 — Test results synced: QA_ARC-0020 85 pass/skip, **L12.11 FAIL** (Owner: at level 12 only the first
  Eidolon was free). **Bug (OR-11).** The OnCastResolved re-apply of `TWICE_TOLD_EIDOLON` never held: either the
  passive did not fire there or the same cast's `OnSpellCast` RemoveEvents took the new status too (not told apart).
  Fix, the Owner's idea: the free status no longer removes itself; the passive counts Eidolon casts on `OnCast`
  (precedent: vanilla `MAG_Consume_FreeCast_Level3_Passive`, the mod's Severance) — levels 7–11 remove it on the
  first cast, level 12 leaves `TWICE_TOLD_EIDOLON_AGAIN_TECH` on the first and removes it on the second; OnTurn
  clears the counter (`_wip/Veilwalker/arc0020/l1211fix/`, dry run clean). L7.5, L7.6, L12.11 to replay. Waiting
  for `[fechado] ARC-0020`.
- 2026-12-08 — `[fechado] ARC-0020`: the L12.11 fix applied (`l1211fix/apply_l1211.sh`). It first stopped:
  the Owner had renamed Twice-Told Whispers to **Twice-Told: Whispers** in the Toolkit (16:53), so `sync_data`
  first, dry run again, then applied. Backup `94_Safety_Backups/ARC-0020_2026-12-08_l1211`, the four stats files
  identical to the dry run, `validate` 0 errors. L7.5, L7.6, L12.11 reopened for replay (no Story change: no
  compile needed).
- 2026-12-09 — QA_ARC-0020 played whole: 86 done (84 pass, 2 skipped), 0 failed (L7.5, L7.6, L12.11 replayed after the
  L12.11 fix). The Owner asked for a last audit before Done. Checks clean: `sync_data --check` (51 = Data),
  `validate` 0 errors (its 4 warnings are the Palerider's), `check_osiris` 40 goals OK, `check_cards`,
  `check_castable`, `check_enums`, `stats_add --selftest` 1340/1340, every `[n]` in a Veilwalker text has its
  parameter, no old name in the English. **Two bugs found by reading the goals (OR-11), not yet seen in play:**
  (1) `TheVeil`: several Doubles going in one frame (end of combat, a Long Rest, one area attack) apply several
  VEIL_LAYER_N in that frame and the engine keeps the first — a wrong AC bonus can stay (permanent), the L1.4
  class of bug; L1.13 was played with one Double only. Fix: the layer is shown once, 100 ms after the count's last
  change. (2) `MirroredSpell`: it copies her Doubles' spells (Splinter, Reflected Seed/Falsehood, Unveil), which
  need DOUBLE_OF_THE_VEIL to be cast, and each copy replaces the spell she had on loan. Fix: a Double's spell is
  never copied. Prepared in `_wip/Veilwalker/arc0020/auditfix/` (`check_osiris` OK, `--compare`: only these
  two goals). Tests L1.17, L1.18, L10.4 added. Also pending before Done: the propagation of DV38–DV45 and the
  L12.11 fix (10 documents, `check_propagation`). Waiting for `[fechado] ARC-0020`.
- 2026-12-09 — `[fechado] ARC-0020`: the audit fixes applied (`auditfix/apply_auditfix.sh`: `TheVeil` shows the
  AC layer once, 100 ms after the count changes; `MirroredSpell` never copies a Double's spell). Backup
  `94_Safety_Backups/ARC-0020_2026-12-09_auditfix`, the game's goals identical to `_wip`, `sync_data`,
  `check_osiris` 40 goals OK. Next: the Owner compiles the Story and plays L1.17, L1.18, L10.4 and replays L1.4,
  L1.13. Then the propagation and Done.
- 2026-12-09 — **done.** The Owner played L1.17, L1.18, L10.4 and replayed L1.4, L1.13: all pass. QA_ARC-0020 played
  whole on Arcana Test Guides: 89 tests, 87 pass, 2 skipped (L4.4, L4.5: Splinter on Command's PC deck and use rate), 0
  failed. The Owner declared the Veilwalker finished and ready to play in English; the Design gate is the acceptance of
  2026-11-25 plus this one (OR-3). Propagated DV38–DV46 (DV46 recorded: Twice-Told: Eidolon counts on OnCast) and the
  audit fixes: DESIGN, 21.03, 21.08, 22.05, 23.02 (every sheet), 25 (pending_build moved into values, checked against
  the game), 26.01, 31.02, 32.01 (regenerated from the game), 32.04 (final Narrative gate), 33.03, 42.04, 05.02, 05.00,
  README; SPEC_ARC-0020 done; `check_propagation` OK. QA_ARC-0020 and QA_ARC-0036 done: the Veilwalker leaves Arcana
  Test Guides. ARC-0036 done with it. English only (other languages: ARC-0013 round); not yet published (release work).
