---
id: ARC-0040
title: "Lionheart fixes: the first playtest (levels 1-3), lower Rend and Pounce damage, Awakening on the Windborn model"
type: bug
epic: EPIC_Rework_Subclasses
subclass: lionheart
status: done
owner: Mod Engineer
implementation: claude
priority: must
value: 5
effort: 3
inputs: [61.02/Lionheart/QA_ARC-0009.md (results of 2026-12-08), 55/SPEC_ARC-0009.md, 21.04/_SUBCLASS_STANDARD.md §7.1, the game files (read 2026-12-08), vanilla Shared/Gustav Stats (extracted 2026-12-08)]
outputs: [game files (Stats, loca, Osiris), 80/82_Automation/stats/gen_lionheart.pl + 55/_wip/Lionheart/arc0040/, 25.01/SPL_Lionheart_RendThrow.yaml, 25.01/SPL_Lionheart_PounceShelter.yaml, 22.05/Lionheart.md, 21.04/Lionheart/DECISIONS.md, 05.02/Lionheart.md, 55/SPEC_ARC-0009.md, 61.02/Lionheart/QA_ARC-0009.md]
blocked_by: []
sprint: S01
created: 2026-12-08
---

# ARC-0040 · Lionheart fixes: the first playtest, damage, Awakening model

**Goal:** every test of QA_ARC-0009 that failed at levels 1–3 passes after a fix. *Lion's Rend* and the *Pounce* bonus
deal less, mostly early. The Lionheart's Awakening follows the model the Windborn, Veilwalker and Kingmaker use
(`_SUBCLASS_STANDARD` §7.1).
**Intent:** the Owner keeps playing QA_ARC-0009 from level 4 on a Lionheart that works. Damage feels right from level 1.

## What the playtest found (Owner, 2026-12-08) and the cause

Game files read on 2026-12-08. The vanilla Stats were extracted with Divine to compare.

