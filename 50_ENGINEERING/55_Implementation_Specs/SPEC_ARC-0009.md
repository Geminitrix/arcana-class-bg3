---
id: SPEC_ARC-0009
ticket: ARC-0009
status: ready
implementation: claude
author: Mod Engineer
updated: 2026-12-09
---

# SPEC_ARC-0009 · The Lionheart — implementation plan

> Technical source for building the Lionheart (VIII · Strength) **from the approved design**. The Owner decided
> (2026-12-07) that there is **no separate typing file**: Claude writes the Stats, lists, progression and goals straight
> into the mod under `[fechado] ARC-0009`, in the order below (OR-5, feature by feature), and the Owner then reloads the
> project in the Toolkit before saving anything there. `TOOLKIT_ARC-0009` is therefore **not written** (OR-3 entry in the
> ticket log). The tests, level by level, are **`61.02/Lionheart/QA_ARC-0009.md`**.

**Intent** (ARC-0009): *the Lionheart marks the greatest beast on the field and stands before it — Courage earned by
facing the Villain pays for the Lion's wounds and the Maiden's holds.*

**Design:** `21.04/Lionheart/DESIGN.md` (LH1–LH85) · **Decisions:** `21.04/Lionheart/DECISIONS.md` · **Numbers:** `25`
(`25.01/SPL_Lionheart_*`, `25.02/FEAT_Lionheart_*`) · **Texts:** `32.01/Lionheart.md` (LH74; final polish ARC-0006) ·
**Balance:** `22.05/2026-12-07_ARC-0009_Lionheart_Balance.md`, verdicts in `22.05/Lionheart.md` · **Ids:** DESIGN §12.5.

## Global constraints

- Everything in Stats / LSX / Osiris; **no Script Extender** in the mechanic (console edition). The PC deck entries
  (`CardDB.lua`) are the last feature, written by Claude.
- Ids exactly as approved in DESIGN §12.5 (LH84, taxonomy v2, OR-59). The few ids this spec needs beyond that table are
  listed in **New ids for the Owner's OK** below and are not written before the OK.
