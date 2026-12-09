---
id: ARC-0041
title: "Lionheart fixes: Maiden's Shelter gives no movement, Lion's Pounce doesn't enter the Lion"
type: bug
epic: EPIC_Rework_Subclasses
subclass: lionheart
status: done
owner: Mod Engineer
implementation: claude
priority: must
value: 4
effort: 1
inputs: [61.02/Lionheart/QA_ARC-0009.md (L1.35, results of 2026-12-09), Owner's report 2026-12-09 (Pounce), 21.04/Lionheart/DESIGN.md §5.2, the game files (read 2026-12-09), vanilla Shared/Gustav Stats (DASH, RestoreResource uses)]
outputs: [game files (Stats, loca), 80/82_Automation/stats/gen_lionheart.pl, 21.04/Lionheart/DECISIONS.md, 55/SPEC_ARC-0009.md, 61.02/Lionheart/QA_ARC-0009.md]
blocked_by: []
sprint: S01
created: 2026-12-09
---

# ARC-0041 · Lionheart fixes: Shelter's movement, Pounce's form

**Goal:** *Maiden's Shelter* gives the Lionheart 9 m of movement they can see and use. Every Lion side puts the
Lionheart in the Lion, and every Maiden side puts them in the Maiden, *Lion's Pounce* included.
**Intent:** the Owner keeps replaying QA_ARC-0009 (ARC-0040's replay) with the forms following the cards, as
`DESIGN.md` §5.2 says: "Playing a card's side puts the Lionheart in that side's form".

## What the playtest found (Owner, 2026-12-09) and the cause

| # | Test | What happened | Cause (game files read 2026-12-09) |
|---|---|---|---|
| G1 | L1.35 FAIL | "The description is right, but the character gains no status or condition that raises Movement by 9 m." | `Target_Arcana_Created_Spell_PounceShelter_Shelter(_2…_6)` uses `RestoreResource(SELF,Movement,9,0)`. `RestoreResource` only refills spent movement up to the maximum. With full movement it gives nothing, and it shows no status. Vanilla only uses it as `RestoreResource(Movement,100%,0)` (refill). Vanilla grants extra movement with a Boost on a status: `DASH` (`ActionResourceMultiplier(Movement,200,0)`, `TickType EndTurn`) and `ActionResource(Movement,N,0)` (Mobile, Longstrider). |
| G2 | Owner's report | "Using Pounce didn't put the character in the Lion; they stayed in the Maiden. Any Lion spell must put you in the Lion, any Maiden spell in the Maiden." | The Lion is entered in two ways: `Arcana_Passive_DrawingSteel` on a weapon attack (`OnAttack`, `IsWeaponAttack()`), and the cards that apply the form themselves. `Projectile_Arcana_Created_Spell_PounceShelter_Pounce(_2…_6)` is a jump (`using Projectile_Jump`), not a weapon attack. Its `SpellProperties` only applies `LIONHEART_POUNCE`, so nothing enters the Lion. |

**Audit of every side** (G2, the Owner's rule):

| Side | How it enters its form today |
|---|---|
| Maiden: Grip, Shelter, Throw, Seal, Palm | Their own `SpellProperties` (`$ENTER_MAIDEN`). OK. |
| Lion: Roar, *Strangle the Lion* | Their own `SpellProperties` (`$ENTER_LION`). OK. |
| Lion: Claw, Rend, Fang, *Lion's Judgement* | Weapon attacks, so *Drawing Steel* catches them. OK. |
| *Infinity* | Applies both forms. OK. |
| **Lion: Pounce** | **None.** This is the gap. |

## Plan (proposals; the Owner approves with `[fechado] ARC-0041`)

1. **G1. Shelter's movement becomes a visible status.**
   - New `LIONHEART_SHELTER_STRIDE` (BOOST):
     - `Boosts "ActionResource(Movement,9,0)"`, `TickType "EndTurn"` (like `DASH`), so it ends at the end of the
       Lionheart's turn.
     - Name and icon of *Maiden's Shelter*. Description "Movement increased by [1]." with `Distance(9)`.
     - `StackId` of its own.
   - The six Shelter entries replace `RestoreResource(SELF,Movement,9,0)` with
     `ApplyStatus(SELF,LIONHEART_SHELTER_STRIDE,100,1)`.
   - Whether a Boost added in the middle of the turn raises the movement left this turn is **probe P18**
     (QA L1.35). Plan B if it doesn't: `ActionResourceMultiplier(Movement,200,0)` (the vanilla Dash).
2. **G2. Pounce enters the Lion.**
   - The six Pounce entries add `$ENTER_LION` (the three rank conditions) to their `SpellProperties`, after
     `ApplyStatus(SELF,LIONHEART_POUNCE…)`.
   - Under *Infinity* the Lion's entry also feeds `DB_ARCANA_Lionheart_LastForm` (ARC-0040, LH91). Nothing more to do.
3. **Generator first** (OR-5): `gen_lionheart.pl` (the Shelter's base entry and variant loop, the Pounce base entry
   and variant loop, the new status). Patch in `55/_wip/Lionheart/arc0041/`, then:
   - `stats_add.pl` and `sort_stats.pl`; count the entries before and after (+1 Status_BOOST).
   - `check_cards` and `check_castable`.
   - `cmp_gen.pl`: no new differences.
   - Loca: the new description handle.
4. **Docs** (00.08):
   - DECISIONS LH92: the Shelter status, and "every side enters its form" stated as the rule.
   - SPEC_ARC-0009: the Shelter and Pounce rows, and P18.
   - 25.01 `SPL_Lionheart_PounceShelter.yaml` if the movement field changes.
5. **QA_ARC-0009** (L1.44 added 2026-12-09):
   - L1.35 gets a replay note.
   - L1.44 covers every side and its form.
   - Re-sync, then republish the test page.
6. **Game:** every write goes under `[fechado] ARC-0041` (OR-11). The Owner reloads the Toolkit. No Osiris change, so
   no Story compile.

## Acceptance criteria

- [x] L1.35 passes: after *Maiden's Shelter* the Lionheart shows the status and can move 9 m more that turn.
- [x] L1.44 passes: *Lion's Pounce* (and every Lion side) puts the Lionheart in the Lion; every Maiden side puts
  them in the Maiden.
- [x] `check_cards`, `check_castable` OK; Toolkit entry counts unchanged except +1 Status_BOOST.
- [x] Docs propagated; `check_propagation` OK.

## Log

- 2026-12-09 — Created (Owner: "L1.35 failed, sync and create a ticket to fix it", plus the Pounce report). Test
  Guides synced: L1.32 and L1.33 pass, L1.35 FAIL. Causes found in the game files (G1, G2) and checked against
  vanilla (`DASH`, the `RestoreResource` uses). Every card side was audited: Pounce is the only side that doesn't
  enter its form.
- 2026-12-09 — Built (Owner: `[fechado] ARC-0041`, the plan as proposed; decision LH92). `55/_wip/Lionheart/arc0041/`
  (`make_patch.pl` builds the patch from the live entries and stops if a value isn't the expected one) applied with
  `stats_add.pl`, then `sort_stats.pl`: 1 new entry (`LIONHEART_SHELTER_STRIDE`), 12 fields (6 Shelter, 6 Pounce),
  1 text; Status_BOOST 427 → 428 on both sides, nothing else changed. `gen_lionheart.pl` carries the same changes;
  its output matches the game except the differences that predate this ticket (the Throw's `_Landing` spells,
  `AnimationIntentType` on Pounce and Roar, the Grip text) and two that look like Toolkit edits after ARC-0040
  (Pounce's `SpellAnimation` empty, its description without "without provoking Opportunity Attacks"): left as they
  are. `check_cards` (only the Veilwalker's Splinter, as before), `check_castable` OK. No Osiris change. Docs:
  DECISIONS LH92, SPEC (P18), 25.01, DESIGN, 05.02; `check_propagation` 0 pending. QA: L1.35 set to replay (also on
  the page), L1.44 waits. Status `in_qa`: the Owner reloads the Toolkit and replays L1.35 and L1.44.
- 2026-12-09 — **Done** (Owner: "fechar"). QA_ARC-0009 synced: L1.35 pass (Shelter pulls and gives 9 m) and L1.44 pass (every side enters its form). The Story compiled at 11:02 with 0 errors; `check_cards`, `check_castable` and `check_enums` OK on 51; `check_propagation`: Lionheart 0 pending.