| # | Test | Found | Cause | Fix |
|---|---|---|---|---|
| F1 | L1.32 FAIL | *Lion's Pounce* to a far enemy provoked an opportunity attack from the adjacent one | `Projectile_Arcana_Created_Spell_PounceShelter_Pounce` is a plain `Projectile_Jump` (`IsJump;IgnoreVisionBlock;IsHarmful`), and a jump provokes. The vanilla `Interrupt_AttackOfOpportunity`, which the mod also overrides, skips a mover whose spell carries `SpellFlags.IgnoreAoO` | Add `IgnoreAoO` to the Pounce's `SpellFlags` (the 6 variants inherit it). Plan B, if a jump still provokes: a status in `SG_Ignore_AOO` applied before the leap |
| F2 | L1.39 FAIL | *Maiden's Throw*: "invalid target" on a Wolf (Medium) | Its `TargetConditions` uses `SizeEqualOrSmaller(Size.Large)`, which no vanilla spell uses. Vanilla always writes `TargetSizeEqualOrSmaller(Size.Large)`, so the check refuses every target | `TargetSizeEqualOrSmaller(Size.Large)`, plus vanilla Shove's `CanShoveWeight() and IsMovable()` |
| F3 | L1.35 note | *Maiden's Shelter* can't throw the ally behind you (it would land on the Lionheart) | `Force(5,OriginToEntity)` throws away from the Lionheart. The text says "back" | Text: "throws the ally 5 m away from you". The mechanic stays |
| F4 | L2.1 FAIL | *Unbowed*: Grease's save succeeded, then walking in it knocked the Lion Prone | `Arcana_Passive_TheGarland_I` grants `StatusImmunity(SG_Prone)` and `Tag(CANT_SHOVE_THROW)` inside `IF(HasAnyStatus(LION…))` on a passive. Conditional immunity and tag boosts on a passive are not held reliably | A status `LIONHEART_UNBOWED` (hidden, Boosts `StatusImmunity(SG_Prone);Tag(CANT_SHOVE_THROW)`). Each Lion status applies it in `OnApplyFunctors` when the Lionheart has *The Garland I*. Each Maiden status and the Lion's `OnRemoveFunctors` remove it. The passive keeps `UnlockInterrupt` only |
| F5 | L2.4 FAIL | *Turn the Blow*: the reaction shows, taking it does nothing | `Force(OBSERVER_SOURCE,1.5,…)`: Force takes no target. In an interrupt, vanilla acts on another entity through `UseSpell(SWAP,…)` or a target argument (`ApplyStatus(OBSERVER_SOURCE,…)`) | Plan B, already named in SPEC_ARC-0009: an inner spell `Target_Arcana_Inner_Spell_TurnTheBlow` (no cost, `Force(1.5,OriginToEntity,Aggressive)`). The interrupt calls `UseSpell(SWAP,Target_Arcana_Inner_Spell_TurnTheBlow,true,true,true)`, the vanilla Riposte form |
| F6 | L3.2, L3.3 FAIL | Courage halved when the Villain died; no *Wear the Hide*; "maybe no Tier I either" | Both tests need Tier I first, and Tier I did not wake. The chain reads right: the cards' `_SPEND_N_TECH` → `PROC_ARCANA_Lionheart_Courage_Count` → `PROC_ARCANA_Aspect_Progress` (needs `Arcana_Passive_Aspect_Strength_Awakening` and `_I`, both granted at 3) → goal 3. A card pays only when the Lionheart holds the price (`IF(HasAnyStatus(COURAGE_2…7))`). So 3 Courage may simply not have been spent in that fight. **Unconfirmed** | Probe P17 first: the *Awakening Progress* countdown must drop by 2 each time *Rend* is paid. If it does not drop, add a debug status per step and find the break. Then L3.2 and L3.3 again |
| F7 | L3.8 FAIL | *Infinity* ends and both forms stay until the next attack | `LIONHEART_INFINITY` has no removal effect: each form is applied with duration −1, and only entering the other form removes it. Nothing removes one form when Infinity ends | In `ARCANA_Lionheart_DrawingSteel`: remember the last form entered while Infinity stands. On `StatusRemoved(LIONHEART_INFINITY)`, remove the other form's status (every rank) |
| F8 | check_cards | `ARCANA_Lionheart_LionsJudgement` matches the card by its base name only | `UsingSpellOnTarget(…, "Target_Arcana_Drawn_Spell_LionsJudgement", …)` misses the upcast variants and the PC card copies | Match through `DB_ARCANA_CardFamily(_Spell, "Target_Arcana_Drawn_Spell_LionsJudgement")`, as the other Aspects do |

Skipped by the Owner: L1.11 (PC deck) and L3.4. Not played yet: L2.3, L2.5, levels 4–12.

## Damage (Owner, 2026-12-08: "Lion's Rend too high, mostly early; the Pounce bonus too high")

| Card | Now (master data 25) | Proposed | At slot 1 | At slot 6 |
|---|---|---|---|---|
| *Lion's Rend* | weapon + 2d8, +1d8 per slot level above 1 | weapon + **1d8**, +1d8 per slot level above 1 | 9 → **4.5** | 31.5 → **27** |
| *Lion's Pounce* (next weapon hit) | +2d6, +1d6 per slot level | **+1d6**, +1d6 per slot level | 7 → **3.5** | 24.5 → **21** |

The worked case: level 1, longsword, STR +2, against the Villain in the Lion. Pounce (bonus action) then Rend (action)
on the same target: 1d8+2 + 2d8 + 2d6 + 1d4 (Lion) ≈ **25** today, against a Wolf with 11 HP. The Pounce bonus also
lands on *Rend*, because Rend is a weapon attack. With the proposal it is ≈ **17**: −32 % at level 1, about −10 % at
slot 6. 22.05 had called the Pounce "slightly weak". The Owner's playtest outranks the paper value; the report gets the
new numbers and the reason.

