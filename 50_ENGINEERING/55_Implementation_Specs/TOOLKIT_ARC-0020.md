---
id: TOOLKIT_ARC-0020
ticket: ARC-0020
spec: SPEC_ARC-0020
status: ready
derived_from: [25.01/SPL_Deceiver_Splinter.yaml, 25.01/SPL_Deceiver_SplinterOnCommand.yaml, 25.01/SPL_Deceiver_GrandDeception.yaml, 25.01/SPL_Deceiver_SeedOfDoubt.yaml, 25.01/SPL_Deceiver_BindingFalsehood.yaml, 25.01/SPL_Deceiver_Veilstep.yaml, 25.01/SPL_Deceiver_Friends.yaml, 25.01/SPL_Deceiver_MirroredSpell.yaml, 25.01/SPL_Deceiver_TwiceTold.yaml, 25.01/SPL_Deceiver_MirroredSelf.yaml, 25.02/FEAT_Deceiver_TheVeil.yaml]
generated_at: 2026-11-25
author: Mod Engineer
---

# TOOLKIT_ARC-0020 · The Veilwalker — what the rework changes (DV19–DV35)

> **What this file is.** What to type in the BG3 Toolkit to turn the Veilwalker (internal name *Deceiver*) that is in the
> game today — the Veil build of 2026-10-07 with the stage-1 names — into the design of `21.04/Deceiver/DESIGN.md`
> (DV1–DV35). **Only what changes** (the Owner's choice, 2026-11-25): 3 new Stats entries, 6 changed ones, 7 lists,
> 9 progression rows and one goal. Everything else of the Veil build stays as it is and is tested in `QA_ARC-0020`.
> One file, in the order to type it, **feature by feature** (OR-5): §0 is the checklist top to bottom; each feature is
> complete in its part of §3; what each level grants is written once, in the lists and the progression (§2). The tests,
> level by level, are in `61.02/Deceiver/QA_ARC-0020.md`.
>
> **Ids follow the in-game names** (DV37, ARC-0036, renamed in place after this kit was typed): `…_SeedOfDoubt`,
> `…_Eidolon`, `…_Veilstep`, `…_BindingFalsehood`, `Target_Arcana_Created_Gen_TwiceTold`, `Shout_Arcana_Inner_Spell_Double_Splinter`,
> `…_MirroredSelf`; the Doubles' spells are `<Type>_Arcana_Double_X`.
>
> **Not in this file — Mirrored Self from a Double (DV25).** Its engine support is unknown (probe B4 of the SPEC). It
> stays as it is today (one more target) and moves to level 10 with the map; the probe and its build come after this
> playtest (SPEC_ARC-0020 §Deferred).
>
> **Retired, not deleted (OR-10, OR-60):** `Arcana_Passive_Telepathy` (DV26), `Arcana_Passive_Doubt` (DV19) and
> `Arcana_Passive_Aspect_HighPriestess_Awakened_III_Damage` (DV21) leave the progression and the Tier III status; their entries
> stay in the Stats files and go to the archive when the ticket closes.

---

## Rules for whoever writes this file

Keep this section in every guide; it is how the Owner reads the rest (full text: `55/_TEMPLATE_TOOLKIT_GUIDE.md`).

1. **Derived view (ADR-0005, ADR-0008).** Numbers live in `25_Master_Data`; the origin of every number is listed under
   its block. Never edit a number here by hand.
2. **Order.** §0 is the checklist in the order the work has to happen; the step number appears in each entry's title.
   Feature-complete, never level by level (OR-5); what each level grants is written once, in §2.
3. **Stats Editor blocks.** One column per entry, rows in the Toolkit's field order, only the fields to fill, confirm or
   clear. **A cell holds only what is pasted** (`—` = leave empty). Spell `Name` without the type prefix; `Using` without
   it too.
4. **New entries** list, under the block, **From the parent** / **Ours** / **Clears the parent**.
5. **Changed entries:** only what changes, as `before → after`.
6. **Icons are suggestions.**
7. **UUIDs:** the Toolkit makes them; `UUID: ________` marks a slot to fill.
8. **Text:** a new `DisplayName` / `Description` / `ExtraDescription` is a new handle with that English text; a changed
   text of an existing handle says *(existing handle hXXXX — edit its text)*. `[n]` reads `DescriptionParams` (or
   `ExtraDescriptionParams` in an `ExtraDescription`).
9. **Generated families — do not type** (§3, *Generated and PC edition*).
10. **Osiris:** each goal is one copy-paste block.
11. **Exact names (OR-59).**
12. **Look fields** (Spell Animation, the `…Effect` fields, Trajectories): copy them from the parent in the Toolkit, then
    remove `Using`; they have no row.

---

## 0 · Order of work

| # | Feature | Area | File | Entry | Action | Needs | ☐ |
|---|---|---|---|---|---|---|---|
| 01 | A · Splinter on Command | Stats Editor | StatusData / Status_BOOST | `SPLINTER_COMMAND_TECH` | new | — | ☐ |
| 02 | A · Splinter on Command | Stats Editor | SpellData / Target | `Target_Arcana_Drawn_Spell_SplinterOnCommand` | new | 01 | ☐ |
| 03 | B · Tier III, the lie explodes | Stats Editor | SpellData / Projectile | `Projectile_Arcana_Inner_Spell_Splinter_Explosion` | new | — | ☐ |
| 04 | B · Tier III, the lie explodes | Stats Editor | SpellData / Shout | `Shout_Arcana_Inner_Spell_Double_Splinter` | change | — | ☐ |
| 05 | B · Tier III, the lie explodes | Stats Editor | Stats / Passive | `Arcana_Passive_Aspect_HighPriestess_Awakened_III`, `Arcana_Passive_Aspect_HighPriestess_III` | change (2) | — | ☐ |
| 06 | B · Tier III, the lie explodes | Stats Editor | StatusData / Status_BOOST | `ASPECT_AWAKENED_HIGHPRIESTESS_III` | change | 05 | ☐ |
| 07 | C · Grand Deception reads the Veil | Stats Editor | SpellData / Shout | `Shout_Arcana_Drawn_Spell_GrandDeception` | change | — | ☐ |
| 08 | D · The Veil (cap 4 at level 8) | Stats Editor | Stats / Passive | `Arcana_Passive_TheVeil` | change (text) | — | ☐ |
| 09 | E · The map | UUID Object Editor | Lists / SpellLists | `Deceiver Level 1` | change | — | ☐ |
| 10 | E · The map | UUID Object Editor | Lists / SpellLists | `Deceiver Level 2` | new | — | ☐ |
| 11 | E · The map | UUID Object Editor | Lists / SpellLists | `Deceiver Level 3` | change | — | ☐ |
| 12 | E · The map | UUID Object Editor | Lists / SpellLists | `Deceiver Level 4` | new | 02 | ☐ |
| 13 | E · The map | UUID Object Editor | Lists / SpellLists | `Deceiver Level 5` | change | — | ☐ |
| 14 | E · The map | UUID Object Editor | Lists / SpellLists | `Deceiver Level 7` → `Deceiver Level 6` | change | — | ☐ |
| 15 | E · The map | UUID Object Editor | Lists / SpellLists | `Deceiver Level 12` → `Deceiver Level 10` | change (name) | — | ☐ |
| 16 | E · The map | UUID Object Editor | Progressions / Progressions | `Deceiver` level 1 (two rows) | change | — | ☐ |
| 17 | E · The map | UUID Object Editor | Progressions / Progressions | `Deceiver` level 2 | change | 10 | ☐ |
| 18 | E · The map | UUID Object Editor | Progressions / Progressions | `Deceiver` level 4 | change | 12 | ☐ |
| 19 | E · The map | UUID Object Editor | Progressions / Progressions | `Deceiver` levels 6 and 7 | change | 14 | ☐ |
| 20 | E · The map | UUID Object Editor | Progressions / Progressions | `Deceiver` levels 7 and 8 (the cap) | change | — | ☐ |
| 21 | E · The map | UUID Object Editor | Progressions / Progressions | `Deceiver` levels 10 and 12 | change | 15 | ☐ |
| 22 | F · The goals | Stories | Goals | the Veilwalker goals, one per feature (DV36) | done by Claude — compile only | 01, 03 | ☐ |
| 23 | — | Generated and PC edition | `ARCANA_CardFamilies`, `CardDB.lua` | Splinter on Command | Claude, after you save | 02 | ☐ |

---

## 1 · Stories (Osiris)

### 22 · The Veilwalker's goals — done by Claude (DV36), nothing to paste

At the Owner's request (2026-11-25, `[fechado] ARC-0020`) Claude wrote the Osiris side: the rules of this build and the
old Veilwalker goals, **one goal per feature** (the Kingmaker's pattern), *HighPriestess* instead of *Empress* in Osiris.
In the game now (`Mods/AspectClass_…/Story/RawFiles/Goals/`):

| Goal | What it holds |
|---|---|
| `ARCANA_Deceiver_TheVeil` | The Doubles: registry, cap, AC layers, form and kit, who destroyed one, the purge, cleanup |
| `ARCANA_Deceiver_Doubt` | The Doubt counter and Deluded |
| `ARCANA_Deceiver_Splinter` | A Double that Splinters is gone a moment later, blameless |
| `ARCANA_Deceiver_SplinterOnCommand` | Feature A: the marked Double Splinters at once |
| `ARCANA_Deceiver_GrandDeception` | Feature C: one Doubt per Double within 3 m before the cast |
| `ARCANA_Deceiver_SeedOfDoubt` | The Seed in her name and the Doubt of its burst |
| `ARCANA_Deceiver_Veilstep` · `ARCANA_Deceiver_TwiceTold` | Veilstep's Double and Withdraw; Twice-Told: Veilstep's |
| `ARCANA_Deceiver_MirroredSpell` · `ARCANA_Deceiver_Faceless` | Mirrored Spell; Faceless: Copy |
| `ARCANA_Aspect_HighPriestess` | The Awakening; The Veil Lifts; Two Pillars; Feature B (the Tier III bursts); Which One? |

Retired from the game (archived in `90_ARCHIVE/93_Old_Versions/2026-11-25_ARC-0020_Deceiver_goals_split/`):
`ARCANA_Aspect_Empress`, `ARCANA_Deceiver_Doubles`, `_Sigil`, `_Withdraw`, `_MimicWithdraw`, `_FacelessCopy`. Every old rule
is in the new goals (checked rule by rule); the only new rules are this build's. **Your part:** open the Story Editor,
**compile**, and read `Mods/AspectClass_…/Story/log.txt` — it must end with `0 error(s)`.

---

## 2 · UUID Object Editor

What each level grants, written once (DESIGN §9.1, DV35). Lists are reused where they can be: `Deceiver Level 7` becomes
the level-6 list and `Deceiver Level 12` the level-10 list, so only two lists are new.

| Level | Passives (PassivesAdded) | Spells (list) |
|---|---|---|
| 1 | The Veil | Malicious Whispers · Eidolon · Friends |
| 2 | — | Seed of Doubt · Faceless |
| 3 | Veiled · Awakening (unchanged) | Veiled Prison |
| 4 | — | Splinter on Command |
| 5 | Two Truths (unchanged) | Binding Falsehood |
| 6 | — | Veilstep · Twice-Told |
| 7 | Two Pillars | — |
| 8 | cap 4 | — |
| 9 | unchanged | unchanged |
| 10 | — | Mirrored Self · Mirrored Spell |
| 11 | — | unchanged |
| 12 | Aspect of Doubt · cap 5 (unchanged) | — |

### 09 · CHANGED · Lists / SpellLists · `Deceiver Level 1` (`507f2c2a-ccdd-44f0-bf45-ca3676e1a03f`)

| Field | Before | After |
|---|---|---|
| Spells | `Projectile_Arcana_Drawn_Spell_SeedOfDoubt;Shout_Arcana_Util_Group_Faceless;Target_Arcana_Drawn_Spell_MaliciousWhispers;Target_Arcana_Drawn_Spell_Eidolon;Target_Arcana_Util_Spell_Friends` | `Target_Arcana_Drawn_Spell_MaliciousWhispers;Target_Arcana_Drawn_Spell_Eidolon;Target_Arcana_Util_Spell_Friends` |

### 10 · NEW · Lists / SpellLists · `Deceiver Level 2`

| Field | Value |
|---|---|
| Name | `Deceiver Level 2` |
| Spells | `Projectile_Arcana_Drawn_Spell_SeedOfDoubt;Shout_Arcana_Util_Group_Faceless` |

UUID: ________ (used in step 17)

### 11 · CHANGED · Lists / SpellLists · `Deceiver Level 3` (`f5216d9b-4fed-49f0-b1ea-8a5e2b831b59`)

| Field | Before | After |
|---|---|---|
| Spells | `Target_Arcana_Drawn_Spell_BindingFalsehood;Target_Arcana_Drawn_Spell_VeiledPrison` | `Target_Arcana_Drawn_Spell_VeiledPrison` |

### 12 · NEW · Lists / SpellLists · `Deceiver Level 4`

| Field | Value |
|---|---|
| Name | `Deceiver Level 4` |
| Spells | `Target_Arcana_Drawn_Spell_SplinterOnCommand` |

UUID: ________ (used in step 18)

### 13 · CHANGED · Lists / SpellLists · `Deceiver Level 5` (`9aac7d55-57b7-4942-afb4-1751e506b172`)

| Field | Before | After |
|---|---|---|
| Spells | `Target_Arcana_Drawn_Spell_Veilstep` | `Target_Arcana_Drawn_Spell_BindingFalsehood` |

### 14 · CHANGED · Lists / SpellLists · `Deceiver Level 7` → `Deceiver Level 6` (`8163075e-1c66-4173-a15c-2c78a9524021`)

| Field | Before | After |
|---|---|---|
| Name | `Deceiver Level 7` | `Deceiver Level 6` |
| Spells | `Target_Arcana_Created_Gen_TwiceTold` | `Target_Arcana_Drawn_Spell_Veilstep;Target_Arcana_Created_Gen_TwiceTold` |

### 15 · CHANGED · Lists / SpellLists · `Deceiver Level 12` → `Deceiver Level 10` (`292cab8b-27ad-467c-9a99-2f0b7bddd406`)

| Field | Before | After |
|---|---|---|
| Name | `Deceiver Level 12` | `Deceiver Level 10` |

(Spells unchanged: `Shout_Arcana_Drawn_Passive_MirroredSelf;Shout_Arcana_Drawn_Passive_MirroredSpell`.)

### 16 · CHANGED · Progressions / Progressions · `Deceiver` level 1 — both rows

Table `8fe1f693-d8ff-4b02-a655-efd4acbc04cb`. Two rows at level 1: the class row (`7df73cfc-f7f2-44f5-b017-c5d0c85e333d`,
IsMulticlass false) and the multiclass row (`0c560a79-48fa-4510-897f-081b7be96c1c`, IsMulticlass true). The same change in
both:

| Field | Before | After |
|---|---|---|
| PassivesAdded | `Arcana_Passive_Telepathy;Arcana_Passive_TheVeil;Arcana_Passive_Doubt` | `Arcana_Passive_TheVeil` |

(Selectors unchanged: they keep `AddSpells(507f2c2a-…)`, the list of step 09.)

### 17 · CHANGED · Progressions / Progressions · `Deceiver` level 2 (`60599c85-c668-4f83-bdd5-3a4360e6812e`)

| Field | Before | After |
|---|---|---|
| Selectors | — | `AddSpells(<UUID from 10>,,,,AlwaysPrepared)` |

### 18 · CHANGED · Progressions / Progressions · `Deceiver` level 4 (`4d97ac51-3722-46ce-8320-167c9bf8bdb1`)

| Field | Before | After |
|---|---|---|
| Selectors | — | `AddSpells(<UUID from 12>,,,,AlwaysPrepared)` |

### 19 · CHANGED · Progressions / Progressions · `Deceiver` levels 6 and 7 (the level-6 list)

| Row | Field | Before | After |
|---|---|---|---|
| Level 6 (`cdee39e4-6ef1-4fca-8a34-9b9271b6751c`) | Selectors | — | `AddSpells(8163075e-1c66-4173-a15c-2c78a9524021,,,,AlwaysPrepared)` |
| Level 7 (`d355f68d-767d-42ed-81c6-b7c63e01d7f8`) | Selectors | `AddSpells(8163075e-1c66-4173-a15c-2c78a9524021,,,,AlwaysPrepared)` | — |

### 20 · CHANGED · Progressions / Progressions · `Deceiver` levels 7 and 8 (cap 4)

| Row | Field | Before | After |
|---|---|---|---|
| Level 7 (`d355f68d-767d-42ed-81c6-b7c63e01d7f8`) | PassivesAdded | `Arcana_Passive_Aspect_HighPriestess_II;Arcana_Passive_VeilCap4` | `Arcana_Passive_Aspect_HighPriestess_II` |
| Level 8 (`b4abe228-1b61-4f53-872d-e294d4bc9925`) | PassivesAdded | — | `Arcana_Passive_VeilCap4` |

Level 8 is a feat level: leave its `AllowImprovement` as it is.

### 21 · CHANGED · Progressions / Progressions · `Deceiver` levels 10 and 12 (the level-10 list)

| Row | Field | Before | After |
|---|---|---|---|
| Level 10 (`f513be4f-254e-48ed-819c-9ee215eac88d`) | Selectors | — | `AddSpells(292cab8b-27ad-467c-9a99-2f0b7bddd406,,,,AlwaysPrepared)` |
| Level 12 (`dd366005-9385-440c-9515-5363933908c8`) | Selectors | `AddSpells(292cab8b-27ad-467c-9a99-2f0b7bddd406,,,,AlwaysPrepared)` | — |

(Level 12 keeps `PassivesAdded` `Arcana_Passive_Aspect_HighPriestess_III;Arcana_Passive_VeilCap5`.)

---

## 3 · Stats Editor

> **Every cell is exactly what you paste** (double-click it in the preview, copy, paste into the Toolkit) · `—` = leave
> the field empty · `DisplayName` / `Description` / `ExtraDescription` cells are new localisation handles unless they say
> *existing handle*. **Notes** under each block: **From the parent** = the `Using` parent already has exactly this value —
> confirm it, and type it when `Using` is removed · **Ours** = our value · **Clears the parent** = the cell is `—` but the
> parent has a value: clear it while `Using` is set. Spell names and `Using` are written without the type prefix.

### Feature A · Splinter on Command (DV24, DV31, DV32, DV34, DV35 — level 4)

A deck card of level 0 (no slot, no upcast variants), a Bonus Action, 18 m. It only marks one of her Doubles; the goal
(step 22) makes that Double cast its own Splinter at once.

#### 01 · NEW · StatusData / Status_BOOST · `SPLINTER_COMMAND_TECH`

| Field | `SPLINTER_COMMAND_TECH` |
|---|---|
| Name | `SPLINTER_COMMAND_TECH` |
| DisplayName | `Splinter on Command Tech` |
| StackId | `SPLINTER_COMMAND_TECH` |
| StackType | `Overwrite` |
| StatusPropertyFlags | `DisableOverhead;DisableCombatlog;DisablePortraitIndicator` |

Notes: hidden technical status (the `_TECH` pattern of `DOUBT_ADD_TECH`, `GRAND_DECEPTION_TECH`). Duration comes from the
spell (`100,0`: applied and read at once by the goal).

#### 02 · NEW · SpellData / Target · `Target_Arcana_Drawn_Spell_SplinterOnCommand`

| Field | `Target_Arcana_Drawn_Spell_SplinterOnCommand` |
|---|---|
| Name | `Arcana_Drawn_Spell_SplinterOnCommand` |
| Using | `Arcana_Drawn_Spell_MaliciousWhispers` |
| Level | `0` |
| SpellSchool | `Illusion` |
| SpellProperties | `ApplyStatus(SPLINTER_COMMAND_TECH,100,0)` |
| TargetRadius | `18` |
| SpellRoll | — |
| SpellSuccess | — |
| SpellFail | — |
| TargetConditions | `HasStatus('DOUBLE_OF_THE_VEIL') and not Dead() and not HasPassive('ARCANA_IS_CARD', context.Source)` |
| AmountOfTargets | `1` |
| Icon | `Spell_Evocation_Shatter` |
| DisplayName | `Splinter on Command` |
| Description | `Command one of your Doubles to <LSTag Type="Spell" Tooltip="Shout_Arcana_Inner_Spell_Double_Splinter">Splinter</LSTag> at once.` |
| ExtraDescription | `The Double bursts where it stands, without spending its own turn.` |
| TooltipDamageList | — |
| TooltipAttackSave | — |
| TooltipStatusApply | — |
| PrepareSound | `Vocal_Component_PrepareViciousMockery` |
| CastSound | `Spell_Cast_Damage_Psychic_ViciousMockery_L1to3` |
| TargetSound | `Spell_Impact_Damage_Psychic_ViciousMockery_L1to3` |
| VocalComponentSound | `Vocal_Component_ViciousMockery` |
| CastTextEvent | `Cast` |
| CycleConditions | — |
| UseCosts | `BonusActionPoint:1` |
| Intent | `Utility` |
| Spell Style Group | `Class` |
| SpellFlags | `IsSpell;HasVerbalComponent` |
| HitAnimationType | — |
| DamageType | — |
| Sheathing | `Sheathed` |

Notes (`Using` = `Target_Arcana_Drawn_Spell_MaliciousWhispers`, the Veilwalker's own cantrip card; search
`Arcana_Drawn_Spell_MaliciousWhispers` in the picker):
- **Copy from the parent in the Toolkit, then remove `Using`:** Spell Animation, PrepareEffect, CastEffect, TargetEffect,
  BeamEffect.
- **From the parent:** Level, TargetRadius, AmountOfTargets, PrepareSound, CastSound, TargetSound, VocalComponentSound,
  CastTextEvent, Spell Style Group, Sheathing.
- **Ours:** SpellSchool (parent `Enchantment`), SpellProperties, TargetConditions (the parent targets any creature; ours
  only a Double, with the card marker), Icon (suggestion; parent `Spell_Enchantment_DissonantWhispers`), DisplayName,
  Description, ExtraDescription, UseCosts (parent `ActionPoint:1;`), Intent (parent `Damage`), SpellFlags (parent
  `IsSpell;HasVerbalComponent;IsHarmful` — it is not harmful: it targets her own Double).
- **Clears the parent:** SpellRoll (the Wisdom save), SpellSuccess (the whispers' damage and statuses), SpellFail,
  TooltipDamageList, TooltipAttackSave, TooltipStatusApply, CycleConditions (`Enemy() and not Dead()`), HitAnimationType
  (`MagicalDamage_Psychic`), DamageType (`Psychic`).
- `MemoryCost`: the parent's `1` stays and does no harm (cards are always prepared).
- On PC its Thread cost (1) goes in `CardDB.lua` — step 23, Claude.

Numbers: `18` (TargetRadius) = `SPL_Deceiver_SplinterOnCommand#range_next`; `0` (Level, no slot) =
`SPL_Deceiver_SplinterOnCommand#cost_next`; 1 Thread on PC = `SPL_Deceiver_SplinterOnCommand#threads_next`.

### Feature B · Tier III, the lie explodes (DV21 — level 12)

From Tier III every Splinter is one burst of 4 m made by the goal with `Projectile_Arcana_Inner_Spell_Splinter_Explosion` (the vanilla Death
Burst pattern), and a Double an enemy destroys bursts by itself. At Tier III the Splinter shout itself deals nothing, so a
Splinter is never two bursts. The Charisma bonus and Charisma to damage leave the tier.

#### 03 · NEW · SpellData / Projectile · `Projectile_Arcana_Inner_Spell_Splinter_Explosion`

| Field | `Projectile_Arcana_Inner_Spell_Splinter_Explosion` |
|---|---|
| Name | `Arcana_Inner_Spell_Splinter_Explosion` |
| Using | `Arcana_Inner_Spell_Veilstep_Explosion` |
| Level | — |
| SpellSchool | `Illusion` |
| SpellProperties | `DealDamage(1d6,Psychic,Magical);ApplyStatus(DOUBT_ADD_TECH,100,0)` |
| AreaRadius | `4` |
| ExplodeRadius | `4` |
| TargetConditions | `Enemy() and Character() and not Dead()` |
| ProjectileCount | `1` |
| Icon | `Spell_Evocation_Shatter` |
| DisplayName | *existing handle `h122c76dbgdcf9g6f07gcc55gacfcd3a5e30b` ("Splinter")* |
| Intent | `Damage` |
| SpellFlags | `IsHarmful;IsSpell` |
| DamageType | `Psychic` |

Notes (`Using` = `Projectile_Arcana_Inner_Spell_Veilstep_Explosion`, Veilstep's own landing burst, proven in the game; search
`Arcana_Inner_Spell_Veilstep_Explosion`):
- **Copy from the parent in the Toolkit, then remove `Using`:** Trajectories, Spell Animation.
- **From the parent:** ProjectileCount, Intent, SpellFlags.
- **Ours:** SpellSchool (parent `Evocation`), SpellProperties (parent `DealDamage(3d8,Force,Magical);`), AreaRadius and
  ExplodeRadius (parent `3`), TargetConditions (parent `not Dead() and Character() and not Ally() and not HasPassive('ARCANA_IS_SPELL', context.Source)`
  — ours drops the Arcana marker, like today's Splinter, so a burst never bursts a Seed), Icon (suggestion; parent
  `PassiveFeature_Generic_Explosion`), DisplayName (the Splinter's own name, so the combat log reads "Splinter"),
  DamageType (parent `Force`).
- **Clears the parent:** Level (parent `3`).
- The goal casts it with `CreateExplosionAtPosition(…, "Projectile_Arcana_Inner_Spell_Splinter_Explosion", 1, <her>)`: she is the caster, so
  the damage and the Doubt are hers (probe B2 in the QA).

Numbers: `1d6` = `SPL_Deceiver_Splinter#damage`; `4` (AreaRadius, ExplodeRadius) = `SPL_Deceiver_Splinter#tier3_radius_next`.

#### 04 · CHANGED · SpellData / Shout · `Shout_Arcana_Inner_Spell_Double_Splinter` (the Splinter)

| Field | Before | After |
|---|---|---|
| SpellProperties | `DealDamage(1d6,Psychic,Magical);ApplyStatus(DOUBT_ADD_TECH,100,0)` | `IF(not HasStatus('ASPECT_AWAKENED_HIGHPRIESTESS_III',GetSummoner(context.Source))):DealDamage(1d6,Psychic,Magical);IF(not HasStatus('ASPECT_AWAKENED_HIGHPRIESTESS_III',GetSummoner(context.Source))):ApplyStatus(DOUBT_ADD_TECH,100,0)` |

Notes: below Tier III nothing changes (3 m, 1d6, Doubt). At Tier III the shout keeps its cost, animation and the
Double's vanishing, but deals nothing: the goal's burst (step 03) does it, 4 m. `GetSummoner(context.Source)` is the
mod's own pattern (the Doubles' `VEIL_LAYER_N` conditions). Probe B6 in the QA.

Numbers: `1d6` = `SPL_Deceiver_Splinter#damage`.

#### 05 · CHANGED · Stats / Passive · `Arcana_Passive_Aspect_HighPriestess_Awakened_III` and `Arcana_Passive_Aspect_HighPriestess_III`

| Entry | Field | Before | After |
|---|---|---|---|
| `Arcana_Passive_Aspect_HighPriestess_Awakened_III` | Boosts | `Ability(Charisma,3);UnlockSpell(Shout_Arcana_Drawn_Reaction_WhichOne);` | `UnlockSpell(Shout_Arcana_Drawn_Reaction_WhichOne);` |
| `Arcana_Passive_Aspect_HighPriestess_III` | Description | *existing handle `hc6233dddg7b75g1f90g74acgcae8cb86d424` — edit its text* | `A Double destroyed by an enemy splinters by itself, and your <LSTag Type="Spell" Tooltip="Shout_Arcana_Inner_Spell_Double_Splinter">Splinters</LSTag> reach [1]. You can use <LSTag Type="Spell" Tooltip="Shout_Arcana_Drawn_Reaction_WhichOne">Ready: Which One?</LSTag> until combat ends.` |
| `Arcana_Passive_Aspect_HighPriestess_III` | DescriptionParams | `3` | `Distance(4)` |

Notes: DV21 — no tier gives an ability bonus. Texts approved (`32.04/ARC-0020_Deceiver.md`, stage 3 addendum).

Numbers: `4` = `SPL_Deceiver_Splinter#tier3_radius_next`.

#### 06 · CHANGED · StatusData / Status_BOOST · `ASPECT_AWAKENED_HIGHPRIESTESS_III`

| Field | Before | After |
|---|---|---|
| Description | *existing handle `hb4946910g6b9agab74g91b3g4fd86b62a6b0` — edit its text* | `Veiled: Enemies with <LSTag Type="Status" Tooltip="DOUBT_1">Doubt</LSTag> have <LSTag Tooltip="Disadvantage">Disadvantage</LSTag> on <LSTag Tooltip="AttackRoll">Attack Rolls</LSTag> against you and your Doubles.<br><br>Two Pillars: Once per turn, when an enemy becomes <LSTag Type="Status" Tooltip="DELUDED">Deluded</LSTag>, the nearest enemy within [1] of it that carries no <LSTag Type="Status" Tooltip="SEED">Seed</LSTag> gains yours.<br><br>Aspect of Doubt: A Double destroyed by an enemy splinters by itself, your <LSTag Type="Spell" Tooltip="Shout_Arcana_Inner_Spell_Double_Splinter">Splinters</LSTag> reach [2], and you can use <LSTag Type="Spell" Tooltip="Shout_Arcana_Drawn_Reaction_WhichOne">Ready: Which One?</LSTag>.` |
| DescriptionParams | `Distance(6);3` | `Distance(6);Distance(4)` |
| Passives | `Arcana_Passive_Aspect_HighPriestess_Awakened_III;Arcana_Passive_Aspect_HighPriestess_Awakened_III_Damage` | `Arcana_Passive_Aspect_HighPriestess_Awakened_III` |

Notes: `Arcana_Passive_Aspect_HighPriestess_Awakened_III_Damage` (Charisma to damage) leaves the status; its entry stays in
`Passive` (retired, archived at the close). Text approved (`32.04`, stage 3 addendum; the Two Pillars line names the Seed).

Numbers: `6` = `FEAT_Deceiver_AspectAwakening#two_pillars_range`; `4` = `SPL_Deceiver_Splinter#tier3_radius_next`.

### Feature C · Grand Deception reads the Veil (DV22 — level 11)

The flat two Doubt leave: each enemy that fails the save gains one Doubt per Double of hers that stood within 3 m of it
before the cast (the goal, step 22). The upcast variant `_6` inherits everything below through `using`.

#### 07 · CHANGED · SpellData / Shout · `Shout_Arcana_Drawn_Spell_GrandDeception`

| Field | Before | After |
|---|---|---|
| Description | *existing handle `h0a59f46dgf3e2g782bg80d5g3ec6a72cd40e` — edit its text* | `Surround yourself with <LSTag Type="Passive" Tooltip="Arcana_Passive_TheVeil">Doubles</LSTag> until you reach your limit. Every nearby enemy that fails to see through the lie gains <LSTag Type="Status" Tooltip="DOUBT_1">Doubt</LSTag> for each of your Doubles already standing beside it.` |
| ExtraDescription | *existing handle `hb38d003bge7a3ge395gaf35gc74d0a5c2b52` — edit its text* | `Summons only the Doubles you are missing: you can keep 4, or 5 from level 12.<br><br>Enemies within [1] that fail a <LSTag Tooltip="SavingThrow">Wisdom Saving Throw</LSTag> gain 1 stack of Doubt for each of your Doubles that stood within [2] of them before the cast. A third stack leaves a creature <LSTag Type="Status" Tooltip="DELUDED">Deluded</LSTag>.` |
| ExtraDescriptionParams | `Distance(9)` | `Distance(9);Distance(3)` |
| TooltipStatusApply | `ApplyStatus(DOUBT_2,100,3)` | `ApplyStatus(DOUBT_1,100,3)` |

Notes: `SpellProperties` (the Summons up to the cap), `SpellRoll`, `SpellSuccess` (`GRAND_DECEPTION_TECH`) stay. Texts
approved (`32.04`, stage 3 addendum).

Numbers: `9` = `SPL_Deceiver_GrandDeception#radius`; `3` = `SPL_Deceiver_GrandDeception#doubles_range_next`; 1 stack per
Double = `#doubt_per_double_next`; 4 / 5 = `FEAT_Deceiver_TheVeil#cap_next`.

### Feature D · The Veil — cap 4 at level 8 (DV35)

#### 08 · CHANGED · Stats / Passive · `Arcana_Passive_TheVeil`

| Field | Before | After |
|---|---|---|
| ExtraDescription | *existing handle `h475554feg85f0g3262gf95agde7fb3d1ed7e` — edit its text* | `An enemy believes a lie when it destroys one of your Doubles, when a Splinter hits it, when your Seed bursts in it and when Malicious Whispers finds your Seed. Each stack of Doubt reduces its Wisdom Saving Throws and its Attack Rolls against you and your Doubles by 1.<br><br>You can keep 3 Doubles at once, 4 from level 8 and 5 from level 12. They vanish when combat ends, after a Long Rest or if you die.` |

Notes: only "level 7" → "level 8" changes (DV35); the rest is today's approved text.

Numbers: 3 / 4 / 5 and their levels = `FEAT_Deceiver_TheVeil#cap_next`; `1` per stack = `STA_Deceiver_Doubt`.

### Generated and PC edition — do not type

| # | What | Built by | When |
|---|---|---|---|
| 23 | `ARCANA_CardFamilies`: the row of `Target_Arcana_Drawn_Spell_SplinterOnCommand` (no upcast variants: level 0) | `82_Automation/stats/gen_upcast_variants.pl --apply`, `sort_stats.pl --apply`, `check_cards.pl` | after you save |
| 23 | The PC deck (`CardDB.lua`): Splinter on Command, 1 Thread | Claude (`_wip/Deceiver/arc0020/lua/`, refreshed against today's Lua) | after you save |

---

## 4 · Localisation summary

| Entry | Field | English text |
|---|---|---|
| `SPLINTER_COMMAND_TECH` | DisplayName (new) | `Splinter on Command Tech` |
| `Target_Arcana_Drawn_Spell_SplinterOnCommand` | DisplayName (new) | `Splinter on Command` |
| `Target_Arcana_Drawn_Spell_SplinterOnCommand` | Description (new) | `Command one of your Doubles to <LSTag Type="Spell" Tooltip="Shout_Arcana_Inner_Spell_Double_Splinter">Splinter</LSTag> at once.` |
| `Target_Arcana_Drawn_Spell_SplinterOnCommand` | ExtraDescription (new) | `The Double bursts where it stands, without spending its own turn.` |
| `Projectile_Arcana_Inner_Spell_Splinter_Explosion` | DisplayName | existing handle `h122c76db…` ("Splinter") — no new text |
| `Arcana_Passive_Aspect_HighPriestess_III` | Description (edit `hc6233ddd…`) | see step 05 |
| `ASPECT_AWAKENED_HIGHPRIESTESS_III` | Description (edit `hb4946910…`) | see step 06 |
| `Shout_Arcana_Drawn_Spell_GrandDeception` | Description (edit `h0a59f46d…`), ExtraDescription (edit `hb38d003b…`) | see step 07 |
| `Arcana_Passive_TheVeil` | ExtraDescription (edit `h475554fe…`) | see step 08 |

The other 14 languages follow in the translation round (as for the Kingmaker and the Windborn).

---

## 5 · After the Toolkit

1. Stats Editor → *File → Reload Stats Files*; Story Editor → compile, read `Story/log.txt` (`0 error(s)`).
2. Save in the Toolkit and close it. Tell me (`[fechado] ARC-0020`): I check every step against this file, run `sync_data`,
   the generators and `CardDB.lua` of step 23, then `check_cards.pl`, and commit (OR-11: I fix only divergences).
3. Play `QA_ARC-0020` level by level (Arcana Test Guides, tab Veilwalker).
4. Tick the steps in section 0.

---

# Part 2 · DV38–DV45 (2026-12-08)

> What to type after the Owner's Toolkit edits of 2026-12-08 (Eidolon summons one Double, Telepathy and *The Veil:
> Double* at level 1 — already in the game, nothing to type for them). Same rules as above; steps continue from 23.
> Ids checked against vanilla `Shared` and `Gustav` (`Status_BOOST`, `Passive`): no clash.
>
> **Applied by Claude, not typed (Owner, 2026-12-08: "faça tudo pra mim").** Steps 24–37: `_wip/Veilwalker/arc0020/part2.patch`
> (`stats_add.pl`); 38–39: `progressions.pl`; 40: `step40/ARCANA_Aspect_HighPriestess.txt`. One run:
> `bash …/arc0020/apply_part2.sh` after `[fechado] ARC-0020` (backup, both copies, loca, `sync_data`). Dry run on a copy
> of 51 on 2026-12-08: +6 statuses, +1 passive, both copies in step; goal `check_osiris` OK. The tables below stay as
> the record of what changes.

## P2.0 · Order of work

| # | Feature | Area | File | Entry | Action | Needs | ☐ |
|---|---|---|---|---|---|---|---|
| 24 | G · Twice-Told: Eidolon | Stats Editor | StatusData / Status_BOOST | `TWICE_TOLD_EIDOLON` | new | — | ☐ |
| 25 | G · Twice-Told: Eidolon | Stats Editor | StatusData / Status_BOOST | `TWICE_TOLD_EIDOLON_AGAIN_TECH` | new | — | ☐ |
| 26 | G · Twice-Told: Eidolon | Stats Editor | Stats / Passive | `Arcana_Passive_TwiceTold_Eidolon` | change | 24, 25 | ☐ |
| 27 | H · Twice-Told Whispers | Stats Editor | StatusData / Status_BOOST | `TWICE_TOLD_WHISPERS` | new | — | ☐ |
| 28 | H · Twice-Told Whispers | Stats Editor | Stats / Passive | `Arcana_Passive_TwiceTold_Whispers` | new | 27 | ☐ |
| 29 | I · Veiled against the Doubles | Stats Editor | StatusData / Status_BOOST | `DOUBT_1`, `DOUBT_2`, `DOUBT_3` | change (3) | — | ☐ |
| 30 | I · Veiled against the Doubles | Stats Editor | Stats / Passive | `Arcana_Passive_TheVeil` | change (text) | — | ☐ |
| 31 | J · The Awakening (Windborn's model) | Stats Editor | StatusData / Status_BOOST | `VEILED`, `TWO_PILLARS`, `POMEGRANATES` | new (3) | — | ☐ |
| 32 | J · The Awakening | Stats Editor | StatusData / Status_BOOST | `ASPECT_AWAKENED_HIGHPRIESTESS` | change | — | ☐ |
| 33 | J · The Awakening | Stats Editor | StatusData / Status_BOOST | `ASPECT_AWAKENED_HIGHPRIESTESS_I`, `_II`, `_III` | change (3) | 31 | ☐ |
| 34 | J · The Awakening | Stats Editor | StatusData / Status_BOOST | `ASPECT_PROGRESS_HIGHPRIESTESS`, `_I`, `_II`, `_III` | change (4) | 31 | ☐ |
| 35 | J · The Awakening | Stats Editor | Stats / Passive | `Arcana_Passive_Aspect_HighPriestess_I`, `_II`, `_III` | change (3) | — | ☐ |
| 36 | J · The Awakening | Stats Editor | Stats / Passive | `Arcana_Passive_Aspect_HighPriestess_Awakening` | change | 31, 34 | ☐ |
| 37 | J · The Awakening (Kingmaker text) | Stats Editor | StatusData / Status_BOOST | `ASPECT_AWAKENED_WHEEL_III` | change (text) | — | ☐ |
| 38 | K · The map | UUID Object Editor | Progressions / Progressions | `Veilwalker` level 7 | change | 26 | ☐ |
| 39 | K · The map | UUID Object Editor | Progressions / Progressions | `Veilwalker` level 8 | change | 28 | ☐ |
| 40 | L · The goals | Stories | Goals | `ARCANA_Aspect_HighPriestess` — the Splinter-cast burst goes (DV43) | Claude, `[fechado] ARC-0020` — compile only | — | ☐ |

`Arcana_Passive_Aspect_HighPriestess_Awakened_III` is no longer attached after step 33; ARC-0039 removes it (with
`…_Awakened_III_Damage`). Don't delete it here.

## P2.3 · Stats Editor

### Feature G · Twice-Told: Eidolon (DV39 — level 7; twice from level 12)

The Kingmaker's *Tyche* pattern. A hidden status makes every Eidolon id free of its action and leaves when Eidolon is
cast. The passive gives it at the start of her turn (`OnTurn`, vanilla `DreadAmbusher`) and, from level 12, once more
after the first Eidolon has resolved (`OnCastResolved`, vanilla `DestructiveWrath`), guarded by step 25.

#### 24 · NEW · StatusData / Status_BOOST · `TWICE_TOLD_EIDOLON`

| Field | `TWICE_TOLD_EIDOLON` |
|---|---|
| Name | `TWICE_TOLD_EIDOLON` |
| StatusType | `BOOST` |
| DisplayName | `Twice-Told: Eidolon` |
| Description | `Your next <LSTag Type="Spell" Tooltip="Target_Arcana_Drawn_Spell_Eidolon">Eidolon</LSTag> this turn doesn't cost an <LSTag Type="ActionResource" Tooltip="ActionPoint">action</LSTag>.` |
| StackId | `TWICE_TOLD_EIDOLON` |
| StackType | `Overwrite` |
| Boosts | `UnlockSpellVariant(SpellId('Target_Arcana_Drawn_Spell_Eidolon') or SpellId('Target_Arcana_Drawn_Spell_Eidolon_2') or SpellId('Target_Arcana_Drawn_Spell_Eidolon_3') or SpellId('Target_Arcana_Drawn_Spell_Eidolon_4') or SpellId('Target_Arcana_Drawn_Spell_Eidolon_5') or SpellId('Target_Arcana_Drawn_Spell_Eidolon_6'),ModifyUseCosts(Replace,ActionPoint,0,0,ActionPoint),ModifyIconGlow(),ModifyTooltipDescription());` |
| RemoveConditions | `SpellId('Target_Arcana_Drawn_Spell_Eidolon') or SpellId('Target_Arcana_Drawn_Spell_Eidolon_2') or SpellId('Target_Arcana_Drawn_Spell_Eidolon_3') or SpellId('Target_Arcana_Drawn_Spell_Eidolon_4') or SpellId('Target_Arcana_Drawn_Spell_Eidolon_5') or SpellId('Target_Arcana_Drawn_Spell_Eidolon_6')` |
| RemoveEvents | `OnSpellCast` |
| StatusPropertyFlags | `DisableOverhead;DisableCombatlog;DisablePortraitIndicator` |

Notes: copy of `KINGMAKER_SEVERANCE`'s Boosts/RemoveConditions shape (every upcast id listed, `ModifyIconGlow` shows
the free cast on the hotbar) with `KINGMAKER_TYCHE`'s hidden flags. No icon (hidden).

#### 25 · NEW · StatusData / Status_BOOST · `TWICE_TOLD_EIDOLON_AGAIN_TECH`

| Field | `TWICE_TOLD_EIDOLON_AGAIN_TECH` |
|---|---|
| Name | `TWICE_TOLD_EIDOLON_AGAIN_TECH` |
| StatusType | `BOOST` |
| DisplayName | `Twice-Told: Eidolon Tech` |
| StackId | `TWICE_TOLD_EIDOLON_AGAIN_TECH` |
| StackType | `Overwrite` |
| StatusPropertyFlags | `DisableOverhead;DisableCombatlog;DisablePortraitIndicator` |

Notes: marks "the second free Eidolon was already given this turn". Removed at her turn start by step 26.

#### 26 · CHANGED · Stats / Passive · `Arcana_Passive_TwiceTold_Eidolon`

| Field | before → after |
|---|---|
| Description | *(existing handle h9749755a — edit its text)* → `Your first <LSTag Type="Spell" Tooltip="Target_Arcana_Drawn_Spell_Eidolon">Eidolon</LSTag> each turn doesn't cost an <LSTag Type="ActionResource" Tooltip="ActionPoint">action</LSTag>. From level 12, neither does your second.` |
| StatsFunctorContext | — → `OnTurn;OnCastResolved` |
| Conditions | — → `context.HasContextFlag(StatsFunctorContext.OnTurn) or (ClassLevelHigherOrEqualThan(12,'Arcana',context.Source) and not HasStatus('TWICE_TOLD_EIDOLON_AGAIN_TECH',context.Source) and (SpellId('Target_Arcana_Drawn_Spell_Eidolon') or SpellId('Target_Arcana_Drawn_Spell_Eidolon_2') or SpellId('Target_Arcana_Drawn_Spell_Eidolon_3') or SpellId('Target_Arcana_Drawn_Spell_Eidolon_4') or SpellId('Target_Arcana_Drawn_Spell_Eidolon_5') or SpellId('Target_Arcana_Drawn_Spell_Eidolon_6')))` |
| StatsFunctors | — → `IF(context.HasContextFlag(StatsFunctorContext.OnTurn)):RemoveStatus(SELF,TWICE_TOLD_EIDOLON_AGAIN_TECH);IF(context.HasContextFlag(StatsFunctorContext.OnCastResolved)):ApplyStatus(SELF,TWICE_TOLD_EIDOLON_AGAIN_TECH,100,1);ApplyStatus(SELF,TWICE_TOLD_EIDOLON,100,1)` |

Keeps: DisplayName `Twice-Told: Eidolon`, Icon `Spell_Illusion_MirrorImage`, Properties `Highlighted`.
Flow at level 12: turn start → free Eidolon #1 → cast → the status leaves → the cast resolves → step 25 is not on her
→ the status comes back once → free Eidolon #2 → cast → resolves → step 25 is on her → nothing. Below 12 the
`OnCastResolved` half never passes its condition. Probe in QA (P2 tests): the status given back is not consumed by the
same cast.

### Feature H · Twice-Told Whispers (DV44 — level 8)

#### 27 · NEW · StatusData / Status_BOOST · `TWICE_TOLD_WHISPERS`

| Field | `TWICE_TOLD_WHISPERS` |
|---|---|
| Name | `TWICE_TOLD_WHISPERS` |
| StatusType | `BOOST` |
| DisplayName | `Twice-Told Whispers` |
| Description | `Your next <LSTag Type="Spell" Tooltip="Target_Arcana_Drawn_Spell_MaliciousWhispers">Malicious Whispers</LSTag> this turn doesn't cost an <LSTag Type="ActionResource" Tooltip="ActionPoint">action</LSTag>.` |
| StackId | `TWICE_TOLD_WHISPERS` |
| StackType | `Overwrite` |
| Boosts | `UnlockSpellVariant(SpellId('Target_Arcana_Drawn_Spell_MaliciousWhispers'),ModifyUseCosts(Replace,ActionPoint,0,0,ActionPoint),ModifyIconGlow(),ModifyTooltipDescription());` |
| RemoveConditions | `SpellId('Target_Arcana_Drawn_Spell_MaliciousWhispers')` |
| RemoveEvents | `OnSpellCast` |
| StatusPropertyFlags | `DisableOverhead;DisableCombatlog;DisablePortraitIndicator` |

#### 28 · NEW · Stats / Passive · `Arcana_Passive_TwiceTold_Whispers`

| Field | `Arcana_Passive_TwiceTold_Whispers` |
|---|---|
| Name | `Arcana_Passive_TwiceTold_Whispers` |
| DisplayName | `Twice-Told Whispers` |
| Description | `Your first <LSTag Type="Spell" Tooltip="Target_Arcana_Drawn_Spell_MaliciousWhispers">Malicious Whispers</LSTag> each turn doesn't cost an <LSTag Type="ActionResource" Tooltip="ActionPoint">action</LSTag>.` |
| Icon | `Spell_Enchantment_DissonantWhispers` |
| Properties | `Highlighted` |
| StatsFunctorContext | `OnTurn` |
| StatsFunctors | `ApplyStatus(SELF,TWICE_TOLD_WHISPERS,100,1)` |

Notes: place it right after `Arcana_Passive_TwiceTold_Eidolon` in the Veilwalker block. Icon is a suggestion.

### Feature I · Veiled against the Doubles (DV42)

#### 29 · CHANGED · StatusData / Status_BOOST · `DOUBT_1`, `DOUBT_2`, `DOUBT_3` — Boosts

The −1 per stack now counts against her only; *Veiled* gives Disadvantage against her and Advantage against her Doubles.

| Entry | Boosts (after — paste the whole cell) |
|---|---|
| `DOUBT_1` | `RollBonus(SavingThrow,-1,Wisdom);IF(HasPassive('Arcana_Passive_TheVeil',context.Target)):RollBonus(Attack,-1);IF(HasStatus('ASPECT_AWAKENED_HIGHPRIESTESS',context.Target)):Disadvantage(AttackRoll);IF(HasPassive('Arcana_Passive_DoubleOfTheVeil',context.Target) and HasStatus('ASPECT_AWAKENED_HIGHPRIESTESS',GetSummoner(context.Target))):Advantage(AttackRoll);` |
| `DOUBT_2` | `RollBonus(SavingThrow,-2,Wisdom);IF(HasPassive('Arcana_Passive_TheVeil',context.Target)):RollBonus(Attack,-2);IF(HasStatus('ASPECT_AWAKENED_HIGHPRIESTESS',context.Target)):Disadvantage(AttackRoll);IF(HasPassive('Arcana_Passive_DoubleOfTheVeil',context.Target) and HasStatus('ASPECT_AWAKENED_HIGHPRIESTESS',GetSummoner(context.Target))):Advantage(AttackRoll);` |
| `DOUBT_3` | `RollBonus(SavingThrow,-3,Wisdom);IF(HasPassive('Arcana_Passive_TheVeil',context.Target)):RollBonus(Attack,-3);IF(HasStatus('ASPECT_AWAKENED_HIGHPRIESTESS',context.Target)):Disadvantage(AttackRoll);IF(HasPassive('Arcana_Passive_DoubleOfTheVeil',context.Target) and HasStatus('ASPECT_AWAKENED_HIGHPRIESTESS',GetSummoner(context.Target))):Advantage(AttackRoll);` |

Before, each had `… or HasPassive('Arcana_Passive_DoubleOfTheVeil',context.Target)` in the RollBonus condition and one
`Disadvantage(AttackRoll)` for her and her Doubles. `Advantage(AttackRoll)`: vanilla boost (`Shared` `Status_BOOST`).

#### 30 · CHANGED · Stats / Passive · `Arcana_Passive_TheVeil` — ExtraDescription

*(existing handle h475554fe — edit its text)*, last sentence only: `… its <LSTag Tooltip="AttackRoll">Attack Rolls</LSTag> against you and your Doubles by 1.` → `… its <LSTag Tooltip="AttackRoll">Attack Rolls</LSTag> against you by 1.`

### Feature J · The Awakening on the Windborn's model; Tier III *Pomegranates* (DV43, DV45)

`_SUBCLASS_STANDARD.md` §7.1. Reference entries in the Toolkit: `THE_FIRST_STEP`, `FELLOW_TRAVELLERS`,
`INTO_THE_STORM`, `ASPECT_AWAKENED_FOOL*`, `ASPECT_PROGRESS_FOOL*`, `Arcana_Passive_Aspect_Fool_*`.

#### 31 · NEW · StatusData / Status_BOOST · `VEILED`, `TWO_PILLARS`, `POMEGRANATES`

| Field | `VEILED` | `TWO_PILLARS` | `POMEGRANATES` |
|---|---|---|---|
| Name | `VEILED` | `TWO_PILLARS` | `POMEGRANATES` |
| StatusType | `BOOST` | `BOOST` | `BOOST` |
| DisplayName | `Veiled` | `Two Pillars` | `Pomegranates` |
| Description | `Enemies with <LSTag Type="Status" Tooltip="DOUBT_1">Doubt</LSTag> have <LSTag Tooltip="Disadvantage">Disadvantage</LSTag> on <LSTag Tooltip="AttackRoll">Attack Rolls</LSTag> against you and <LSTag Tooltip="Advantage">Advantage</LSTag> on Attack Rolls against your Doubles.` | `Once per turn, when an enemy becomes <LSTag Type="Status" Tooltip="DELUDED">Deluded</LSTag>, the nearest enemy within [1] of it that carries no <LSTag Type="Status" Tooltip="SEED">Seed</LSTag> gains yours.` | `When an enemy destroys one of your Doubles, it bursts in a <LSTag Type="Spell" Tooltip="Shout_Arcana_Inner_Spell_Double_Splinter">Splinter</LSTag> where it was struck. You can also prepare <LSTag Type="Spell" Tooltip="Shout_Arcana_Drawn_Reaction_WhichOne">Ready: Which One?</LSTag>.` |
| DescriptionParams | — | `Distance(6)` | — |
| StackId | `VEILED` | `TWO_PILLARS` | `POMEGRANATES` |
| StackType | `Overwrite` | `Overwrite` | `Overwrite` |
| StatusPropertyFlags | `DisableOverhead;DisableCombatlog;DisablePortraitIndicator` | same | same |

Notes: display statuses, like `FELLOW_TRAVELLERS` — the effects live in `DOUBT_*` (Veiled) and the goal (Two Pillars,
Pomegranates). No icon. Numbers: `6` = `FEAT_Veilwalker_AspectAwakening` Two Pillars range.

#### 32 · CHANGED · StatusData / Status_BOOST · `ASPECT_AWAKENED_HIGHPRIESTESS`

| Field | before → after |
|---|---|
| Icon | `Spell_Necromancy_BestowCurse` → `Action_Mag_SpellSlotRestoration` |

#### 33 · CHANGED · StatusData / Status_BOOST · `ASPECT_AWAKENED_HIGHPRIESTESS_I`, `_II`, `_III`

| Field | `_I` | `_II` | `_III` |
|---|---|---|---|
| Icon | → `Action_Mag_SpellSlotRestoration_1` | → `Action_Mag_SpellSlotRestoration_2` | → `Action_Mag_SpellSlotRestoration_3` |
| Boosts | — | — | — → `UnlockSpell(Shout_Arcana_Drawn_Reaction_WhichOne);` |
| Passives | — → `Arcana_Passive_Aspect_HighPriestess_I;` | — → `Arcana_Passive_Aspect_HighPriestess_I;Arcana_Passive_Aspect_HighPriestess_II;` | `Arcana_Passive_Aspect_HighPriestess_Awakened_III;` → `Arcana_Passive_Aspect_HighPriestess_I;Arcana_Passive_Aspect_HighPriestess_II;Arcana_Passive_Aspect_HighPriestess_III;` |
| DescriptionParams | — | `Distance(6)` (keep) | `Distance(6);Distance(4)` → `Distance(6)` |
| Description | *(edit h178a7e2f)* see below | *(edit h276f6c80)* see below | *(edit hb4946910)* see below |

Texts (each tier lists every tier up to it, `Name: effect`):

- `_I`: `Veiled: Enemies with <LSTag Type="Status" Tooltip="DOUBT_1">Doubt</LSTag> have <LSTag Tooltip="Disadvantage">Disadvantage</LSTag> on <LSTag Tooltip="AttackRoll">Attack Rolls</LSTag> against you and <LSTag Tooltip="Advantage">Advantage</LSTag> on Attack Rolls against your Doubles.`
- `_II`: the `_I` text, then `<br><br>Two Pillars: Once per turn, when an enemy becomes <LSTag Type="Status" Tooltip="DELUDED">Deluded</LSTag>, the nearest enemy within [1] of it that carries no <LSTag Type="Status" Tooltip="SEED">Seed</LSTag> gains yours.`
- `_III`: the `_II` text, then `<br><br>Pomegranates: When an enemy destroys one of your Doubles, it bursts in a <LSTag Type="Spell" Tooltip="Shout_Arcana_Inner_Spell_Double_Splinter">Splinter</LSTag> where it was struck. You can also prepare <LSTag Type="Spell" Tooltip="Shout_Arcana_Drawn_Reaction_WhichOne">Ready: Which One?</LSTag>.`

Notes: `UnlockSpell(WhichOne)` moves here from the passive `…_Awakened_III` (the Kingmaker III's `Foreseen`).

#### 34 · CHANGED · StatusData / Status_BOOST · `ASPECT_PROGRESS_HIGHPRIESTESS`, `_I`, `_II`, `_III`

| Field | before → after |
|---|---|
| Icon (all four) | `Spell_Necromancy_BestowCurse` → `Action_Mag_SpellSlotRestoration` |
| DisplayName `_I`, `_II`, `_III` | *(edit hb19b00b3, h35130e73, hcae072c9)* `Awakening` → `Awakening Progress` |
| Description `_I` | *(edit hf055cdde)* → `<LSTag Type="Status" Tooltip="DOUBT_1">Doubt</LSTag> stacks left to apply to awaken <LSTag Type="Status" Tooltip="VEILED">Veiled</LSTag>.` |
| Description `_II` | *(edit hcd68afbc)* → `<LSTag Type="Status" Tooltip="DOUBT_1">Doubt</LSTag> stacks left to apply to awaken <LSTag Type="Status" Tooltip="TWO_PILLARS">Two Pillars</LSTag>.` |
| Description `_III` | *(edit hf5f4162b)* → `<LSTag Type="Status" Tooltip="DOUBT_1">Doubt</LSTag> stacks left to apply to awaken <LSTag Type="Status" Tooltip="POMEGRANATES">Pomegranates</LSTag>.` |

Notes: the Windborn's `ASPECT_PROGRESS_FOOL_III` text (*"Windswept marks left to release to awaken Into the Storm."*)
is the model.

#### 35 · CHANGED · Stats / Passive · `Arcana_Passive_Aspect_HighPriestess_I`, `_II`, `_III`

| Field | `_I` | `_II` | `_III` |
|---|---|---|---|
| Icon | → `Action_Mag_SpellSlotRestoration_1` | → `Action_Mag_SpellSlotRestoration_2` | → `Action_Mag_SpellSlotRestoration_3` |
| DisplayName | `Veiled` (keep) | `Two Pillars` (keep) | *(edit h77a96793)* `Aspect of Doubt` → `Pomegranates` |
| Description | *(edit h2378df51)* → the `VEILED` text of step 31 | keep | *(edit hc6233ddd)* → `When an enemy destroys one of your Doubles, it bursts in a <LSTag Type="Spell" Tooltip="Shout_Arcana_Inner_Spell_Double_Splinter">Splinter</LSTag> where it was struck. You can use <LSTag Type="Spell" Tooltip="Shout_Arcana_Drawn_Reaction_WhichOne">Ready: Which One?</LSTag> until combat ends.` |
| DescriptionParams | — | `Distance(6)` (keep) | `Distance(4)` → — (clear) |

#### 36 · CHANGED · Stats / Passive · `Arcana_Passive_Aspect_HighPriestess_Awakening`

| Field | before → after |
|---|---|
| Icon | `Spell_Necromancy_BestowCurse` → `Action_Mag_SpellSlotRestoration` |
| Description | *(edit h8881b09b)* → the text below |

`Sow <LSTag Type="Status" Tooltip="DOUBT_1">Doubt</LSTag> in your enemies during a fight to awaken the Aspect of Doubt until combat ends. Every stack of Doubt you or your Doubles apply counts. Each goal you reach awakens one more tier.<br><br>Level 3: apply 4 stacks of Doubt to awaken <LSTag Type="Status" Tooltip="VEILED">Veiled</LSTag> and <LSTag Type="Spell" Tooltip="Shout_Arcana_Created_Spell_Aspect_VeilLifts">The Veil Lifts</LSTag>.<br><br>Level 7: apply 7 stacks of Doubt to also awaken <LSTag Type="Status" Tooltip="TWO_PILLARS">Two Pillars</LSTag>.<br><br>Level 12: apply 10 stacks of Doubt to also awaken <LSTag Type="Status" Tooltip="POMEGRANATES">Pomegranates</LSTag>.<br><br>The <LSTag Type="Status" Tooltip="ASPECT_PROGRESS_HIGHPRIESTESS">Awakening Progress</LSTag> status shows how much is left to the next tier.`

Numbers: 4 / 7 / 10 = `FEAT_Veilwalker_AspectAwakening` goals (unchanged).

#### 37 · CHANGED · StatusData / Status_BOOST · `ASPECT_AWAKENED_WHEEL_III` — Description (Kingmaker)

*(existing handle hf988d590 — edit its text)*, the last paragraph's label only: `Aspect of Anticipation: your allies never …` →
`Anticipation: your allies never …` (the tier's name, `KINGMAKER_ANTICIPATION`; §7: never "Aspect of …").

## P2.2 · UUID Object Editor

#### 38 · CHANGED · Progressions / Progressions · `Veilwalker` level 7

| Field | before → after |
|---|---|
| PassivesAdded | `Arcana_Passive_Aspect_HighPriestess_II` → `Arcana_Passive_Aspect_HighPriestess_II;Arcana_Passive_TwiceTold_Eidolon` |

#### 39 · CHANGED · Progressions / Progressions · `Veilwalker` level 8

| Field | before → after |
|---|---|
| PassivesAdded | `Arcana_Passive_VeilCap4` → `Arcana_Passive_VeilCap4;Arcana_Passive_TwiceTold_Whispers` |

Level 12 needs no row: the passive of step 26 reads her level.

## P2.1 · Stories

#### 40 · `ARCANA_Aspect_HighPriestess` — Claude, with `[fechado] ARC-0020`

The rule *"A Splinter cast at Tier III"* (`CastSpell(… "Shout_Arcana_Inner_Spell_Double_Splinter" …)` →
`CreateExplosionAtPosition`) goes, and the header and region comments say *Pomegranates* and "4 m, the Splinter's own
area". The burst of a Double an enemy destroys (`PROC_ARCANA_Doubles_OnPurge`) stays. You compile; I read `log.txt`.

## P2.4 · Localisation summary

| Entry | Field | English text |
|---|---|---|
| `TWICE_TOLD_EIDOLON` | DisplayName, Description (new) | step 24 |
| `TWICE_TOLD_EIDOLON_AGAIN_TECH` | DisplayName (new) | `Twice-Told: Eidolon Tech` |
| `Arcana_Passive_TwiceTold_Eidolon` | Description (edit `h9749755a…`) | step 26 |
| `TWICE_TOLD_WHISPERS`, `Arcana_Passive_TwiceTold_Whispers` | DisplayName, Description (new) | steps 27, 28 |
| `Arcana_Passive_TheVeil` | ExtraDescription (edit `h475554fe…`) | step 30 |
| `VEILED`, `TWO_PILLARS`, `POMEGRANATES` | DisplayName, Description (new) | step 31 |
| `ASPECT_AWAKENED_HIGHPRIESTESS_I/II/III` | Description (edit `h178a7e2f…`, `h276f6c80…`, `hb4946910…`) | step 33 |
| `ASPECT_PROGRESS_HIGHPRIESTESS_I/II/III` | DisplayName and Description (edit) | step 34 |
| `Arcana_Passive_Aspect_HighPriestess_I`, `_III` | Description (edit `h2378df51…`, `hc6233ddd…`), DisplayName `_III` (edit `h77a96793…`) | step 35 |
| `Arcana_Passive_Aspect_HighPriestess_Awakening` | Description (edit `h8881b09b…`) | step 36 |
| `ASPECT_AWAKENED_WHEEL_III` | Description (edit `hf988d590…`) | step 37 |

## P2.5 · After the Toolkit

1. Stats Editor → *File → Reload Stats Files*; save and close the Toolkit.
2. Tell me `[fechado] ARC-0020`: I change the goal (step 40), check every step against this part, run `sync_data` and
   the validators, and commit. You compile the Story; I read `log.txt`.
3. Play the *Part 2* tests of `QA_ARC-0020` (levels 3, 7, 8, 12).
