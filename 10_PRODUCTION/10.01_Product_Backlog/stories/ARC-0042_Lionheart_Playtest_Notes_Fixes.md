---
id: ARC-0042
title: "Lionheart: the playtest notes of 2026-12-09 (Throw landing lost, Wear the Hide, Turn the Blow, Lion vs throws, Grip, Strangle)"
type: bug
epic: EPIC_Rework_Subclasses
subclass: lionheart
status: done
owner: Mod Engineer
implementation: claude
priority: must
value: 4
effort: 2
inputs: [61.02/Lionheart/QA_ARC-0009.md (results and notes of 2026-12-09), the game files and Story (read 2026-12-09), git history of 51_Mod_Source (3121ae5, fc15b06), 94_Safety_Backups/ARC-0009_2026-12-07, vanilla CommonConditions.khn and HeavyArmorMaster (bg3.norbyte.dev)]
outputs: [game files (Stats, Story, loca), 80/82_Automation/stats/gen_lionheart.pl, 80/82_Automation/stats/cmp_gen.pl, 55/_wip/Lionheart/arc0042/, 21.04/Lionheart/DECISIONS.md, 55/SPEC_ARC-0009.md, 61.02/Lionheart/QA_ARC-0009.md]
blocked_by: []
sprint: S01
created: 2026-12-09
---

# ARC-0042 · Lionheart: the playtest notes of 2026-12-09

**Goal:** every note the Owner left on QA_ARC-0009 (passed and failed tests) is resolved: a fix in the game, a
decision written down, or a test step that says what to do.
**Intent:** the Owner keeps replaying the Lionheart without tripping on the same things twice.

## What the notes say, and the cause