## Awakening on the Windborn model (`_SUBCLASS_STANDARD` §7.1)

| Piece | Now | Target |
|---|---|---|
| Icons | `Spell_Enchantment_Heroism` everywhere | `Action_Mag_SpellSlotRestoration` on the *Awakening* passive, `ASPECT_AWAKENED_STRENGTH` and every `ASPECT_PROGRESS_STRENGTH*`; `_1/_2/_3` on the tier statuses and the tier passives |
| Named tier statuses | none (only the effect statuses `LIONHEART_WEAR_THE_HIDE`, `LIONHEART_TWELFTH_LABOUR`) | Tier I → `LIONHEART_WEAR_THE_HIDE` (it already carries the effect, so it stays visible); Tier II → new hidden `LIONHEART_MANY_HEADS` (describes only: Osiris picks the second Villain); Tier III → `LIONHEART_TWELFTH_LABOUR` (carries the effect) |
| *Awakening* passive | text without LSTags | One `Type="Status"` LSTag per tier to the statuses above, a `Type="Spell"` LSTag to *Infinity*, and the last line about the *Awakening Progress* status |
| Tier statuses `ASPECT_AWAKENED_STRENGTH_I/II/III` | share the tier passives' handles | Their own Description, `Name: effect` per tier, cumulative |
| Tier III name | *Aspect of Courage* (LH32) | **The Twelfth Labour**: each tier is named after its effect, as *Wear the Hide* and *Many Heads* already are. Every place that shows it: the tier status, the tier passive, `gen_awakening_progress.pl` (`%A`, its test), the Awakening text, `21.03`, `DECISIONS` |
| Tier passives | hidden; progression 3 / 7 / 12 | unchanged |

## Plan

1. **Owner's answers:** the Rend and Pounce numbers, the Tier III name, and the inner spell id for F5. Then record
   them as LH87+ in `DECISIONS.md`.
2. **Stats** (generator first, OR-5). Change `gen_lionheart.pl` for F1, F2, F4, F5 and the damage, and add a patch in
   `55/_wip/Lionheart/arc0040/` for the Awakening (icons, the named status, the LSTags, the texts and the Tier III
   name). Run `--list`, then `stats_add.pl` into the game, `gen_upcast_variants.pl --apply`, `check_cards`,
   `check_castable`, and `sort_stats.pl`. Count entries before and after (the Toolkit truncates on a bad entry).
3. **Loca:** the new and changed English handles (versions bumped). The 14 other languages follow with the Lionheart's
   translation, not here.
4. **Osiris** (F7, F8): `ARCANA_Lionheart_DrawingSteel`, `ARCANA_Lionheart_LionsJudgement`; `check_osiris.pl` OK. The
   Owner compiles.
5. **Docs** (00.08): 25.01 (Rend, Pounce), 22.05 (the new values and why), SPEC_ARC-0009, 05.02/Lionheart.md,
   21.03, and the UUID registry for any new UUID. Then `sync_data`.
6. **QA_ARC-0009:** set L1.32, L1.39, L2.1, L2.4, L3.2, L3.3 and L3.8 to replay, with the note "Replay: ARC-0040"
   and the old result. Change L1.35's text. Add probe P17 (Courage spent → countdown). Re-sync and republish the test
   page.
7. **Game:** every write goes under `[fechado] ARC-0040` (OR-11). The Owner reloads the Toolkit and compiles the Story.

## Acceptance criteria

- [x] F1–F8 fixed in the game files; the replayed tests pass on Arcana Test Guides
- [x] Rend and Pounce at the values the Owner approves, in the game, 25.01 and 22.05
- [x] The Awakening matches §7.1: icons, named statuses, LSTags, the tier texts, the Tier III name
- [x] `check_cards`, `check_castable`, `check_osiris` OK; Story compiles with 0 errors; Toolkit entry counts unchanged except for the new entries
- [x] Docs propagated; `check_propagation` OK

## Log

