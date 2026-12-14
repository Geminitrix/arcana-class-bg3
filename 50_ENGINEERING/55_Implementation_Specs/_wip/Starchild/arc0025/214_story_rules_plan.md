# Starchild card rules to the Story — Implementation Plan

> Executed natively (Arcana OR-25: no subagents). Prepared in `_wip` from the 51 copy; applied in a
> `[fechado] ARC-0025` turn.

**Goal:** shorten the crowded Starchild spells by moving the first-heal riders, The Great Star's level bands and
Cleansing Rain's short list out of `SpellProperties`.

**Architecture:** spells keep heals and the two mark-reading answer lines; each first-heal card applies one hidden
`STARCHILD_HEAL_TECH_<N>`; `ARCANA_Starchild_Outpouring` runs one shared `PROC_ARCANA_Starchild_FirstHeal` for
Outpouring and these cards. The Great Star's goal picks one of five answer spells by level.

**Tech stack:** stats `.txt` patch for `stats_add.pl` (written by a Perl generator), Osiris goals.

**Spec:** `_wip/Starchild/arc0025/214_story_rules_design.md`

## Global Constraints

- Heals stay in the spells (Owner); the spell reads the mark (Owner).
- No line over 4095 characters; enums valid (`check_enums.pl`); `check_osiris.pl` 0 errors.
- The Owner's uncommitted Toolkit edits are never staged or reverted.
- Statuses applied by the goal for 2 turns use 12.0 s; `STARCHILD_FIRST_HEAL_TECH` 6.0 s (as Outpouring does).

## Review Focus

- Moon children get no Tide, Sun children no Eclipse spill (their own spill stays) — the generator asserts the old
  rider set matches the rule before removing it.
- The focused heal (Sun/Moon Tier III, `RegainHitPoints(Nd4)` behind the first-heal gate) stays in the spell and must
  still see the gate unset on her first heal: the goal sets `STARCHILD_FIRST_HEAL_TECH` after the spell resolves.
- Hesperus off her turn: the tech status still reaches the goal (status trigger, not a cast event).
- A second heal in the same turn: no riders (gate set by the first).
- The Great Star by total level (`GetLevel`) — equal to the Arcana level unless multiclassed; flagged to the Owner.

---

### Task 1: Stats generator and patch

**Files:** Create `_wip/.../215_mk_story_rules.pl` → writes `215_story_rules.patch`.

- [ ] For each of the 27 first-heal entries (Cleansing Rain ×15, Rekindle ×12 incl. upcasts, the 3 Hesperus heals):
      assert the riders equal the rule for its Hymn and N (Tier II Starfall `<12`/`L12`; Tier III the other two
      `_12` Starfalls; `TIDE_N` unless Moon; `SPILL_TECH` + `ECLIPSE_SPILL_TECH_N` unless Sun); remove them and
      `ApplyStatus(SELF,STARCHILD_FIRST_HEAL_TECH,100,1)`; keep the Tier III `RegainHitPoints`; append
      `ApplyStatus(STARCHILD_HEAL_TECH_<N>,100,1)`.
- [ ] Cleansing Rain children and the 5 spills: the 5 short-list `RemoveStatus` become
      `ApplyStatus(STARCHILD_RAIN_PURGE,100,0)` (spill: the same `AOE:IF(...)` guard).
- [ ] The Great Star: `_Answer` keeps the 2d10 band; new `_Answer_5/_7/_9/_11` (using `_Answer`) with 3d10…6d10;
      the `ClassLevelHigherOrEqualThan` guards go.
- [ ] New statuses `STARCHILD_HEAL_TECH_2…6` (hidden BOOST, like `STARCHILD_RAIN_SPILL_TECH`) and
      `STARCHILD_RAIN_PURGE` (OnApplyFunctors: the short list); `@remove` the now unused
      `STARCHILD_ECLIPSE_SPILL_TECH_2…6`.
- [ ] Verify: generator asserts pass; `grep` of the patch shows no `FIRST_HEAL_TECH,100` and no `ClassLevelHigher`
      in Great Star; longest line < 4096.

### Task 2: Goals

**Files:** `_wip/.../ARCANA_Starchild_Outpouring.txt`, `_wip/.../ARCANA_Starchild_TheGreatStar.txt` (copies of 51).

- [ ] Outpouring: the Tier II / Tier III rules of `PROC_ARCANA_Starchild_Poured` become
      `PROC_ARCANA_Starchild_FirstHeal((CHARACTER)_SC, (CHARACTER)_Ally, (STRING)_Hymn, (INTEGER)_N)`; `Poured` calls
      it when `DB_ARCANA_Starchild_PourFirst`; the Eclipse rule also puts `STARCHILD_SPILL_TECH` on the ally and starts
      the 1.5 s timer. New tables `DB_ARCANA_Starchild_HealTech(Status, N)` and
      `DB_ARCANA_Starchild_HymnStatus(Hymn, Status)`; new rule on `StatusApplied(_Ally, <HealTech>, _SC, _)`: remove the
      tech, call `FirstHeal` if her gate is unset, then set the gate. `DB_ARCANA_Starchild_Burst` loses the five
      Eclipse rows. Header updated (also: an answer no longer lifts the mark).
- [ ] The Great Star: `DB_ARCANA_Starchild_GreatStarAnswer(MinLevel, Spell)`; `UseSpell` the highest row with
      `MinLevel <= GetLevel`.
- [ ] Verify: `check_osiris.pl --dir` on the 51 goals with both copies: 0 errors.

### Task 3: Record and commit

- [ ] Build ticket log line; commit the generator, patch, goal copies and this plan (no mod files).
- [ ] At apply: dry run, `--apply`, copy goals, all checks, SPEC §7/§9/§19 + QA note, Story recompile by the Owner.