- A card carries the marker `not HasPassive('ARCANA_IS_CARD', context.Source)` in `TargetConditions` (the mod's card
  pattern, e.g. `Target_Arcana_Drawn_Spell_Dethrone`); a card costs `ActionPoint:1;SpellSlotsGroup:1:1:<level>` (or the
  Bonus Action) and needs `Requirements "Combat;"` only where the design says so (none of the Lionheart's cards do).
- Two-sided cards are **containers** on the `Target_Arcana_Drawn_Gen_Command` pattern: the container has `ContainerSpells
  "<Lion>;<Maiden>"` and `SpellFlags "…;IsLinkedSpellContainer"`; each side has `using "<container>"`, `SpellContainerID
  "<container>"`, `ContainerSpells ""`. The deck counts the container as one card.
- Every value traces to `25`; every vanilla function or field cites its anchor (extraction in
  `C:\Projetos\BG3\Base Game BG3`). Where there is none, the item is a **probe** (P#) with a plan B and a QA test.
- Generated, never written by hand: the Courage and form families and the form-switch functor blocks
  (`82_Automation/stats/gen_lionheart.pl`, new, on the `gen_emotion_alchemy.pl` pattern); upcast variants
  (`gen_upcast_variants.pl`); the Awakening countdown (`gen_awakening_progress.pl`).
- Project rules: visible statuses carry `ForceOverhead` (the Villain, Courage, the forms); visible passives
  `Properties "Highlighted"`; every player-cast spell has `SpellAnimation` and `CastTextEvent` (`check_castable.pl` before
  `--apply`); effect fields take **MultiEffectInfo** UUIDs; no repeated field in an entry (the Toolkit drops every entry
  after a bad one — count entries before and after each write); armour tests read `WearingArmor(context.Source)`;
  custom Khonsu functions never in `BoostConditions`.
- Level checks in Stats: `ClassLevelHigherOrEqualThan(N,'Arcana')` (the mod's pattern, e.g. `Arcana_Passive_ArcaneOverflow`).
  In Osiris, the level bands are read from the passives the progression grants at those levels (`HasPassive`, :866).
- **Osiris: one goal per feature** (OR-16; LH85): each goal is named after the feature it runs
  (`ARCANA_Lionheart_<Feature>`; the Awakening `ARCANA_Aspect_Strength`, like every Aspect), opens with a header that
  says what it runs and lists its DBs, what it reads from other goals and the PROCs it calls. A feature whole in Stats
  says so and has no goal. Goals answer one event in **alphabetical order**, so a rule that must follow another goal's
  work runs through a PROC hook, never through its own copy of the event.

## Osiris goals — one per feature

| Goal | Feature | What it runs | DBs (owner) | Hooks |
|---|---|---|---|---|
| `ARCANA_Lionheart_StandBeforeTheBeast` | *Stand Before the Beast* (§1) | The Villain: choice, *One Labour at a Time*, charmed / left, end of the fight; the second head at Tier II on request | `DB_ARCANA_Lionheart_Villain(LH, V)`; transient `DB_ARCANA_Lionheart_Best(LH, V, HP, Level, Dist)` | defines `PROC_ARCANA_Lionheart_SetVillain(LH, V)`, `PROC_ARCANA_Lionheart_PickVillain(LH)`; calls `PROC_ARCANA_Lionheart_VillainChanged(LH, Old, New, Cause)` |
| `ARCANA_Lionheart_Courage` | Courage (§2) | The ledger and its display; the cap; approach and threat gains (Tier II cap); spends, spend-all, fill; halving on a change | `DB_ARCANA_Lionheart_Courage(LH, N)`, `DB_ARCANA_Lionheart_Gained(LH, V, Trigger)`, `DB_ARCANA_Lionheart_Spent(LH, N)` | answers `…_VillainChanged`; defines `PROC_ARCANA_Lionheart_Courage_Fill(LH)`; calls `PROC_ARCANA_Aspect_Progress` |
| `ARCANA_Lionheart_DrawingSteel` | *Drawing Steel* (§3) | The ward on each Villain while the Lionheart is in the Maiden; forms and wards cleared at the end of the fight | none of its own; reads `DB_ARCANA_Lionheart_Villain` | answers `…_VillainChanged` (the ward moves to the new Villain) |
| `ARCANA_Lionheart_RendThrow` | *Rend / Throw* (§7) | *Maiden's Throw*: the landing (P10, on alert) | `DB_ARCANA_Lionheart_Thrown(LH, T, Landing)`; table `DB_ARCANA_Lionheart_ThrowLanding(Throw, Landing)` | — |
| `ARCANA_Lionheart_TheOrdeal` | *The Ordeal* (§12) | Who downed an ally; the killer becomes the Villain, Courage fills | `DB_ARCANA_Lionheart_LastHit(Ally, Attacker)` | calls `PROC_ARCANA_Lionheart_SetVillain`, `PROC_ARCANA_Lionheart_Courage_Fill` |
| `ARCANA_Lionheart_LionsJudgement` | *Lion's Judgement* (§14) | The stride after a kill | `DB_ARCANA_Lionheart_Judging(LH, T)` | — |
| `ARCANA_Aspect_Strength` | The Awakening — 8 · Strength (§15) | *Wear the Hide*, *Many Heads*, *The Twelfth Labour*; the Strength rows of `ARCANA_Aspect_Common` | `DB_ARCANA_Lionheart_HideWorn(LH)` (transient, read by Courage's halving), `DB_ARCANA_Lionheart_LabourDone(LH)` | answers `PROC_ARCANA_Aspect_OnTier`; calls `PROC_ARCANA_Lionheart_PickVillain` |

Whole in Stats, no goal: *The Garland I* and *II*, *Second Edge*, *Claw / Grip*, *Pounce / Shelter*, *Roar / Seal*,
*Fang / Palm*, *Strangle the Lion* (its spend goes through the Courage goal's `_TECH` statuses), *Infinity*.

**Order on one event** (`ARCANA_Aspect_Strength` → `…_Courage` → `…_DrawingSteel` → `…_LionsJudgement` → `…_RendThrow` →
`…_StandBeforeTheBeast` → `…_TheOrdeal`): on a Villain's `Died`, the Villain goal calls
`PROC_ARCANA_Lionheart_VillainFalling` before it unmarks the Villain; the Aspect goal answers it and records *Wear the
Hide* in `DB_ARCANA_Lionheart_HideWorn` (LH93: two `Died` rules in two goals ran in no set order); the Villain goal then picks the next Villain and calls
`PROC_ARCANA_Lionheart_VillainChanged`, where Courage reads the row (whole, not halved) and deletes it.

## New ids (extension of LH84)

The approved table had no carrier for three rules. **Approved by the Owner on 2026-12-07** (LH85; the landing spell,
which follows from the Owner's idea for the Throw landing, LH86):

| Rule | Id | Why |
|---|---|---|
| *Lion's Pounce*: the **next** weapon hit this turn deals the bonus (DESIGN §6.2) | `LIONHEART_POUNCE`, `_2`…`_6` | one status per slot level holds the dice until the hit; removed by the hit or at the end of the turn |
| *Second Edge*: the extra attack and its queue (vanilla Extra Attack pair) | `LIONHEART_SECOND_EDGE`, `LIONHEART_SECOND_EDGE_Q` | the vanilla pair `WILDSTRIKE_EXTRA_ATTACK` / `_Q` is how a second extra-attack source is built |
| *Maiden's Throw*: the thrown creature (LH80) | `LIONHEART_THROWN_TECH` | the helper status Osiris looks for when the forced move ends |
| *Maiden's Throw*: the landing (LH80) | `Projectile_Arcana_Inner_Spell_RendThrow_Landing`, `_2`…`_6` | the spell cast at the landing point, on the pattern of `Projectile_Arcana_Inner_Spell_Splinter_Explosion` (replaces the `LIONHEART_THROW_LANDING_TECH` of the first draft) |

Levels 4 and 8 add **no entry** to the level-up screen (the ranks come from `ClassLevelHigherOrEqualThan` inside the form
statuses). If the Owner wants the rank to show at level-up, two display passives `Arcana_Passive_DrawingSteel_4` / `_8`
would carry it — not written unless asked.

## Implementation order — feature by feature

| # | Feature | Entries (approx.) | Kind |
|---|---|---|---|
| 1 | The Villain — *Stand Before the Beast* | 3 + goal | Stats + Osiris |
| 2 | Courage — ledger, display, gains, spends | 15 + goal | Stats (generated) + Osiris |
| 3 | The forms — *Drawing Steel*, Lion, Maiden, the Villain's ward | 11 | Stats (generated) + Osiris |
| 4 | *The Garland I* — *Unbowed*, *Turn the Blow* | 2 | Stats |
| 5 | Card · *Claw / Grip* (cantrip) | 4 | Stats |
| 6 | Card · *Pounce / Shelter* | 3 + 15 variants + 6 | Stats |
| 7 | Card · *Rend / Throw* | 3 + 15 variants + 2 | Stats + Osiris |
| 8 | *Second Edge* | 3 | Stats |
| 9 | Card · *Strangle the Lion* (ultimate) | 1 + 3 variants + 6 | Stats |
| 10 | Card · *Roar / Seal* | 3 + 9 variants + 1 | Stats |
| 11 | *The Garland II* | 3 | Stats |
| 12 | *The Ordeal* | 1 | Stats + Osiris |
| 13 | Card · *Fang / Palm* | 3 + 3 variants | Stats |
| 14 | Card · *Lion's Judgement* (capstone) | 2 | Stats + Osiris |
| 15 | The Awakening — 8 · Strength: *Wear the Hide*, *Infinity*, *Many Heads*, *The Twelfth Labour* | ~18 + goal | Stats + Osiris |
| 16 | Lists, progression, class, skill list, preset, defaults, starting gear (what each level grants) | — | LSX |
| 17 | PC edition: `CardDB.lua` entries | — | Lua (PC only) |

The order puts the engine first (1–3), then each piece in the level it arrives, so a level-N build can be played as soon as
features up to its last arrival are in.

---

### 1 · The Villain — *Stand Before the Beast*

The enemy with the highest maximum HP is the Villain (ties: higher level, then nearest; summons never), chosen at the
Lionheart's first turn and kept until it dies or leaves the combat (DESIGN §4.1–§4.2, §4.5).

`Arcana_Passive_StandBeforeTheBeast`, `LIONHEART_VILLAIN`, goal `ARCANA_Lionheart_StandBeforeTheBeast`, `DB_ARCANA_Lionheart_Villain`

| Rule | How it is built | Value (25) | Anchor |
|---|---|---|---|
| Who is a Lionheart | Osiris: `HasPassive(_LH,"Arcana_Passive_StandBeforeTheBeast",1)` | — | :866 |
| Candidates | The roster `DB_ARCANA_Aspect_InCombat(Char, Combat)` (already kept by `ARCANA_Aspect_Common`); `IsEnemy(_LH,_X,1)` (:1026), `IsSummon(_X,0)` (:911), `IsDead(_X,0)` (:110) | — | shared roster |
| Choice | On the Lionheart's first `TurnStarted` (:1205) in the combat: a running best — `GetMaxHitpoints` (:697), then `GetLevel` (:599), then the smaller `GetDistanceTo` (:626); the best row wins | — | Osiris has no sort: replace-if-better loop over a temp DB |
| Mark | `ApplyStatus(_V,"LIONHEART_VILLAIN",-1.0,1,_LH)` (:850) — the Lionheart is the source, so two Lionhearts keep separate Villains; row `DB_ARCANA_Lionheart_Villain(_LH,_V)` | — | — |
| `LIONHEART_VILLAIN` | BOOST, `ForceOverhead`, no boosts of its own (the forms read it), `StackId "LIONHEART_VILLAIN"`; `StatusPropertyFlags` keep it off the portrait only if the Owner asks | — | — |
| Lifecycle | `Died` (:312) or `LeftCombat` (:1201) of a Villain → remove the row and the status, choose again among the living (reinforcements count), then `PROC_ARCANA_Lionheart_VillainChanged(_LH, _Old, _New, _Cause)` (Courage halves, §2; Tier I on a death, §15) | half, rounded down | — |
| Charmed / not an enemy any more | At each `TurnStarted` of the Lionheart, a Villain with `IsEnemy(_LH,_V,0)` is treated as leaving | — | DESIGN §4.5 |
| End | `CombatEnded` (:1199) / `LeftCombat` of the Lionheart: every row and status cleared, through `PROC_ARCANA_Aspect_Reset` | — | — |
| Passive | `Arcana_Passive_StandBeforeTheBeast`: `Properties "Highlighted"`, the rule text; it also enters the Maiden at combat start (§3) | — | — |

### 2 · Courage — ledger, display, gains, spends

+1 when the Lionheart ends the turn in reach of the Villain; +1 when the Villain attacks them, hit or miss; cap 3 / 5 / 7;
cards pay their price automatically; Courage halves when the Villain changes (DESIGN §4.3–§4.4).

`LIONHEART_COURAGE_1`…`_7`, `LIONHEART_COURAGE_GAIN_TECH`, `_SPEND_1_TECH`, `_SPEND_2_TECH`, `_SPEND_3_TECH`,
`_SPEND_5_TECH`, `_SPEND_ALL_TECH`, `_FILL_TECH`, goal `ARCANA_Lionheart_Courage`, `DB_ARCANA_Lionheart_Courage`

| Rule | How it is built | Value (25) | Anchor |
|---|---|---|---|
| Ledger | `DB_ARCANA_Lionheart_Courage(_LH, N)` is the truth; `LIONHEART_COURAGE_N` is only the display (one at a time, shared `StackId "LIONHEART_COURAGE"`, duration −1, `ForceOverhead`) | — | the Doubt pattern (`ARCANA_Veilwalker_Doubt.txt`: `DOUBT_ADD_TECH` → ledger → `DOUBT_1…N`) |
| Cap | Osiris: 7 if `HasPassive(_LH,"Arcana_Passive_Aspect_Strength_III",1)`, else 5 if `HasPassive(_LH,"Arcana_Passive_TheGarland_II",1)`, else 3. A gain at the cap is lost | 3 / 5 / 7 at 1 / 7 / 12 | :866 |
| Approach gain | `TurnEnded(_LH)` (:1206): for each Villain row, `GetDistanceTo(_LH,_V,_D)` and `_D <= 3.0` → +1 | 3 m, +1 | :626 |
| Threat gain | Passive `Arcana_Passive_StandBeforeTheBeast`, `StatsFunctorContext "OnAttacked"`, `Conditions` the attacker carries `LIONHEART_VILLAIN` from this Lionheart; functor applies `LIONHEART_COURAGE_GAIN_TECH` **to the attacker** with the Lionheart as cause (duration 0). Osiris: `StatusApplied(_V,"LIONHEART_COURAGE_GAIN_TECH",_LH,_)` → +1 | +1 per attack roll, hit or miss | `OnAttacked` passives with `IsMiss()` fire on misses — **P1** |
| Tier II gain cap | Osiris rows `DB_ARCANA_Lionheart_Gained(_LH,_V,_Trigger)` cleared at the Lionheart's `TurnStarted`; with two Villain rows, a second gain of the same trigger from the same head that turn is lost | once per head per trigger per turn | DESIGN §8.3 |
| Spend | A card applies `LIONHEART_COURAGE_SPEND_N_TECH` to SELF (duration 0) in its cast functors, under `IF(<has N>)`; Osiris subtracts N and reports it to the Awakening (§15) | prices: Second Edge 1, Rend / Throw 2, Fang / Palm 3, Judgement 5 | — |
| "Has N" | `HasAnyStatus({'LIONHEART_COURAGE_N',…,'LIONHEART_COURAGE_7'},{},{},context.Source)` (generated list per N) | — | vanilla `HasAnyStatus({'DOS2_JOIN_1','DOS2_JOIN_2','DOS2_JOIN_3'},{},{},context.Source)` |
| Rider and spend in one cast | The rider's condition reads the display **before** the spend lands (Osiris updates it after the functors run) | — | **P2** |
| Spend all / fill | `_SPEND_ALL_TECH` (Strangle) → 0 and reports the whole amount; `_FILL_TECH` (The Twelfth Labour) → the cap; The Ordeal fills inside Osiris | — | — |
| Villain change | `PROC_ARCANA_Lionheart_VillainChanged`: N → floor(N/2) (Osiris integer division), unless `DB_ARCANA_Lionheart_HideWorn(_LH)` stands (Tier I and a death, written by `ARCANA_Aspect_Strength`), which it deletes | half, rounded down | — |
| Reset | 0 at `EnteredCombat` (:1194), cleared by `PROC_ARCANA_Aspect_Reset` | — | — |

### 3 · The forms — *Drawing Steel*, Lion, Maiden, the Villain's ward

Combat starts in the Maiden; any weapon attack puts the Lionheart in the Lion; a card's side puts them in its form
(DESIGN §5). Ranks at 4 and 8.

`Arcana_Passive_DrawingSteel`, `LIONHEART_LION`, `_4`, `_8`, `LIONHEART_MAIDEN`, `_4`, `_8`, `LIONHEART_VILLAIN_WARDED`, `_4`, `_8`, goal `ARCANA_Lionheart_DrawingSteel`

| Rule | How it is built | Value (25) | Anchor |
|---|---|---|---|
| Rank choice | The generated **form-switch blocks** `<ENTER_LION>` / `<ENTER_MAIDEN>`: `IF(ClassLevelHigherOrEqualThan(8,'Arcana')):ApplyStatus(SELF,LIONHEART_LION_8,100,-1);IF(ClassLevelHigherOrEqualThan(4,'Arcana') and not ClassLevelHigherOrEqualThan(8,'Arcana')):…_4…;IF(not ClassLevelHigherOrEqualThan(4,'Arcana')):…LIONHEART_LION…` | ranks at 4 and 8 | `ClassLevelHigherOrEqualThan` (mod) |
| One form at a time | The three Lion statuses share `StackId "LIONHEART_LION"`, the Maiden's `"LIONHEART_MAIDEN"`; each form's `OnApplyFunctors` removes the other form's three statuses `IF(not HasStatus('LIONHEART_INFINITY'))` | — | — |
| Enter the Maiden at combat start | `Arcana_Passive_StandBeforeTheBeast` also has `OnCombatStarted` → `<ENTER_MAIDEN>` (functor guarded by `context.HasContextFlag(StatsFunctorContext.OnCombatStarted)`) | — | `OnCombatStarted` 2× vanilla; `HasContextFlag` (vanilla `ExtraAttack`) |
| Weapon attack → Lion | `Arcana_Passive_DrawingSteel`: `StatsFunctorContext "OnAttack"`, `Conditions "IsWeaponAttack()"`, `StatsFunctors "<ENTER_LION>"` | — | `IsWeaponAttack()` 75× |
| Out of combat | Osiris removes both forms and the wards at the end (`PROC_ARCANA_Aspect_Reset`) | — | — |
| Lion: damage on the Villain | Lion status `Boosts "IF(HasStatus('LIONHEART_VILLAIN',context.Target,context.Source) and IsWeaponAttack() and HasDamageEffectFlag(DamageFlags.Hit)):CharacterWeaponDamage(1d4)"` | 1d4 / 1d6 / 1d8 | Hunter's Mark boost |
| Lion: reduction | Lion status `Boosts "IF(IsWeaponAttack()):DamageReduction(All,Flat,2)"` | 2 / 3 / 4 | `DamageReduction(All, Flat, 1000)`; Heavy Armour Master `IF(…):DamageReduction(Slashing, Flat, 3)` — the context of the condition is **P3** |
| Maiden: AC | Maiden status `Boosts "IF(not WearingArmor(context.Source)):ACOverrideFormula(10,true,Dexterity,Strength);IF(WearingArmor(context.Source)):AC(1)"` | 10 + DEX + STR; light +1 / +1 / +2 | Barbarian `ACOverrideFormula(10,true,Dexterity,Constitution)`; `WearingArmor(context.Source)` 10× — IF in a status boost is **P4** |
| Maiden: sheathed | Maiden status field `Sheathing "Sheathed"` | — | DESIGN §12.2, **P5** (cosmetic) |
| Maiden: the ward | Osiris: when a Maiden status lands on the Lionheart (`StatusApplied`, :1169), apply `LIONHEART_VILLAIN_WARDED_<rank>` to each Villain (source the Lionheart, duration −1); remove it when the Maiden goes; a new Villain gets it if the Lionheart is in the Maiden | — | — |
| The ward's penalty | `LIONHEART_VILLAIN_WARDED`: `Boosts "IF(not HasAnyStatus({'LIONHEART_MAIDEN','LIONHEART_MAIDEN_4','LIONHEART_MAIDEN_8','LIONHEART_LION','LIONHEART_LION_4','LIONHEART_LION_8'},{},{},context.Target)):RollBonus(Attack,-1d4)"` (weapon and spell attack rolls) | −1d4 / −1d6 / −1d8 | `RollBonus(Attack,-1d4)` / `-1d6` vanilla; **−1d8 has no example — P6** |
| Look | Lion and Maiden statuses `ForceOverhead`, icons by the Icon Artist; the ward shows on the Villain | — | — |

### 4 · *The Garland I* (level 2) — *Unbowed*, *Turn the Blow*

`Arcana_Passive_TheGarland_I`, `Interrupt_Arcana_Inner_Reaction_TurnTheBlow`

| Rule | How it is built | Value (25) | Anchor |
|---|---|---|---|
| *Unbowed* (Lion) | Status `LIONHEART_UNBOWED` (hidden) `Boosts "StatusImmunity(SG_Prone);Tag(CANT_SHOVE_THROW)"`; each Lion rank applies it in `OnApplyFunctors` when the Lionheart has *The Garland I*, the Maiden ranks remove it, and a Lion leaving with no Lion left removes it (`OnRemoveFunctors`). A Boost `IF` on the form in the passive did not hold (L2.1, LH89) | — | `StatusImmunity(SG_Prone)` vanilla; immunity to shove: vanilla anti-push boost — **P7** (plan B: Prone immunity only) |
| *Turn the Blow* (Maiden) | Interrupt on `OnPostRoll` of an enemy's attack whose target is an ally within the interrupt range, the attacker within 1.5 m of the Lionheart, the Lionheart in the Maiden; `Properties "UseSpell(OBSERVER_SOURCE,Target_Arcana_Inner_Spell_TurnTheBlow,true,true,true)"` (the Lionheart casts it, LH93, P19; with vanilla Riposte's `SWAP` the attacked ally cast it; the inner spell, no cost, `Force(1.5,OriginToEntity,Aggressive)` on the attacker; a `Force` on `OBSERVER_SOURCE` did not push, L2.4, LH90); `Cost "ReactionActionPoint:1"`; doesn't change the roll | 1.5 m | `Target_Shove` `Force(ShoveDistance,OriginToEntity,Aggressive)`; the mod's interrupts in `Interrupt.txt` |

### 5 · Card · *Claw / Grip* (cantrip, Action)

`Target_Arcana_Drawn_Gen_ClawGrip` → `Target_Arcana_Created_Spell_ClawGrip_Claw`, `Target_Arcana_Created_Spell_ClawGrip_Grip`, `LIONHEART_GRIPPED`

| Side | How it is built | Value (25) | Anchor |
|---|---|---|---|
| Container | Level 0, `UseCosts "ActionPoint:1"`, no slot; `IsLinkedSpellContainer` | — | `Target_Arcana_Drawn_Gen_Command` |
| *Lion's Claw* | `using "Target_MainHandAttack"`, `SpellRoll "Attack(AttackType.MeleeWeaponAttack)"`, `SpellSuccess "DealDamage(MainMeleeWeapon, MainMeleeWeaponDamageType);Force(1.5,OriginToEntity,Aggressive);ExecuteWeaponFunctors(MainHand)"`; the weapon attack enters the Lion through *Drawing Steel* | shove 1.5 m | `Target_PushingAttack` / `Target_TripAttack` |
| *Maiden's Grip* | `SpellRoll "not SavingThrow(Ability.Strength, SourceSpellDC())"`, `SpellSuccess "DealDamage(StrengthModifier*<k>,Bludgeoning,Magical);ApplyStatus(LIONHEART_GRIPPED,100,1)"`, `SpellFail ""` (no damage on a success); `SpellProperties "<ENTER_MAIDEN>"`; k by `ClassLevelHigherOrEqualThan(5/10,'Arcana')` branches | ×1 / ×2 / ×3 at 1 / 5 / 10; movement 0 | `Target_DisarmingAttack` save pattern; `HAMSTRING` `ActionResourceMultiplier(Movement,…)` → `LIONHEART_GRIPPED` `ActionResourceMultiplier(Movement,0,0)`; `StrengthModifier*N` is **P8** |

### 6 · Card · *Pounce / Shelter* (level 1, Bonus Action)

`Target_Arcana_Drawn_Gen_PounceShelter` (+ `_2`…`_6`) → `Projectile_Arcana_Created_Spell_PounceShelter_Pounce`, `Target_Arcana_Created_Spell_PounceShelter_Shelter`; `LIONHEART_POUNCE`, `_2`…`_6` (new ids)

| Side | How it is built | Value (25) | Anchor |
|---|---|---|---|
| Container | Level 1, `UseCosts "BonusActionPoint:1;SpellSlotsGroup:1:1:1"`; variants `_2`–`_6` generated | — | — |
| *Lion's Pounce* | `using "Projectile_Jump"`, `SpellJumpType "Pounce"`, `TargetConditions` an enemy, range 9 m, no opportunity attacks (`IgnoreAoO` in `SpellFlags`: the jump alone drew them, L1.32 / ARC-0040), `Cooldown "OncePerTurn"`; `SpellProperties` applies `LIONHEART_POUNCE_<slot>` to SELF (1 turn), then `<ENTER_LION>` (a jump is not a weapon attack, so *Drawing Steel* never caught it: ARC-0041, LH92) | 9 m; 1d6 + 1d6 per slot above 1 (LH87) | `Projectile_Pounce_Panther_Summon` |
| `LIONHEART_POUNCE_N` | Boost `IF(IsWeaponAttack() and HasDamageEffectFlag(DamageFlags.Hit)):CharacterWeaponDamage(<N+1>d6)`; `RemoveEvents "OnAttack"` with `RemoveConditions "IsWeaponAttack()"`; `TickType "EndTurn"` | — | Hunter's Mark boost; remove-on-attack — **P9** |
| *Maiden's Shelter* | Target an adjacent ally (`Ally() and not Self()`, range 1.5 m); `SpellProperties "Force(-<d>,OriginToEntity,Friendly);ApplyStatus(SELF,LIONHEART_SHELTER_STRIDE,100,1);<ENTER_MAIDEN>"` — a negative `Force` pulls the ally past the Lionheart, behind them (the Owner's Toolkit change, LH94); no `Aggressive`, no fall damage, no Prone | 9 m movement; ally 5 m + 1.5 m per slot above 1 | `Force`; the movement as vanilla `DASH` gives it |
| `LIONHEART_SHELTER_STRIDE` | Visible BOOST with the card's name and icon: Boost `ActionResource(Movement,9,0)`, `TickType "EndTurn"`. Replaces `RestoreResource(SELF,Movement,9,0)`, which only refills spent movement (ARC-0041, LH92) — **P18** | 9 m | vanilla `DASH`, Mobile |

### 7 · Card · *Rend / Throw* (level 1, Action, price 2)

`Target_Arcana_Drawn_Gen_RendThrow` (+ `_2`…`_6`) → `Target_Arcana_Created_Spell_RendThrow_Rend`, `Target_Arcana_Created_Spell_RendThrow_Throw`; `LIONHEART_THROWN_TECH`, `Projectile_Arcana_Inner_Spell_RendThrow_Landing` (+ `_2`…`_6`, LH86); goal `ARCANA_Lionheart_RendThrow`

| Side | How it is built | Value (25) | Anchor |
|---|---|---|---|
| *Lion's Rend* | Weapon attack (`using "Target_MainHandAttack"`); `SpellProperties "IF(<has 2>):ApplyStatus(SELF,LIONHEART_COURAGE_SPEND_2_TECH,100,0)"` (the spend happens on the cast, hit or miss); `SpellSuccess "DealDamage(MainMeleeWeapon + <N>d8, MainMeleeWeaponDamageType);IF(<has 2>):ApplyStatus(BLEEDING,100,2);ExecuteWeaponFunctors(MainHand)"` | 1d8 + 1d8 per slot above 1 (LH87); Bleeding 2 turns | `Target_TripAttack` (`MainMeleeWeapon + X`); `ApplyStatus(BLEEDING,100,2)` 28× |
| *Maiden's Throw* | `TargetConditions "… and TargetSizeEqualOrSmaller(Size.Large) and CanShoveWeight() and IsMovable()"` (the vanilla size test, L1.39 / ARC-0040); `SpellRoll "not SavingThrow(Ability.Strength, SourceSpellDC())"`; `SpellSuccess "DealDamage(StrengthModifier*N,Bludgeoning,Magical);Force(<d>,OriginToEntity,Aggressive);ApplyStatus(PRONE,100,1);ApplyStatus(LIONHEART_THROWN_TECH,100,1)"`; `SpellFail "DealDamage((StrengthModifier*N)/2,Bludgeoning,Magical)"`; with 2 Courage: farther and `DealDamage(2d4,Bludgeoning)`; `SpellProperties` spend 2 under `<has 2>` and `<ENTER_MAIDEN>`; `SpellFlags` add `AddFallDamageOnLand` | ×slot; 4.5 m + 1.5 m per slot above 1; +3 m and +2d4 with 2 Courage; up to Large | `Target_Shove` (`Force`, `AddFallDamageOnLand`); `SizeEqualOrSmaller(Size.Large)` 12×; half damage `(Nd6)/2` (`Dethrone`) |
| The landing (LH80) — **on alert** | The Owner's idea (LH85): a helper status on the thrown enemy, and Osiris casts at the point where it lies. (1) The Throw applies `LIONHEART_THROWN_TECH` (1 turn) to the enemy it throws. (2) `UsingSpellOnTarget(_LH,_T,_Spell,…)` (:1269) with a Throw variant records `DB_ARCANA_Lionheart_Thrown(_LH,_T,_Landing)`, the landing spell read from the table `DB_ARCANA_Lionheart_ThrowLanding(Throw, Landing)` (one row per slot variant). (3) `ForceMoveEnded(_LH,_T,_)` (:1297) — the forced move is over — and `_T` still has the helper: `GetPosition(_T,_X,_Y,_Z)` (:624), then `CreateExplosionAtPosition(_X,_Y,_Z,_Landing,1,_LH)` (:785); remove the helper and the row. (4) The landing spell: radius 1.5 m, `TargetConditions "not Self() and not HasStatus('LIONHEART_THROWN_TECH') and Character()"` (the thrown enemy and the Lionheart are spared), `SpellRoll "not SavingThrow(Ability.Strength, SourceSpellDC())"`, `SpellSuccess "DealDamage(StrengthModifier*N,Bludgeoning,Magical);ApplyStatus(PRONE,100,1)"`, `SpellFail` half the damage; no animation of its own. The helper is removed by its 1 turn if the move never ends (no row left behind) | the same damage as the main target; 1.5 m | `CreateExplosionAtPosition` + `GetPosition` as in `ARCANA_Aspect_HighPriestess.txt` (the Splinter explosion); `ForceMoveEnded` has no use in the mod yet — **P10** |

### 8 · *Second Edge* (level 5)

After a weapon attack with the Action, with 1 Courage or more, one more weapon attack; using it spends 1 (DESIGN §6.7).

`Arcana_Passive_SecondEdge`, `LIONHEART_SECOND_EDGE`, `LIONHEART_SECOND_EDGE_Q` (new ids), `LIONHEART_SECOND_EDGE_FREE_TECH`

| Rule | How it is built | Value (25) | Anchor |
|---|---|---|---|
| The extra attack | The vanilla `ExtraAttack` passive copied with its own pair: `OnCast` / `OnStatusApplied` / `OnStatusRemoved` functors, `LIONHEART_SECOND_EDGE_Q` → `LIONHEART_SECOND_EDGE` (`using "EXTRA_ATTACK"`); the passive's `Conditions` add `<has 1> or HasStatus('LIONHEART_SECOND_EDGE_FREE_TECH',context.Source)` | price 1 | `ExtraAttack`; `WILDSTRIKE_EXTRA_ATTACK` / `_Q` |
| The spend | `LIONHEART_SECOND_EDGE` `OnRemoveFunctors` add `IF(not RemoveCause(StatusRemoveCause.TimeOut) and not HasStatus('LIONHEART_SECOND_EDGE_FREE_TECH')):ApplyStatus(SELF,LIONHEART_COURAGE_SPEND_1_TECH,100,0)` — used = removed by a cause other than the timeout | — | `EXTRA_ATTACK` `OnRemoveFunctors` (`RemoveCause(StatusRemoveCause.TimeOut)`) — **P11** |
| Other extra attacks | Shares `StackId "EXTRA_ATTACK"`: a multiclass Extra Attack doesn't stack with it (vanilla rule) | — | `EXTRA_ATTACK_Q` `StackId` |

### 9 · Card · *Strangle the Lion* (ultimate, level 5, card level 3)

`Target_Arcana_Drawn_Spell_StrangleTheLion` (+ `_4`…`_6`), `LIONHEART_STRANGLE_2_TECH`…`_7_TECH`

| Rule | How it is built | Value (25) | Anchor |
|---|---|---|---|
| Target and gate | `TargetConditions "HasStatus('LIONHEART_VILLAIN',context.Target,context.Source) and <has 2> and <card marker>"`; `Cooldown "OncePerCombat"`; `UseCosts "ActionPoint:1;SpellSlotsGroup:1:1:3"` | at least 2 | `Cooldown OncePerCombat` vanilla |
| No save | `SpellProperties` (no `SpellRoll`): `ApplyStatus(RESTRAINED,100,2);DealDamage(<2 + slot − 3>d8,Bludgeoning,Magical)` | Restrained 2 turns; 2d8 (+1d8 per slot above 3) | vanilla `RESTRAINED` |
| Courage damage | `IF(HasStatus('LIONHEART_COURAGE_N',context.Source)):ApplyStatus(LIONHEART_STRANGLE_N_TECH,100,0)` for N = 2…7 (generated); each `_N_TECH` `OnApplyFunctors "DealDamage(Nd8,Bludgeoning,Magical)"` with the Lionheart as source | +1d8 per Courage | **P12** (plan B: the N branches deal the damage in the spell itself) |
| Spend all, then the Lion | `ApplyStatus(SELF,LIONHEART_COURAGE_SPEND_ALL_TECH,100,0);<ENTER_LION>;ApplyStatus(SELF,LIONHEART_SECOND_EDGE_FREE_TECH,100,1);ApplyStatus(SELF,LIONHEART_SECOND_EDGE,100,1)`; `RequirementConditions` = Courage 2–7 | Second Edge at once, free (LH93, P21) | — |

### 10 · Card · *Roar / Seal* (level 6, card level 3)

`Target_Arcana_Drawn_Gen_RoarSeal` (+ `_4`…`_6`) → `Shout_Arcana_Created_Spell_RoarSeal_Roar`, `Target_Arcana_Created_Spell_RoarSeal_Seal`; `LIONHEART_SEALED`

| Side | How it is built | Value (25) | Anchor |
|---|---|---|---|
| *Lion's Roar* | Shout, `AreaRadius 6`, enemies; `SpellRoll "not SavingThrow(Ability.Wisdom, SourceSpellDC())"`; `SpellSuccess "DealDamage(2d4,Thunder,Magical);ApplyStatus(FRIGHTENED,100,<2 + slot − 3>)"`; `SpellFail "DealDamage((2d4)/2,Thunder,Magical)"`; `<ENTER_LION>` | 6 m; 2d4 Thunder; Frightened 2 turns +1 per slot above 3 | `Shout_GoadingRoar_Bear_Summon` (`AreaRadius 9`, WIS save) |
| *Maiden's Seal* | `SpellRoll "not SavingThrow(Ability.Strength, SourceSpellDC())"`; `SpellSuccess "DealDamage(StrengthModifier*N,Bludgeoning,Magical);ApplyStatus(LIONHEART_SEALED,100,<2 + slot − 3>)"`; `SpellFail` half damage; `<ENTER_MAIDEN>` | ×slot; 2 turns +1 per slot above 3 | — |
| `LIONHEART_SEALED` | `using "SILENCED"` (or `Boosts` of `SILENCED`) + `ActionResourceBlock(ReactionActionPoint)`; `OnApplyFunctors "BreakConcentration()"`; `ForceOverhead` | — | `BreakConcentration()` 48×; `ActionResourceBlock(ReactionActionPoint)` 52× |

### 11 · *The Garland II* (level 7)

`Arcana_Passive_TheGarland_II`, `LIONHEART_GARLAND_AURA`, `LIONHEART_GARLAND`

| Rule | How it is built | Value (25) | Anchor |
|---|---|---|---|
| Lion: reduction vs spells | Sub-statuses `LIONHEART_GARLAND_LION_4` / `_8` (hidden, `Boosts "IF(not (IsWeaponAttack() or SpellTypeIs(SpellType.Throw))):DamageReduction(All,Flat,3|4)"`), applied and removed with the Lion by the passive: `StatsFunctorContext "OnStatusApplied;OnStatusRemoved"`, `IF(context.HasContextFlag(StatsFunctorContext.OnStatusApplied) and StatusId('LIONHEART_LION_4')):ApplyStatus(LIONHEART_GARLAND_LION_4,100,-1)` / `IF(context.HasContextFlag(StatsFunctorContext.OnStatusRemoved) and not HasStatus('LIONHEART_LION_4')):RemoveStatus(…)`. The passive's old `Boosts` read `HasStatus(…,context.Source)`, and on damage taken `context.Source` is the attacker: it never matched (L7.3, LH94). Rank 1 can't occur at level 7 | 3 / 4 | vanilla `MAG_CHARGED_LIGHTNING` (apply / remove with a status); Heavy Armour Master — **P3** |
| Maiden: allies' AC | The Maiden statuses at rank 4 and 8 apply `LIONHEART_GARLAND_AURA` while the Lionheart has the passive; the aura `AuraRadius 3`, `AuraStatuses "TARGET:IF(Ally() and not Self()):ApplyStatus(LIONHEART_GARLAND)"`; `LIONHEART_GARLAND` `Boosts "AC(1)"` | +1 AC, 3 m | aura fields (vanilla auras) |
| Cap 5 | The passive is the Osiris band for the cap (§2) | 5 | — |

### 12 · *The Ordeal* (level 9)

An ally downed within 9 m: the enemy that downed them becomes the Villain and Courage fills (DESIGN §7.5).

`Arcana_Passive_TheOrdeal`, goal `ARCANA_Lionheart_TheOrdeal`

| Rule | How it is built | Value (25) | Anchor |
|---|---|---|---|
| Who downed the ally | Osiris row `DB_ARCANA_Lionheart_LastHit(_Ally,_Attacker)` kept from `AttackedBy` (:1184), the attacker resolved through `_AttackOwner` | — | — |
| Trigger | `DownedChanged(_Ally,1)` (:391), `HasPassive(_LH,"Arcana_Passive_TheOrdeal",1)`, `GetDistanceTo(_LH,_Ally) <= 9.0`, `IsEnemy(_LH,_Attacker,1)` | 9 m | — |
| Effect | The attacker replaces the Villain (Tier II: the head with the lower max HP) without halving; Courage fills to the cap; if it already is a Villain, only the fill | cap | DESIGN §7.5 |

### 13 · Card · *Fang / Palm* (level 10, card level 5, price 3)

`Target_Arcana_Drawn_Gen_FangPalm` (+ `_6`) → `Target_Arcana_Created_Spell_FangPalm_Fang`, `Target_Arcana_Created_Spell_FangPalm_Palm`

| Side | How it is built | Value (25) | Anchor |
|---|---|---|---|
| *Lion's Fang* | Weapon attack; `SpellProperties` spend 3 under `<has 3>`; `SpellSuccess "DealDamage(MainMeleeWeapon + <5|6>d8, MainMeleeWeaponDamageType);IF(HasStatus('BLEEDING')):RemoveStatus(BLEEDING);IF(HasStatus('BLEEDING')):ApplyStatus(GAPING_WOUND,100,2);IF(<has 3>):ApplyStatus(HAMSTRING,100,2);ExecuteWeaponFunctors(MainHand)"` (the Bleeding test is read before the remove — order in the list) | 8d8 (+1d8 at slot 6); Gaping Wound 2; Hamstring 2 | `GAPING_WOUND`, `HAMSTRING` vanilla |
| *Maiden's Palm* | `SpellRoll "not SavingThrow(Ability.Strength, SourceSpellDC())"`; main target: `DealDamage(StrengthModifier*N,Bludgeoning,Magical)` (half on a success) + `ApplyStatus(DISARMED…)` on a failure; the group: `SpellProperties` with an area of 1.5 m around the Lionheart — `AreaRadius` on the side, `TargetConditions` enemy — each one saves and is Disarmed on a failure, no damage | ×slot (main target only); Disarmed 2 turns, +1 at slot 6, +2 with 3 Courage | `Target_DisarmingAttack` `IF(not SavingThrow(Ability.Strength, ManeuverSaveDC())):ApplyStatus(DISARM,100,0)`; `DISARM` → `DisarmWeapon()` |
| "Of the Lionheart's choice" | Built as **every enemy within 1.5 m** (the engine has no pick-several for one save); allies are never targeted | — | **P13** (an Owner decision if the choice matters) |
| Disarmed and the jaws | `DISARM` drops the weapon (duration 0) and `DISARMED` lasts **1 turn** (the weapon is picked up again anyway); then `LIONHEART_CLOSED_JAWS` (visible, `ForceOverhead`; `Boosts "Disadvantage(AttackRoll);ActionResourceBlock(ReactionActionPoint)"`) for 2 turns, 3 at slot 6, +1 under `<has 3>` (LH94) | 1; 2 / 3 / +1 | **P14** |

### 14 · Card · *Lion's Judgement* (capstone, level 11, card level 6)

`Target_Arcana_Drawn_Spell_LionsJudgement`, `LIONHEART_JUDGEMENT_STRIDE`, goal `ARCANA_Lionheart_LionsJudgement`

| Rule | How it is built | Value (25) | Anchor |
|---|---|---|---|
| Gate | `TargetConditions "Enemy() and <has 5> and <card marker>"`; `RequirementConditions "<has 5>"` (the button is off below 5, LH94); `Cooldown "OncePerRest"` (Long Rest; 12 entries in the mod use it); `UseCosts "ActionPoint:1;SpellSlotsGroup:1:1:6"`; `SpellProperties` spend 5. *Unique* is the deck's rule (one copy, §17), not a Stats flag | 5 Courage | the mod's `OncePerRest` cards |
| The strike | Weapon attack with **Advantage**; on a hit: `IF(HasHPPercentageLessThan(20)):Kill();IF(not HasHPPercentageLessThan(20)):DealDamage(10d8,Radiant,Magical)` + the weapon damage; no HP cap (LH94) | 20%, 10d8 Radiant | `Target_PowerWordKill` (`Kill()`, `HasHPLessThan(101)`); Advantage is **P16** |
| After a kill | Osiris: `UsingSpellOnTarget` (:1269) with the Judgement records `(_LH,_T)`; `Died(_T)` while recorded → `ApplyStatus(_LH,"LIONHEART_JUDGEMENT_STRIDE",6.0,1,_LH)`; the row is cleared at the Lionheart's `TurnEnded`. The stride `Boosts "ActionResource(Movement,12,0)"` and its `OnApplyFunctors` run `<ENTER_MAIDEN>` | 12 m | `ActionResource(Movement, 10, 0)` vanilla |

### 15 · The Awakening — 8 · Strength

Courage spent wakes the tiers at 3 / 5 / 8 (DESIGN §8): *Wear the Hide* and *Infinity* (I), *Many Heads* (II), *The
Twelfth Labour* (III).

`Arcana_Passive_Aspect_Strength_Awakening`, `_I`, `_II`, `_III` · `ASPECT_AWAKENED_STRENGTH`, `_I`, `_II`, `_III` ·
`ASPECT_PROGRESS_STRENGTH` (+ `_I`/`_II`/`_III` from `gen_awakening_progress.pl`, the Fool's pattern) ·
`Shout_Arcana_Created_Spell_Aspect_Infinity`, `LIONHEART_INFINITY`, `LIONHEART_WEAR_THE_HIDE`,
`LIONHEART_TWELFTH_LABOUR`, `LIONHEART_TWELFTH_LABOUR_DOWNED`, goal `ARCANA_Aspect_Strength`

| Rule | How it is built | Value (25) | Anchor |
|---|---|---|---|
| Registration | Rows in `ARCANA_Aspect_Common` `PROC_ARCANA_Aspect_Init`: `DB_ARCANA_Aspect("STRENGTH","ASPECT_PROGRESS_STRENGTH","ASPECT_AWAKENED_STRENGTH","Arcana_Passive_Aspect_Strength_I")`, `DB_ARCANA_AspectTier("STRENGTH",1…3,…,3/5/8)`, `DB_ARCANA_AspectShow("STRENGTH","COUNT")`, `DB_ARCANA_AspectProgress` rows | 3 / 5 / 8 | the `"FOOL"` rows |
| Progress | Each spend in §2 adds to `DB_ARCANA_Lionheart_Spent(_LH,N)` and calls `PROC_ARCANA_Aspect_Progress(_LH,"STRENGTH",N)` | cumulative in the fight | `PROC_ARCANA_Aspect_Progress` |
| *Wear the Hide* (I) | Osiris on `PROC_ARCANA_Lionheart_VillainFalling` with Cause `DIED` and Tier I reached (LH93): Courage kept whole; `ApplyStatus(_LH,"LIONHEART_WEAR_THE_HIDE",6.0,…)` (1 turn); the status `Boosts "Resistance(All,Resistant)"` | 1 turn | plain `Resistant` only (the `…ToMagical` flags crash) |
| *Infinity* (I) | Created by Tier I (the mod's Aspect-card pattern, `ASPECT_AWAKENED_STRENGTH`); Shout, Bonus Action, 0 cost, `Cooldown "OncePerCombat"`; applies `LIONHEART_INFINITY` (2 turns), then both form blocks; the forms' removal of each other checks `LIONHEART_INFINITY` (§3); when it ends, `ARCANA_Lionheart_DrawingSteel` removes the form not entered last, every rank (`DB_ARCANA_Lionheart_LastForm`; the Maiden when none was entered after; L3.8, LH91) | 2 turns | the other Aspect cards (`Shout_Arcana_Created_Spell_Aspect_*`) |
| *Many Heads* (II) | `PROC_ARCANA_Aspect_OnTier(_LH,"STRENGTH",2)` → a second Villain row by the same rule; each head lives on its own; the gain cap of §2 applies | two Villains | the Common hook |
| *The Twelfth Labour* (III) | Osiris keeps `LIONHEART_TWELFTH_LABOUR` on the Lionheart while Tier III is reached, a Villain stands and it hasn't fired this combat; the status `Boosts "DownedStatus(LIONHEART_TWELFTH_LABOUR_DOWNED,5)"`; the DOWNED status `OnApplyFunctors "RemoveStatus(LIONHEART_TWELFTH_LABOUR);RegainHitPoints(MaxHP);ApplyStatus(LIONHEART_COURAGE_FILL_TECH,100,0)"` | HP and Courage to the maximum; once per combat | `RELENTLESS_ENDURANCE` / `_DOWNED` (`RegainHitPoints(1,Guaranteed)`) — full heal value is **P15** |

### 16 · Lists, progression, class, skill list, preset, defaults, starting gear

| Piece | What | Where |
|---|---|---|
| Progression `7643bf5a-62fa-44c4-ab73-572e655554d2` (Lionheart) | Levels 1–12 per the table below; level 1 loses the Heartsong placeholder; the multiclass row grants the same passives | `Progressions/Progressions.lsx` |
| Spell lists | One list per level that adds a card (1, 5, 6, 10, 11) and the Tier I Aspect card through the Awakening | `Lists/SpellLists.lsx` (new UUIDs) |
| Passive lists | Level 1, 2, 5, 7, 9 and the tiers | `Lists/PassiveLists.lsx` |
| Skill list *The Lion Tamer* | Animal Handling, Insight, Persuasion, Medicine, Athletics, Intimidation, Perception, Survival; choose 4, then 2 Expertise | `Lists/SkillLists.lsx` |
| Ability preset *Heart and Hand* | STR 15 · DEX 10 · CON 13 · INT 15 · WIS 10 · CHA 8 | `CharacterCreationPresets/` |
| Defaults | Default spells / passives for the new lists | `DefaultValues/` |
| ClassDescription `4aeb16da-0119-4ba3-98df-34a0c1517be9` | Name *Lionheart* (kept), `SoundClassType Fighter` (kept), texts from DESIGN §11 | `ClassDescriptions/ClassDescriptions.lsx` |
| Armour and weapons | Light armour; the bladed list of DESIGN §3 | progression level 1 `Boosts` (`Proficiency(…)`) |
| Starting gear | `EQP_CC_Lionheart` (already in the game) | — |

## What each level grants

| Level | Passives added | Spells (list) | Other |
|---|---|---|---|
| 1 | `Arcana_Passive_StandBeforeTheBeast;Arcana_Passive_DrawingSteel;Arcana_Passive_OneBeast` | `Target_Arcana_Drawn_Gen_ClawGrip;Target_Arcana_Drawn_Gen_PounceShelter;Target_Arcana_Drawn_Gen_RendThrow` | Courage cap 3; the forms rank 1; skill list, preset, proficiencies |
| 2 | `Arcana_Passive_TheGarland_I` | `Interrupt_Arcana_Inner_Reaction_TurnTheBlow` (through the passive) | — |
| 3 | `Arcana_Passive_Aspect_Strength_Awakening;Arcana_Passive_Aspect_Strength_I` | — (Tier I creates *Infinity*) | — |
| 4 | — | — | the forms rank 2 (`ClassLevelHigherOrEqualThan(4)`); feat |
| 5 | `Arcana_Passive_SecondEdge` | `Target_Arcana_Drawn_Spell_StrangleTheLion` | — |
| 6 | — | `Target_Arcana_Drawn_Gen_RoarSeal` | — |
| 7 | `Arcana_Passive_Aspect_Strength_II;Arcana_Passive_TheGarland_II` | — | Courage cap 5 |
| 8 | — | — | the forms rank 3; feat |
| 9 | `Arcana_Passive_TheOrdeal` | — | — |
| 10 | — | `Target_Arcana_Drawn_Gen_FangPalm` | Grip ×3 (cantrip step) |
| 11 | — | `Target_Arcana_Drawn_Spell_LionsJudgement` | — |
| 12 | `Arcana_Passive_Aspect_Strength_III` | — | Courage cap 7 |
| 13–20 | — | — | reserved, like the rest of the class |

## Probes

Each probe is a test in `QA_ARC-0009` (the id in brackets); a failed probe uses its plan B, and a plan B that changes the
design goes to the Owner (OR-1).

| # | Question | Plan B | Test |
|---|---|---|---|
| P1 | An `OnAttacked` passive fires on a miss and can apply a status to the attacker with the Lionheart as cause | Osiris `AttackedBy` (hits only) + an `OnAttacked` self tech for misses; or misses don't count (decision) | L1.9 |
| P2 | A card's rider reads Courage before the same cast's spend lands | Spend and rider both in `SpellSuccess` (a miss then spends nothing — decision) | L1.37 |
| P3 | `IF(IsWeaponAttack()):DamageReduction(…)` in the Lion status reduces only weapon hits on the Lionheart | Two statuses: the reduction always, and the Garland II passive as the spell part; or `IsWeaponAttack()` → `IsWeaponAttack() or IsUnarmedAttack()` | L1.21, L7.3 |
| P4 | `IF(WearingArmor(context.Source))` inside a status boost switches the Maiden's AC | The Maiden's `OnApplyFunctors` apply one of two sub-statuses by armour | L1.26, L1.27 |
| P5 | `Sheathing "Sheathed"` keeps the weapon sheathed in the Maiden | None needed (cosmetic) — note | L1.18 |
| P6 | `RollBonus(Attack,-1d8)` works | `-1d6-1` (Owner decides) | L8.2 |
| P7 | The Lion can be made immune to being shoved | Prone immunity only; note in the text | L2.2 |
| P8 | `StrengthModifier*N` parses in `DealDamage` | The sum `StrengthModifier+StrengthModifier+…` (generated) | L1.30 |
| P9 | `LIONHEART_POUNCE_N` is removed by the first weapon attack, hit or miss | Remove at `OnDamage` and at the end of the turn | L1.33 |
| P10 | **On alert (Owner, LH85).** `ForceMoveEnded` fires when the Throw's `Force` ends, with the Lionheart as `_Source`, and the explosion at `GetPosition` hits the creature it landed on with the Lionheart's DC | (a) `ForceMoveEnded` doesn't fire or names another source: a `TimerLaunch` (:676) of about 1.5 s after the helper lands, then the same position and explosion; (b) nothing works: the landing rule is dropped (LH80 → Owner) | L1.42 |
| P11 | `RemoveCause(StatusRemoveCause.TimeOut)` tells a used *Second Edge* from an unused one | Spend on the extra attack's `OnCast` through the queue | L5.2 |
| P12 | A status's `DealDamage` keeps the Lionheart as source (DC, kill credit) | The damage branches in the spell itself | L5.5 |
| P13 | *Palm*'s group: every enemy within 1.5 m saves | — (if the Owner wants a choice: one container child per target count) | L10.4 |
| P14 | The Disarmed turns hold (the weapon can't be picked up) | Disarmed with the weapon dropped once, no duration | L10.5 |
| P15 | The Twelfth Labour's DOWNED status heals to full HP | `RegainHitPoints(MaxHP)` → a large flat heal capped by max HP | L12.2 |
| P16 | *Lion's Judgement* rolls with Advantage | A 1-turn self status `Advantage(AttackRoll)` applied in `SpellProperties` before the roll | L11.1 |
| P17 | Every paid *Rend* counts 2 towards the Awakening: the cards' `LIONHEART_COURAGE_SPEND_2_TECH` reaches `PROC_ARCANA_Lionheart_Courage_Count` and the *Awakening Progress* countdown drops by 2 (ARC-0040 F6: Tier I did not wake in the playtest) | A debug status per step of the chain, to find where it stops | L3.13 |
| P18 | A Boost `ActionResource(Movement,9,0)` applied in the middle of the turn raises the movement left this turn (ARC-0041 G1) | `ActionResourceMultiplier(Movement,200,0)`, as the vanilla Dash | L1.35 |
| P19 | `UseSpell(OBSERVER_SOURCE,…)` in an interrupt makes the observer (the Lionheart) cast at the source (the attacker) | `UseSpell(SWAP,…)` again (the attacked ally pushes) | L2.4 |
| P20 | `SpellTypeIs(SpellType.Throw)` in a `DamageReduction` condition matches a thrown weapon's hit on the Lionheart | `not HasDamageEffectFlag(DamageFlags.Magical)`, vanilla Heavy Armour Master's | L4.2 |
| P21 | `LIONHEART_SECOND_EDGE` applied by *Strangle the Lion*'s own `SpellProperties` survives that cast and offers the extra attack | apply `LIONHEART_SECOND_EDGE_Q` instead (the passive's queue) | L5.7 |
| P22 | On damage taken, a status boost's `context.Source` is the attacker and `context.Target` the status's owner: `LIONHEART_ONE_BEAST`'s `IF(HasPassive('Arcana_Passive_OneBeast',context.Source) and not HasStatus('LIONHEART_VILLAIN',context.Target))` halves the Lionheart's damage on anyone but a Villain (the same reading explains L7.3) | swap `context.Source` and `context.Target` in that condition | L1.45–L1.48 |

### One Beast (level 1, LH94)

`Arcana_Passive_OneBeast` (`Highlighted`, both level-1 nodes), `LIONHEART_ONE_BEAST_AURA`, `LIONHEART_ONE_BEAST`

| Rule | How it is built | Value (25) | Anchor |
|---|---|---|---|
| The aura | The passive: `StatsFunctorContext "OnCombatStarted"`, `ApplyStatus(SELF,LIONHEART_ONE_BEAST_AURA,100,-1)`. The aura (hidden, `IgnoreResting`): `AuraRadius "18"`, `AuraStatuses "TARGET:IF(Character() and not Self()):ApplyStatus(LIONHEART_ONE_BEAST)"` | 18 m | `LIONHEART_GARLAND_AURA` |
| The halving | `LIONHEART_ONE_BEAST` (hidden) on every other character: `Boosts "IF(HasPassive('Arcana_Passive_OneBeast',context.Source) and not HasStatus('LIONHEART_VILLAIN',context.Target)):DamageReduction(All,Half)"`. No vanilla boost halves the damage a creature deals, so it sits on the targets. Each Villain (two at Tier II) takes full damage | ×0.5 | **P22** |
| Limits | Beyond 18 m the damage is whole. The aura first comes with a fight and then stays (`IgnoreResting`), so the halving also holds out of combat, as the text says; before the Lionheart's first fight the damage is whole | — | — |

## Not in the Lionheart (removed from the game)

The level-1 placeholder copied from the Heartsong (its kit in the Lionheart progression's level 1) is removed when the
progression is rewritten. Nothing else exists under the Lionheart's name.

## Tests

`61.02/Lionheart/QA_ARC-0009.md`, level by level.