- 2026-12-08 — Created (Owner: "create a ticket to fix everything and other possible bugs of the subclass"). Test
  Guides synced: QA_ARC-0009 has 47 done, 7 failed, 69 left. Causes found in the game files (F1–F8), with vanilla
  Stats extracted to check them. F6 is not confirmed yet (probe P17).
- 2026-12-09 — Built (Owner: `[fechado] ARC-0040`; the proposals approved: Rend 1d8, Pounce 1d6, Tier III
  *The Twelfth Labour*, `Target_Arcana_Inner_Spell_TurnTheBlow`; decisions LH87–LH91). `55/_wip/Lionheart/arc0040/`
  (`make_patch.pl` builds the patch from the live entries and stops if a value isn't the expected one) applied with
  `stats_add.pl`, then `sort_stats.pl`: 3 new entries (the inner spell, `LIONHEART_UNBOWED`, `LIONHEART_MANY_HEADS`),
  61 fields, 26 texts; entry counts +1 Spell_Target and +2 Status_BOOST on both sides, nothing lost. F1–F5 in Stats,
  F7 and F8 in Osiris (`ARCANA_Lionheart_DrawingSteel`, `_LionsJudgement`); F6 waits for probe P17 (QA L3.13).
  `gen_lionheart.pl` and `gen_awakening_progress.pl` (+ its test, 50/50) carry the same changes; the generator's output
  matches the game except 9 differences that predate this ticket (the Throw's landing spells `_Landing`, LH86, are
  not in the game; `AnimationIntentType` on Pounce and Roar; the Grip text). `check_cards`, `check_castable`,
  `check_osiris` (40 goals, 0 errors) OK; the one `check_cards` problem left is the Veilwalker's Splinter. Docs:
  DECISIONS, 25.01, 22.05, SPEC (P17 added), DESIGN, 21.03, 05.02, 23.02, 33.03; `check_propagation` 0 pending for the
  Lionheart. QA_ARC-0009: replay notes on 13 tests (the old result kept as "Before", also on the page), dice updated,
  L3.13 added. Status `in_qa`: the Owner reloads the Toolkit, compiles the Story and replays.
- 2026-12-09 — Replay: L1.32 and L1.33 pass. L1.35 FAIL: the text is right, but Shelter gives no movement (`RestoreResource` only refills up to the maximum). That bug and the Pounce form report go to ARC-0041.
- 2026-12-09 — Fix (Owner: `[fechado] ARC-0040`): `Target_Arcana_Inner_Spell_TurnTheBlow` had `HitAnimationType "PhysicalDirect"`, which is not a value of `Editor/Config/Stats/Enumerations.xml`. The Toolkit stopped reading the Target table at the entry before it (row 324), so *Maiden's Shelter* and every later entry were missing from the Toolkit (the game loaded them). Changed to `PhysicalDamage` (vanilla Shove) in the `.txt` and the `.stats`, the generator and the patches; Target still 374 entries on both sides; every enum value in the mod checked against `Enumerations.xml`: 0 invalid. The Owner must not save the Toolkit before reloading it.
- 2026-12-09 — **Done** (Owner: "fechar"). Every replay of QA_ARC-0009 passes (synced, the file `done`, 130/130): F1 L1.32, F2 L1.39, F3 L1.35 (text), F4 L2.1, F5 L2.4, F6 L3.13 (probe P17) with L3.2 and L3.3, F7 L3.8, F8 L11.1, L11.2, L11.6 (Lion's Judgement's goal answers the card); L1.33 the Pounce bonus. The Story compiled at 11:02 (`log.txt` 0 error(s), 0 warning(s)); now on 51: `check_osiris` 40 goals 0/0, `check_cards` OK, `check_castable` on both patches OK, `check_enums` 4072 values valid. Entry counts were checked at each apply (log above). Docs were propagated by ARC-0009 and ARC-0042 (`check_propagation`: Lionheart 0 pending). The Owner's L3.2 edit (Wear the Hide until the next turn starts) is LH95.