| # | Test | Owner's note (2026-12-09) | Cause (game files and Story read 2026-12-09) |
|---|---|---|---|
| N1 | L1.42 FAIL | "I think this doesn't work; at least it didn't for me." | **The six landing spells are gone from the game.** `Projectile_Arcana_Inner_Spell_RendThrow_Landing` (`_2`…`_6`) went in with the Lionheart build (3121ae5, 12-07). They were lost in the Toolkit save synced on 12-08 (fc15b06): `Projectile.stats` lost every entry after `…Pounce_6` (the 6 Landings, the `WEAPON SPELLS` header and **`Projectile_Arcana_Equip_Spell_Moonstone`**, an older item spell that isn't the Lionheart's). That's the pattern of the Toolkit dropping a table's tail on load (memory: toolkit truncates). Osiris still casts `CreateExplosionAtPosition(…Landing…)`, and the spell doesn't exist, so nothing happens. The Landings also have no `Trajectories`, which the Splinter explosion they copy does have. I missed it at ARC-0041: `cmp_gen` listed the Landings as "differences that predate this ticket". |
| N2 | L3.2 FAIL | "I had 2 Courage, used Rend and lost them all killing the Villain." | **Two things.** (a) *Lion's Rend* pays 2 Courage. 2 − 2 = 0 is Rend's price, not the halving, so this run can't tell either way. (b) Wear the Hide depends on the order of two scripts on the same `Died`. `ARCANA_Aspect_Strength` checks `DB_ARCANA_Lionheart_Villain(_LH,_V)` on `Died`. `ARCANA_Lionheart_StandBeforeTheBeast` also reacts to `Died`: it unmarks the Villain and picks a new one, which halves Courage. If that script runs first, the Villain is no longer in the DB, so Wear the Hide doesn't fire and the halving isn't stopped. Nothing in the Story fixes that order. |
| N3 | L3.3 FAIL | "Killed the Villain and didn't get Wear the Hide." | Same as N2 (b). The status exists (`LIONHEART_WEAR_THE_HIDE`, resistance to all damage, ends at end of turn); only the Story applies it. |
| N4 | L2.4 pass | "The ally that took the hit did the push, not the Lionheart. Can it be the Lionheart?" | `UseSpell(SWAP,…)` is vanilla Riposte's: there the defender is the one who reacts. With SWAP the **attacked creature** casts on the attacker. In *Turn the Blow* that's the ally. |
| N5 | L4.2 pass | "It works for weapon damage, not for thrown weapons. Can that be fixed?" | The Lion's reduction is `IF(IsWeaponAttack())`. Vanilla `IsWeaponAttack()` checks the attack types Melee/RangedWeaponAttack. A throw is a **RangedUnarmedAttack** with `SpellType Throw` (vanilla `IsThrowAttackRoll()`), so it never matches. |
| N6 | L5.10 pass | "I changed this spell and got lost. I wanted the tooltip right per level; a cantrip with upcast and a levelled spell both failed. Best to go back to how it was, with your description, without TooltipDamage, the description saying the damage rises at those levels." | The game now has the Owner's attempt: `Target_Arcana_Created_Spell_ClawGrip_Grip` at `Level 1` with five variants `_2`…`_6` and a container `Target_Arcana_Drawn_Gen_ClawGrip_2`…`_6`. The generator's version deals `StrengthModifier`, ×2 from level 5, ×3 from level 10 (one entry, level conditions) and says so in the description. |
| N7 | L5.4 pass | "Strangle the Lion doesn't say it can't be used with only 1 Courage. Put it in the description and in RequirementsConditions." | The minimum is only in `TargetConditions` (Courage 2–7). The button looks usable and then finds no target. The description doesn't mention it. |
| N8 | L5.7 FAIL, L5.8 note | (L5.8) "Strangle making Second Edge cost no Courage makes no sense: both use the Action, so after Strangle there's no Action left for Second Edge. Remove it? What do you think?" | Right. *Second Edge* is an extra attack that triggers after a weapon attack paid with the Action. *Strangle* uses the Action and is a spell, so Second Edge never follows it. The rider only works with Haste or Action Surge. (The note is on L5.8, but it's about L5.7; L5.8, once per combat, is still to test.) |

## Decisions for the Owner (answer with the approval)

- **D1 (N8). What *Strangle the Lion* gives instead of "Second Edge costs no Courage".**
  - **B (my pick): after Strangle, Second Edge is offered at once and costs nothing.** Strangle applies the Second
    Edge extra-attack status itself (`LIONHEART_SECOND_EDGE`) along with the free status. This matches the myth: the beast
    falls and you strike again. Cost: one weapon attack once per combat, at Courage 0 (Strangle spent it all).
  - A: remove the rider. Simplest; the ultimate is only damage, Restrained and the Lion.
  - C: the rider lasts until the end of the **next** turn, so the next turn's Second Edge is free. Weak: Courage is 0
    then, and Second Edge at 0 isn't offered anyway.
- **D2 (N7). Strangle's minimum.** The design and the test say **at least 2** Courage (`strangle_minimum 2`, LH §6.5);
  the note says "at least 1". I read it as 2 (the note's point is that 1 isn't enough). Confirm, or say 1.
- **D3 (N6). Maiden's Grip's `Sheathing "Sheathed"`** (the Owner's edit: bare hands) stays. Say if not.

## Plan (proposals; the Owner approves with `[fechado] ARC-0042` and D1–D3)

1. **N1. Restore the lost Projectile entries.**
   - The six Landings from the generator, now with the Splinter explosion's `Trajectories` (the field that's
     missing). `Projectile_Arcana_Equip_Spell_Moonstone` from `94_Safety_Backups/ARC-0009_2026-12-07`, as it was.
   - Before applying: `check_enums` and a duplicate-field check on the new entries.
   - After: Projectile 49 → 56 on both sides.
   - The Owner reloads the Toolkit and checks the Projectile table ends with `…Landing_6` and Moonstone before any
     save.
2. **N2/N3. Wear the Hide no longer depends on rule order.**
   - `PROC_ARCANA_Lionheart_Lose` (StandBeforeTheBeast) first calls a new hook,
     `PROC_ARCANA_Lionheart_VillainFalling(_LH,_V,_Cause)`, then unmarks the Villain and picks the next one. A THEN
     block runs in order, so the hook always runs first.
   - `ARCANA_Aspect_Strength` drops its `Died` rule and answers the hook when `_Cause == "DIED"`, at Tier I. It
     writes `DB_ARCANA_Lionheart_HideWorn` and applies `LIONHEART_WEAR_THE_HIDE`.
   - `check_osiris`; the Owner compiles the Story.
   - QA L3.2/L3.3: kill the Villain with an attack that spends no Courage (*Lion's Claw* or a plain weapon
     attack), and check that Tier I is awake first.
3. **N4. Turn the Blow: the Lionheart pushes.** `UseSpell(OBSERVER_SOURCE,Target_Arcana_Inner_Spell_TurnTheBlow,…)`:
   the observer (the Lionheart) casts on the source (the attacker). **Probe P19** (L2.4). Plan B: back to `SWAP`
   (it works; only who pushes looks off).
4. **N5. The Lion also reduces thrown weapons.** In `LIONHEART_LION`, `_4` and `_8`, the reduction's condition becomes
   `IsWeaponAttack() or SpellTypeIs(SpellType.Throw)`. That also covers thrown objects; the Villain's bonus damage
   doesn't change. **Probe P20** (L4.2).
5. **N6. Maiden's Grip back to one entry.**
   - Remove the ten variant entries (`Gen_ClawGrip_2…_6`, `ClawGrip_Grip_2…_6`).
   - `ClawGrip_Grip` back to the generator: `Level 0`, the level-conditioned damage, the description that says it
     doubles at 5 and triples at 10, no `TooltipDamageList`.
   - Keep `Sheathing "Sheathed"` (D3), also in the generator.
6. **N7. Strangle states and enforces its minimum.**
   - `RequirementConditions` with the Courage 2–7 check on the caster, so the button greys out at 0–1 (the
     `TargetConditions` stay).
   - A line in the description: "Requires at least 2 Courage." On the base entry and `_4`–`_6`.
7. **N8. D1** applied (B: Strangle's `SpellProperties` adds `ApplyStatus(SELF,LIONHEART_SECOND_EDGE,100,1)`, the
   description says so; QA L5.7 rewritten to match).
8. **Generator first** (OR-5).
   - `gen_lionheart.pl` carries every change.
   - Patch in `55/_wip/Lionheart/arc0042/`, then `stats_add.pl` and `sort_stats.pl`.
   - `check_cards`, `check_castable`, `check_enums`.
   - `cmp_gen.pl`: an entry the generator has and the game lacks now stops the build, not a note.
9. **Docs** (00.08):
   - DECISIONS LH93 (D1, D2, the Lion vs throws, Turn the Blow's caster, the Wear the Hide hook).
   - SPEC_ARC-0009 (P19, P20).
   - 05.02 Lionheart.
10. **QA_ARC-0009.**
    - Replay notes on L1.42, L2.4, L3.2, L3.3, L4.2, L5.4, L5.7, L5.10.
    - Steps fixed for L3.2/L3.3 and L5.7; expected texts for L4.2 and L5.4.
    - Re-sync and republish.
11. **Game:** every write goes under `[fechado] ARC-0042` (OR-11). The Owner reloads the Toolkit (Projectile table
    check first) and compiles the Story.

## Acceptance criteria

- [x] L1.42 passes: a thrown enemy landing next to another knocks it Prone on a failed save.
- [x] L3.2 and L3.3 pass: at Tier I a dead Villain keeps Courage whole and gives *Wear the Hide*.
- [x] L2.4: the Lionheart is the one who pushes (or plan B written down).
- [x] L4.2: the Lion reduces a thrown weapon's hit too.
- [x] L5.4, L5.7, L5.10 pass with the new texts; Moonstone heals again.
- [x] `check_cards`, `check_castable`, `check_enums`, `check_osiris` OK; Toolkit counts: Projectile +8 (the divider counts), Target −10.
- [x] Docs propagated; `check_propagation` OK.

## Log

- 2026-12-09 — Created (Owner: "resolve the notes on the tests, passed and failed; create a ticket for me to approve").
  Test Guides synced: QA_ARC-0009 72 done, 4 failed (L1.42, L3.2, L3.3, L5.7), 49 left. Causes found (N1–N8); N1 traced
  in git (3121ae5 → fc15b06) and N5 against vanilla `CommonConditions.khn`. Waiting for `[fechado] ARC-0042` and D1–D3.
- 2026-12-09 — Built (Owner: `[fechado] ARC-0042, B`; D2 = 2 and D3 kept, as proposed; decision LH93).
  - Stats: `55/_wip/Lionheart/arc0042/make_patch.pl` builds the patch from the live entries and `gen_lionheart.pl`'s
    output, and stops on an unexpected value. Applied with `stats_add.pl`, then `sort_stats.pl`.
    - 8 new: the six Landings (with the Splinter explosion's `Trajectories`), the `WEAPON SPELLS` divider and Moonstone.
    - 10 removed: the Grip variants.
    - 13 fields set, 2 removed (Grip's `Level`, `TooltipDamageList`); 3 texts (Lion, Grip, Strangle).
    - Counts on both sides: Projectile 49 → 57, Target 384 → 374, Status_BOOST, Passive and Interrupt unchanged.
    - No repeated field; the Toolkit's Projectile table ends with `…Landing_6`, `WEAPON SPELLS` and Moonstone.
  - Story: `PROC_ARCANA_Lionheart_VillainFalling` called by `PROC_ARCANA_Lionheart_Lose` before the unmark; the
    Strength goal's `Died` rule became that hook. `check_osiris`: 0 errors in the two goals (one older comment error in
    `ARCANA_Lionheart_DrawingSteel.txt`, ARC-0040, left out of this ticket's scope).
  - Checks: `check_cards` OK; `check_castable` flags only Moonstone and its divider (Moonstone is spawned by its
    passive, never cast; as before the loss); `check_enums` 3135 values valid.
  - `cmp_gen.pl` moved from the scratchpad into `82_Automation/stats/`: a missing entry fails. Today: 0 missing.
    There are 16 differences, all Toolkit edits that predate this ticket (Shelter's negative `Force`, the Throw's
    `OriginToTarget`, Pounce's animation and text, `AnimationIntentType` on Pounce and Roar).
  - Docs: DECISIONS LH93, DESIGN §6.5 and the Defence row, SPEC (hook order, Turn the Blow, Strangle, Wear the Hide,
    P19–P21), 23.02 `SPL_StrangleTheLion`, 25.01/25.02, 05.02.
  - QA: replay notes on L1.42, L2.4, L3.2, L3.3, L4.2, L5.4, L5.7, L5.10, answer on L5.8 (page and file); steps fixed
    in L3.2, L4.2, L5.4, L5.7, L5.10.
  - Status `in_qa`: the Owner reloads the Toolkit, checks the Projectile table before any save, compiles the Story,
    then replays.
- 2026-12-09 — Owner: the `WEAPON SPELLS` divider doesn't show in the Toolkit's Projectile table. It is in the file, but
  without the `color` attribute every other divider has (67 of 70); `stats_add.pl` wrote new dividers without one. The
  other two without it are also ours (ARC-0009): `LIONHEART STATUS` (Status_BOOST) and `LIONHEART DOWNED STATUS`
  (Status_DOWNED). `stats_add.pl` now gives a new divider `#FF000000`. Fixing the three needs the gate (the Editor
  `.stats` only; the `.txt` carries no color).
- 2026-12-09 — Owner: `[fechado] ARC-0042`. The three dividers got their color in the Editor `.stats` (`WEAPON SPELLS`
  `#FF000000`, its color before the loss; the two Lionheart status dividers `#FFA52A2A`, as `LIONHEART SPELLS`). Object
  counts unchanged; `check_enums` OK. The Owner reloads the Toolkit and checks the three headers before any save.
- 2026-12-09 — Owner: after the reload, WEAPON SPELLS still gone ("coisa sumindo, verificar no backup"). The color was a
  wrong first guess. **Root cause:** the six Landings carry `AreaRadius`/`ExplodeRadius` "1.5" in Integer fields
  (`IntegerTableFieldDefinition`); the Toolkit stops the Projectile table at the first Landing, so the Landings,
  WEAPON SPELLS and Moonstone all vanish. The 12-07 build had the same 12 values: this, not the missing `Trajectories`,
  is what emptied the table's tail at the 12-08 save. `check_enums.pl` now flags a non-integer in an Integer field (it
  finds exactly these 12). Owner: the radius becomes 2 m (`gen_lionheart.pl` updated).
  - The history scan (72 versions of the Toolkit files against today): besides renames and planned removals, only seven
    Veilwalker entries went missing, at the Owner's Toolkit edits of 12-08 (`Arcana_Passive_Doubt`,
    `Arcana_Passive_UnlockFriends`, `WhichOne_4–6`, `MirroredSelf_5`, `MirroredSpell_5`). Owner: deleted on purpose,
    none restored.
  - Pending under the gate: the 12 radius values → 2 in `Projectile.stats` and `Spell_Projectile.txt`. Until then, no
    Toolkit save (it would drop the Landings, WEAPON SPELLS and Moonstone again).
- 2026-12-09 — Owner: `[fechado] ARC-0042`. Backup `94_Safety_Backups/ARC-0042_2026-12-09_radius`; the six Landings'
  `AreaRadius` and `ExplodeRadius` set to 2 on both sides (12 + 12 values). `check_enums` OK, Projectile counts unchanged
  (58 objects, 57 entries). The Owner reloads the Toolkit and checks the table ends with `…Landing_6`, `WEAPON SPELLS`,
  Moonstone before any save.
- 2026-12-09 — Replay synced (121 done, 3 failed, 1 left: L11.5 not played). L2.4 (*Turn the Blow*) now passes.
  Still failing, with causes:
  - **L3.2 / L3.3 *Wear the Hide*: bug.** The earlier cause (two Died rules) was wrong. The Toolkit's osirislog of the
    replay shows `Dying` → `LeftCombat` → `Died` for a killed Villain: StandBeforeTheBeast's `LeftCombat` rule loses the
    Villain first with cause "LEFT", so `PROC_ARCANA_Lionheart_VillainFalling` never sees "DIED" and Courage halves.
    Fix: lose the Villain on `Dying` with "DIED" (the LeftCombat rule then finds no Villain).
  - **L7.3 *The Garland II* vs spells: bug.** Fire Bolt and Witch Bolt not reduced. The passive's
    `IF(HasStatus('LIONHEART_LION_4',context.Source) …)` is the suspect (on damage taken, context.Source is likely the
    attacker). Fix by SPEC P3's plan B on the vanilla `MAG_CHARGED_LIGHTNING` pattern: the passive applies
    `LIONHEART_GARLAND_LION_4/_8` when the Lion status lands and removes it when it goes; the sub-status carries
    `IF(not (IsWeaponAttack() or SpellTypeIs(SpellType.Throw))):DamageReduction(All,Flat,3/4)`, with no entity check,
    like the Lion's weapon reduction that passes.
- 2026-12-09 — Owner's design notes and decisions (AskUserQuestion), to be planned and approved:
  - *Maiden's Palm*: Disarmed 1 turn; a failure also gives 2 turns of Disadvantage on attack rolls and no reactions
    ("close the lion's mouth"); +1 turn with 3 Courage, +1 at slot 6 (replaces the Disarmed turns).
  - *Lion's Fang*: weapon + 8d8 → weapon + 5d8 (6d8 at slot 6).
  - *Lion's Judgement*: 12d8 → 10d8; executes below 20% HP with no HP cap (was 25% and 60 HP);
    `RequirementConditions` on 5 Courage so the button is off below it.
  - *Shelter*: the Owner turned the throw into a pull (`Force(-5)`, behind the Lionheart): the description and the
    generator (still `Force(5)`) follow.
  - New negative passive: the Lionheart's damage to anyone who isn't a Villain is halved (enemies, allies, neutrals;
    with or without a Villain; each Villain of *Many Heads* takes full damage). No vanilla boost halves outgoing damage:
    it needs a target-side status and a probe.
- 2026-12-09 — `[fechado] ARC-0042`: the replay round built (LH94). Backup:
  `90_ARCHIVE/94_Safety_Backups/ARC-0042_2026-12-09_replay/` (stats both sides, progressions, English texts, the goal).
  - Generator first (`gen_lionheart.pl`): *One Beast* (`Arcana_Passive_OneBeast`, `LIONHEART_ONE_BEAST_AURA` 18 m,
    `LIONHEART_ONE_BEAST` with `DamageReduction(All,Half)` unless the owner is a Villain; probe P22), *The Garland II*
    on `LIONHEART_GARLAND_LION_4/_8`, *Palm* + `LIONHEART_CLOSED_JAWS`, Fang 5d8 / 6d8, Judgement 20 % / 10d8 /
    `RequirementConditions`, Shelter's negative `Force` and "Pull" text.
  - Game: `_wip/Lionheart/arc0042b/make_patch.pl` built `arc0042b.patch` from the live entries (stops on any unexpected
    value), applied with `stats_add.pl`, then `sort_stats.pl`. 6 new entries (1 passive, 5 statuses), 4 texts new,
    3 changed. Counts: Passive 129 → 130 (Toolkit 130 → 131), Status_BOOST 428 → 433 (429 → 434), Target unchanged.
    *One Beast* added to both level-1 nodes (`Progressions.lsx` and `.tbl`).
  - Story: `ARCANA_Lionheart_StandBeforeTheBeast.txt` loses a Villain on `Dying` ("DIED"; `Died` stays as a fallback)
    and the choice skips the Villain being replaced (at `Dying` it isn't dead yet). The old ticket comment in
    `ARCANA_Lionheart_DrawingSteel.txt` removed: `check_osiris` 0 errors in 40 goals.
  - Checks: `check_enums` 4072 valid; `check_cards` OK; `check_castable` OK; no repeated field on either side; no
    unresolved text key; `cmp_gen` 0 missing, the same 16 older Toolkit differences.
  - Docs: DECISIONS LH94; DESIGN §6.2, §6.6, §6.8, §7.6 (new), §9, §12.2, §14; 22.05 summary; 25.01 FangPalm,
    LionsJudgement, PounceShelter; 25.02 `FEAT_Lionheart_OneBeast` (new); 23.02 sheets; 21.03; SPEC (Shelter, Garland II,
    Fang/Palm, Judgement, level 1, P22, One Beast section); 05.02.
  - QA: replay notes on L1.35, L3.2, L3.3, L7.3, L10.1, L10.4, L10.5, L10.7, L11.2–L11.4, L11.7, L11.8 (page and file);
    L11.1 answered; new L1.45–L1.48 and L7.8 (*One Beast*). 111 done, 0 failed, 19 left.
  - The Owner compiles the Story, reloads the Toolkit and checks the Passive and Status_BOOST tables before any save,
    then replays.
- 2026-12-09 — **done.** The replay synced from Arcana Test Guides: QA_ARC-0009 130 of 130 done (124 pass, 6 skipped,
  0 failed), so every criterion above passes (L1.42, L2.4, L3.2, L3.3, L4.2, L5.4, L5.7, L5.10 pass). Two notes needed
  no game change: *Wear the Hide* until the next turn starts (the Owner's Toolkit edit, `TickType "StartTurn"`, now in
  `gen_lionheart.pl`) and *Palm* single-target (LH95). Propagated (21.08, 33.03, 32.04 Narrative gate, reviewed lines);
  `sync_data` run; `cmp_gen` 0 missing; `check_propagation` OK. English only; not yet published.
