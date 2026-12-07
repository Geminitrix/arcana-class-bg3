---
id: SPEC_ARC-0008
ticket: ARC-0008
status: draft
implementation: owner
author: Mod Engineer
updated: 2026-11-16
---

# SPEC_ARC-0008 · The Kingmaker — implementation plan

> Technical source for building the Kingmaker. The Owner enters it by hand from the Toolkit guide
> **`TOOLKIT_ARC-0008.md`** (the typing view of this spec, ADR-0008). **One stage at a time**; each stage ends with
> its probes in game before the next one is written in full.

**Intent** (ARC-0008): *the Kingmaker makes the party stronger by keeping allies at the top of Fortune's Wheel while
enemies hit the bottom — and every fall beside a reign hurts.*

**Design:** `21.04/Kingmaker/DESIGN.md` · **Decisions:** `21.04/Kingmaker/DECISIONS.md`
(SP47–SP120) · **Numbers:** `25.01/SPL_Kingmaker_*`, `25.02/FEAT_Kingmaker_*` · **Texts:** `32.01/Kingmaker_texts_with_params.md`
(pending the Narrative gate) · **Balance:** `22.05/2026-10-13_ARC-0008_Kingmaker_Balance.md`.

## Global constraints

- Everything in Stats / LSX / Osiris; **no Script Extender** in the mechanic (console edition). The PC deck entries
  (`CardDB.lua`) are a separate stage written by Claude, not typed in the Toolkit.
- Fixed prefixes (ADR-0002): cards `<Type>_Arcana_Card_Spell_*`, created `<Type>_Arcana_Created_*`, utilities
  `<Type>_Arcana_Util_*`, passives `Arcana_Passive_*`, Osiris `ARCANA_` / `DB_ARCANA_` / `PROC_ARCANA_`. New statuses
  use `KINGMAKER_` (positions, crown, techs) and `COURT_` (offices); technical ones end in `_TECH`.
- A card carries the marker `not HasPassive('ARCANA_IS_CARD', context.Source)` in `TargetConditions` (the mod's
  `IsCardSpell()` pattern, e.g. `Target_Arcana_Drawn_Spell_Heartstring`).
- Numbers come from `25`; every vanilla function or field below cites its anchor. Where none exists, the item is a
  **probe** with a plan B.
- Upcast variants (`_2`…`_6`) are **generated** (`82_Automation/stats/gen_upcast_variants.pl`), never typed.
- Visible statuses carry `ForceOverhead`; visible passives `Properties "Highlighted"` (project rule).

## Stages

| Stage | Level | What | Gate |
|---|---|---|---|
| **1** | 1 | **The Wheel core**: four position statuses, King/Regent, the Osiris goal that binds, turns and crowns; *The Rota*; cantrip, *Coronation*, *Dethrone*, *Turn the Spoke*; chassis (ClassDescription, ProgressionDescription, preset, defaults, skill list), level-1 list and progression | **Written in full below**; probes P1–P8 |
| **2** | 3 | *The Crossing* (pairs within 9 m, once per enemy per round), *Atropos' Cut*, Awakening *10 · Wheel of Fortune* (count, lone enemy ×2, Tier I *Tyche*), *Rota Fortunae* | **Written below** (2026-10-14); probes P9–P16 |
| **3** | 5 | *Peripeteia*, *Convene the Court* (container) + King's Hand, Lord Commander, Master of Healing | **Written below** (2026-10-15); Claude implements; probes P17–P24 at the end |
| **4** | 7 | *Hubris*, Tier II *Nemesis*, *Usurp*, Master of Laws, Master of Secrets | **Written below** (2026-10-15); Claude implements; probes P25–P32 at the end |
| **5** | 9 | *Succession*, *Wheel of Ixion* (line + fire surface), Master of Coin, Master of Ships | **Written below** (2026-10-15); Claude implements; probes P33–P40 at the end |
| **6** | 11–12 | *The Wheel Stops*, *Fortune's Reach*, Tier III (allies never Fallen), *Ready: Foreseen*; two Kingmakers keep separate Wheels (SP113, amends SP93) | **Written below** (2026-10-15); Claude implements; probes P41–P48 at the end |
| **6a** | 1–12 | **Owner adjustments** (SP115–SP120): the crown by rounds Reigning, kept off the Wheel; the Court never crowned; the Crossing per Reigning ally and from both sides (1d8 / 2d6 / 2d8); *Swift Shears* (3); *Severance* (4); the Owner's reversed *Atropos' Cut* | **Applied 2026-11-16** by Claude (`[fechado] ARC-0008`), see the section at the end; probes in `QA_ARC-0008` (L1.9–L1.12, L3.9–L3.11, L4.1–L4.3, L5.10–L5.11, L9.7) |
| 7 | — | PC edition `CardDB.lua` (Claude), test cases in `60`, `05` handoff, renames and icons | DoD |

---

## Stage 1 — the Wheel core (level 1)

### Item index — enter top to bottom

| # | Type | Entry | Where in the Toolkit | Needs |
|---|---|---|---|---|
| 01 | Status BOOST | `KINGMAKER_RISING`, `_REIGNING`, `_FALLING`, `_FALLEN` | Stats → StatusData / Status_BOOST | — |
| 02 | Status BOOST | `KINGMAKER_KING`, `KINGMAKER_REGENT` | Stats → StatusData / Status_BOOST | — |
| 03 | Status BOOST | `KINGMAKER_BIND_ALLY_TECH`, `KINGMAKER_BIND_ENEMY_TECH`, `KINGMAKER_STEP_TECH` | Stats → StatusData / Status_BOOST | — |
| 04 | Passive | `Arcana_Passive_TheRota` | Stats → Passive | — |
| 05 | Spell Projectile | `Projectile_Arcana_Drawn_Spell_SpokeOfTheWheel` (cantrip) | Stats → SpellData / Projectile | 01 |
| 06 | Spell Target | `Target_Arcana_Drawn_Spell_Coronation` | Stats → SpellData / Target | 03 |
| 07 | Spell Target | `Target_Arcana_Drawn_Spell_Dethrone` | Stats → SpellData / Target | 03 |
| 08 | Spell Target | `Target_Arcana_Drawn_Spell_TurnTheSpoke` | Stats → SpellData / Target | 01, 03 |
| 09 | Generated | upcast variants of 06–07 | `gen_upcast_variants.pl` | 06, 07 |
| 10 | Osiris goal | `ARCANA_Kingmaker_Wheel` | Stories | 01–03 |
| 11 | Skill list | *The Courtier* | UUID Object Editor → Lists / SkillLists | — |
| 12 | Spell list | *Kingmaker Level 1* | UUID Object Editor → Lists / SpellLists | 05–08 |
| 13 | ClassDescription | the Spinner placeholder → Kingmaker | UUID Object Editor → ClassDescriptions | — |
| 14 | ProgressionDescription | `Type` Spinner → Kingmaker | UUID Object Editor → Progressions / ProgressionDescriptions | — |
| 15 | Progression | table `a688d11f…` level 1 | UUID Object Editor → Progressions / Progressions | 04, 11, 12 |
| 16 | Preset, defaults | AbilityDistributionPresets, DefaultValues Abilities / Skills | UUID Object Editor | 11 |

### 01 · Position statuses (vanilla anchors)

| Entry | Boosts | Anchor |
|---|---|---|
| `KINGMAKER_RISING` | `ActionResource(Movement,3,0);StatusImmunity(PRONE)` | `LONGSTRIDER` (Shared `Status_BOOST.txt`); `StatusImmunity(PRONE)` 5 uses in Gustav passives |
| `KINGMAKER_REIGNING` | `ReduceCriticalAttackThreshold(1);Advantage(AllSavingThrows)` | Champion's Improved Critical (SharedDev `Passive.txt`, 11 uses); 16 uses in Shared `Passive.txt` |
| `KINGMAKER_FALLING` | `ActionResource(Movement,-3,0);RollBonus(Attack,-1d4)` | `RAY_OF_FROST`; Bane-like penalty (3 uses, Shared `Status_BOOST.txt`) |
| `KINGMAKER_FALLEN` | `Advantage(AttackTarget);ActionResourceBlock(ReactionActionPoint)` | 62 and 52 uses in Shared `Status_BOOST.txt` |

All four: `StackId "KINGMAKER_POSITION"`, `StackType "Overwrite"`, `StatusPropertyFlags "ForceOverhead"`, applied by
Osiris with duration `-1` (permanent until Osiris swaps or removes it). Values: `FEAT_Kingmaker_TheRota`.

### 02 · The crown

`KINGMAKER_KING`, `KINGMAKER_REGENT`: no boosts (the Reigning status carries the effects); `StackId
"KINGMAKER_CROWN"`, `StackType "Overwrite"`, `ForceOverhead`. Offices that read "the King" (stage 3) test
`HasStatus('KINGMAKER_KING')`.

### 03 · Technical statuses

`KINGMAKER_BIND_ALLY_TECH`, `KINGMAKER_BIND_ENEMY_TECH`, `KINGMAKER_STEP_TECH`: no boosts, `StatusPropertyFlags
"DisableOverhead;DisableCombatlog;DisablePortraitIndicator"`, applied for `0` turns; Osiris reacts to
`StatusApplied` (pattern of `DOUBT_ADD_TECH`).

### 04 · `Arcana_Passive_TheRota`

`Properties "Highlighted"`; no boosts. Osiris doesn't read it in stage 1 (the casters are known from the tech statuses).

### 05–08 · Cards

| Entry | Using (parent) | Key fields | Anchor |
|---|---|---|---|
| `Projectile_Arcana_Drawn_Spell_SpokeOfTheWheel` | `Projectile_FireBolt` | `Level 0`; `SpellRoll Attack(AttackType.RangedSpellAttack)`; `SpellSuccess DealDamage(LevelMapValue(D6Cantrip),Bludgeoning,Magical);IF(HasStatus('KINGMAKER_FALLING') or HasStatus('KINGMAKER_FALLEN')):DealDamage(1d4,Bludgeoning,Magical)`; `SpellProperties ""` (no ignite); card marker | `Projectile_FireBolt`; `D6Cantrip` (6 vanilla uses) |
| `Target_Arcana_Drawn_Spell_Coronation` | `Target_ShieldOfFaith` | `Level 1`; `UseCosts BonusActionPoint:1;SpellSlotsGroup:1:1:1`; `SpellProperties ApplyStatus(KINGMAKER_BIND_ALLY_TECH,100,0)`; `TargetConditions (Ally() or Self()) and not Dead() and` not on the Wheel and the card marker; `SpellFlags IsSpell;HasVerbalComponent;HasSomaticComponent` (**drops the parent's `IsConcentration`**) | `Target_ShieldOfFaith` (bonus action, ally) |
| `Target_Arcana_Drawn_Spell_Dethrone` | `Target_DissonantWhispers` | `Level 1`; `UseCosts ActionPoint:1;SpellSlotsGroup:1:1:1`; `SpellRoll not SavingThrow(Ability.Charisma, SourceSpellDC())`; `SpellSuccess DealDamage(3d6,Bludgeoning,Magical);ApplyStatus(KINGMAKER_BIND_ENEMY_TECH,100,0)`; `SpellFail DealDamage((3d6)/2,Bludgeoning,Magical);ApplyStatus(KINGMAKER_BIND_ENEMY_TECH,100,0)`; `TargetConditions Enemy() and not Dead()` + marker; `TooltipAttackSave Charisma` | `Target_DissonantWhispers` (3d6, half on a save) |
| `Target_Arcana_Drawn_Spell_TurnTheSpoke` | `Target_Arcana_Drawn_Spell_Temper` (visuals) | `Level 0`; `UseCosts BonusActionPoint:1`; `SpellRoll ""`; `SpellSuccess ""`; `SpellProperties ApplyStatus(KINGMAKER_STEP_TECH,100,0)`; `TargetConditions` on the Wheel + marker | Temper: level-0 bonus-action card (R34, R45) |

"Not on the Wheel" = `not HasStatus('KINGMAKER_RISING') and not HasStatus('KINGMAKER_REIGNING') and not
HasStatus('KINGMAKER_FALLING') and not HasStatus('KINGMAKER_FALLEN')`; "on the Wheel" = the same four joined by `or`.

### 10 · Osiris goal `ARCANA_Kingmaker_Wheel`

Signatures (`story_header.div`): `StatusApplied(_Object,_Status,_Causee,_StoryActionID)` :1169 · `TurnStarted(_Object)` :1205 ·
`Died(_Character)` :312 · `CombatEnded(_CombatGuid)` :1199 · `ApplyStatus(_Object,_Status,_Duration,_Force,_Source)` :850 ·
`RemoveStatus(_Target,_Status,_Cause)` :851 · `IsSummon(_PotentialSummon,_Bool)` :911. Pattern of the mod's goals:
`ARCANA_Resonant_Grudge.txt`. The full text is in `TOOLKIT_ARC-0008.md` §1.

- **Ledger** `DB_ARCANA_Kingmaker_OnWheel(_Owner, _Creature, _Position, _Side, _Order)`: position `"RISING"` … `"FALLEN"`,
  side `1` ally / `0` enemy (fixed at entry, SP92), order = entry order (SP61). Tables `DB_ARCANA_Kingmaker_Next` and
  `DB_ARCANA_Kingmaker_PositionStatus` are filled in the INITSECTION.
- **Bind** on the two bind techs: a creature not yet on the Wheel enters at Rising (ally) or Falling (enemy).
- **Turn** on `TurnStarted` of an owner: copy every row to `DB_ARCANA_Kingmaker_Pending`, then move each pending row one
  step (two phases, so the ledger is never changed while it is read).
- **Step** on `KINGMAKER_STEP_TECH`: one step for that creature.
- **Every move** calls `PROC_ARCANA_Kingmaker_Entered(_Owner, _Creature, _Position, _Side)` — empty in stage 1; the
  Crossing hooks into it in stage 2.
- **Crown** after every change: the ally Reigning with the lowest order and `IsSummon = 0` is King; every other Reigning
  ally is Regent.
- **Death** removes the creature; **combat end** clears the ledger and the statuses.
- Stage 1 assumes **one Kingmaker per Wheel**; the shared Wheel of SP93 comes in stage 6.

### 11–16 · Chassis and progression

| # | Change | Value |
|---|---|---|
| 11 | New skill list *The Courtier* | `Persuasion;Intimidation;Insight;History;Deception;Performance;Arcana;Religion` (SP70) |
| 12 | New spell list *Kingmaker Level 1* | items 05–08 |
| 13 | ClassDescription `bf046347…` | `NameFS` Spinner → Kingmaker; `SoundClassType` Warlock → **Sorcerer**; DisplayName "Kingmaker" and Description (texts.md §1) as new handles. `ClassEquipment` stays `EQP_CC_Resonant` until the Owner builds the Kingmaker's gear |
| 14 | ProgressionDescription `2cafa52b…` | `Type` Spinner → Kingmaker; panel line (texts.md §1) as a new handle |
| 15 | Progression `76a78614…` (level 1) | `PassivesAdded` → `Arcana_Passive_TheRota`; `Boosts` → `ProficiencyBonus(SavingThrow,Charisma);ProficiencyBonus(SavingThrow,Wisdom);Proficiency(LightArmor);Proficiency(MediumArmor);Proficiency(SimpleWeapons);Proficiency(Rapiers);Proficiency(HandCrossbows)` (all vanilla in `Progressions.lsx`); `Selectors` → the same ability bonus, `SelectSkills(<11>,4)`, `SelectSkillsExpertise(<11>,2)`, `AddSpells(<12>,,,,AlwaysPrepared)` |
| 16 | Preset `6d9d9bc2…`; DefaultValues Abilities `b12e3a18…`, Skills `a389eb39…` | STR 8 DEX 12 CON 13 INT 15 WIS 8 CHA 15; abilities `Intelligence;Charisma` (unchanged); skills `Persuasion;Intimidation;Insight;History` |

The level-1 row of the placeholder carries the Resonant's level-1 kit today; this replaces it. Levels 3–12 of the table get
their content in their own stages.

### Probes — the Owner plays these after stage 1 (one rule each)

| # | Do | Proves it works |
|---|---|---|
| P1 | Coronation on an ally | It shows **Rising** (+3 m, can't be Prone) |
| P2 | Dethrone on an enemy, then a save success on another | Damage (half on the save) and **Falling** on both |
| P3 | End the turn; at your next turn start | Ally → **Reigning** and **King**; enemy → **Fallen**; the change shows before you act, with you as the source (tooltip) |
| P4 | Crown two allies on different turns | When both Reign, the older one is King, the other Regent |
| P5 | Turn the Spoke on the Falling enemy | It drops to Fallen at once; no slot spent |
| P6 | Be downed with creatures on the Wheel | The Wheel still turns at your turn start (SP90); plan B: Osiris drives the turn from the next creature's `TurnStarted` |
| P7 | Kill a creature on the Wheel; end combat | The dead one leaves the Wheel; at combat end every position status is gone |
| P8 | Spoke of the Wheel on a Fallen enemy vs a normal one | The extra 1d4 shows only on the Falling / Fallen target |

---

## Stage 2 — the Crossing (level 3)

Written 2026-10-14 at the Owner's request, before stage 1's probes were played: if a probe of P1–P8 fails, its fix goes
into the stage-2 goal before the Owner types it. Typing view: **`TOOLKIT_ARC-0008.md` (level 3)**.

### Item index — enter top to bottom

| # | Kind | Entry | Where | Needs |
|---|---|---|---|---|
| 01 | LevelMap | `Kingmaker_Crossing` (1d4 / 1d6 at 5 / 1d8 at 9) | UUID Object Editor → Levelmaps / LevelMapValues | — |
| 02 | Status BOOST | `KINGMAKER_CROSSING_TECH` (deals the Crossing) | Stats → StatusData / Status_BOOST | 01 |
| 03 | Status BOOST | `KINGMAKER_CUT_TECH`, `KINGMAKER_TURN_TECH` | Stats → StatusData / Status_BOOST | — |
| 04 | Status BOOST | `KINGMAKER_REIGNING_LINGER` | Stats → StatusData / Status_BOOST | — |
| 05 | Status BOOST | `ASPECT_AWAKENED_WHEEL`, `ASPECT_AWAKENED_WHEEL_I` | Stats → StatusData / Status_BOOST | 09 |
| 06 | Passive | `Arcana_Passive_TheCrossing` | Stats → Passive | 01 |
| 07 | Passive | `Arcana_Passive_Aspect_WheelOfFortune_Awakening`, `…_I` (Tyche) | Stats → Passive | — |
| 08 | Spell Target | `Target_Arcana_Drawn_Spell_AtroposCut` (level-2 card) | Stats → SpellData / Target | 03 |
| 09 | Spell Shout | `Shout_Arcana_Created_Aspect_RotaFortunae` (Aspect card) | Stats → SpellData / Shout | 03 |
| 10 | Osiris goal | `ARCANA_Kingmaker_Wheel` — the whole text replaced | Stories | 02–04 |
| 11 | Osiris goal | `ARCANA_Aspect_Common` — 6 table rows for `WHEEL` | Stories | 05, 07 |
| 12 | Spell list | *Kingmaker Level 3* | UUID Object Editor → Lists / SpellLists | 08 |
| 13 | Progression | table `a688d11f…` level 3 (`504e7b34…`) | UUID Object Editor → Progressions | 06, 07, 12 |
| 14 | Generated | Atropos' Cut variants with damage; Dethrone's variants' damage; Awakening progress | Claude | 08, 11 |

### How each rule is built

| Rule (design) | Build | Anchor |
|---|---|---|
| **Crossing** (§5): an enemy that enters Fallen with a Reigning ally within 9 m takes Force damage, once per enemy per round | Every move and binding calls `PROC_ARCANA_Kingmaker_Fell`, which notes an enemy entering Fallen; every change ends with `PROC_ARCANA_Kingmaker_Settle`, which checks the notes **after all creatures moved** (turn start, Turn the Spoke, Tyche's Dethrone, Rota Fortunae). The once-per-round set `DB_ARCANA_Kingmaker_Crossed` is cleared at the owner's turn start. Damage: Osiris applies `KINGMAKER_CROSSING_TECH` with the Kingmaker as cause; its `OnApplyFunctors DealDamage(Cause.LevelMapValue(Kingmaker_Crossing),Force,Magical)` | `SIGIL` (`Cause.LevelMapValue(Sigil_MarkDamage)`, applied by `ARCANA_Status_Sigil`); `GetDistanceTo` (`story_header.div` :626) used by `ARCANA_Aspect_Temperance`; `ApplyStatus(…, 0.0, 1, …)` in vanilla goals |
| Crossing tooltip by level | `DescriptionParams Distance(9);DealDamage(LevelMapValue(Kingmaker_Crossing),Force)` | Battle Master manoeuvres (`LevelMapValue(SuperiorityDie)`) |
| **Awakening** (§9.1): +1 per Crossing, +2 with a lone enemy; goals 3/5/8 | `PROC_ARCANA_Aspect_Step(_Owner, "WHEEL")` once, twice when `DB_ARCANA_Kingmaker_Enemies(_Owner, 1)`; the count of enemies on the Wheel is rebuilt before each step. The rows of `ARCANA_Aspect_Common` (aspect `WHEEL`, COUNT) make the tiers; `gen_awakening_progress.pl` builds the countdown statuses | ARC-0007; `ARCANA_Aspect_Temperance` (the Resonant) |
| **Tyche** (§9.2, SP122): the first Turn the Spoke of each turn costs no Bonus Action | `KINGMAKER_TYCHE` (`UnlockSpellVariant` on Turn the Spoke, `ModifyUseCosts(Replace,BonusActionPoint,0,0,BonusActionPoint)`, removed `OnSpellCast` by that spell), given by `ASPECT_AWAKENED_WHEEL_I/II/III` `OnApplyFunctors` and every `StartTurn` tick. The binds ignore the tier | the `RESONANT_SURGE_FREE` recipe |
| **Rota Fortunae** (§7.11) | Created Shout, level 0, Action, `Cooldown OncePerCombat`, `Requirements Combat`; lands on the Kingmaker (`KINGMAKER_TURN_TECH`), and Osiris turns the whole Wheel as at a turn start (without clearing the round's Crossings: an enemy that crossed this round doesn't cross again). Unlocked by `ASPECT_AWAKENED_WHEEL` | `Shout_Arcana_Created_Spell_Aspect_TwoCups`; `Shout_Dash` (self Shout) |
| **Atropos' Cut** (§7.5) | Level-2 card, Action, 18 m, any creature on the Wheel. Damage by position in `SpellProperties` (first), then `KINGMAKER_CUT_TECH`; Osiris removes the creature and its statuses. An ally cut while Reigning gets `KINGMAKER_REIGNING_LINGER` (Reigning's boosts, `TickType EndTurn`, 1 turn): off the Wheel, no crown, no Crossing source | `Target_CloudOfDaggers` (look); `ETHEREAL_CHAINS` (`TickType EndTurn`) |
| **Upcast damage** (Dethrone +1d6, Atropos' Cut +1d8 per slot level) | `gen_upcast_variants.pl` reads `game_ids` + `upcast_die` in `25.01` and adds the dice to every matching term of the variant's damage fields (Owner's choice, 2026-10-14). Fixes Dethrone, whose variants had only the cost | vanilla variants (`Projectile_MagicMissile_2`…) |

Ids follow the Resonant's Awakening (`Arcana_Passive_Aspect_<X>_Awakening` / `_I`, `ASPECT_AWAKENED_<X>` / `_I`, Aspect
card `Shout_Arcana_Created_Aspect_*`); the Aspect key is `WHEEL`. Tiers II–III (Nemesis, Anticipation) come in stages 4
and 6: their rows are in the Common table from now, but their passives aren't granted yet.

**Stage 1 correction:** the hook this SPEC called `PROC_ARCANA_Kingmaker_Entered` wasn't in stage 1's goal; stage 2
replaces the goal and the hook is `PROC_ARCANA_Kingmaker_Fell` + `PROC_ARCANA_Kingmaker_Settle`.

### Probes — the Owner plays these after stage 2 (one rule each)

| # | Do | Proves it works | Plan B |
|---|---|---|---|
| P9 | Level 3: Coronation on an ally, Dethrone on an enemy within 9 m of it; end the turn | At your turn start the ally Reigns and the enemy, Fallen, shows **The Crossing** and takes 1d4 Force from you (combat log) | No damage: `Cause.` not resolved from Osiris → three statuses with fixed dice, chosen by `GetLevel` |
| P10 | Same, with the enemy more than 9 m from the ally | Fallen, no Crossing | — |
| P11 | Two Reigning allies next to one enemy entering Fallen; then Turn the Spoke it round to Fallen again in the same round | One Crossing only, both times | — |
| P12 | Fight with one enemy on the Wheel, then two | The Awakening counts 2 per Crossing with one enemy, 1 with two; 3 Crossings awaken **Tyche** (status, card *Rota Fortunae* in the hotbar) | — |
| P13 | With Tyche: Turn the Spoke twice in one turn, then Coronation | The first Spoke costs no Bonus Action, the second does; Coronation then needs the next turn; a new ally still enters at Rising | — |
| P14 | Rota Fortunae | Every creature on the Wheel moves one step; a Falling enemy near a Reigning ally crosses; it can't be cast again this combat | — |
| P15 | Atropos' Cut on a Fallen, a Falling and a Rising enemy (one each) | 3d8 / 2d8 / 1d8 Slashing; the enemy loses its position status and the Wheel ignores it | — |
| P16 | Atropos' Cut on the Reigning King; then cast Dethrone and Atropos' Cut with a higher slot | The ally leaves the Wheel, keeps *Reigning* until the end of its next turn, loses the crown; Dethrone at slot 2 shows 4d6, the Cut at slot 3 shows 4d8 / 3d8 / 2d8 | — |

---

## Stage 3 — Peripeteia and the Court (level 5)

Written 2026-10-15. **Implementation: Claude** (the ticket switched to `implementation: claude`, Owner option 1): no
Toolkit guide; the stage is a set of scripts in `55/_wip/Kingmaker/stage3/` applied in the game with `[fechado] ARC-0008`.
The Owner plays all probes at the end of the subclass (the Owner's choice, 2026-10-15), so each stage is validated by everything
short of play: patch dry-run, scripts on a copy of the mod, goal built from the live one by exact anchors.

### What is written

| # | Kind | Entry | How |
|---|---|---|---|
| 01 | Status BOOST | `KINGMAKER_INVERT_TECH`, `KINGMAKER_HEAL_STEP_TECH`, `KINGMAKER_HAND_CROWN`, `COURT_HOLDER`, `COURT_FULL` (technical) | `30_stage3.patch` (`stats_add.pl`, both sides) |
| 02 | Status BOOST | `COURT_KINGS_HAND`, `COURT_LORD_COMMANDER` (aura), `COURT_MASTER_OF_HEALING`, `KINGMAKER_GUARDED` | same |
| 03 | Passive | `Arcana_Passive_Court_MasterOfHealing` (hidden, given by the office status) | same |
| 04 | Spell Shout | `Shout_Arcana_Drawn_Spell_Peripeteia` (level-3 card) | same; variants `_4`–`_6` by `gen_upcast_variants.pl` |
| 05 | Spell Target | `Target_Arcana_Util_Group_ConveneTheCourt` (container) + `Target_Arcana_Util_Spell_Court_KingsHand` / `_LordCommander` / `_MasterOfHealing` | same |
| 06 | Spell list | *Kingmaker Level 5* = Peripeteia, Convene the Court (UUID `293ae797-c86c-41fd-a0e0-dff628b1ea57`, deterministic) | `31_uuid.pl` (`.lsx` and `.tbl`) |
| 07 | Progression | `856b4cd7…` (level 5): `Selectors AddSpells(<06>,,,,AlwaysPrepared)` | `31_uuid.pl` |
| 08 | Osiris | `ARCANA_Kingmaker_Wheel`: + the Court, Peripeteia, Master of Healing, the Hand's crown (228 lines added, none changed) | `32_goal.pl` builds it from the live goal |

### How each rule is built

| Rule (design) | Build | Anchor |
|---|---|---|
| **Peripeteia** (§7.6): every creature on the Wheel within 18 m to the opposite position, Crossings at once; level-3 card, once per combat | Shout on the Kingmaker (`AreaRadius 18` for the preview, `TargetConditions Self()`), `KINGMAKER_INVERT_TECH`; Osiris collects every ledger row within 18 m (`GetDistanceTo`), then swaps each to `DB_ARCANA_Kingmaker_Opposite` (staged, like the turn), notes enemies entering Fallen, crowns and settles the Crossings. `Cooldown OncePerCombat` on the base card; the variants inherit it | `Shout_SpiritGuardians` (self Shout with a radius; its look); `Shout_Arcana_Drawn_Spell_Wish` (once-per-combat card with variants) |
| **Convene the Court** (§6.1): out of combat; one office per ally; never the Kingmaker; offices until the next Long Rest; seats = CHA modifier (min 1); each office once per Long Rest | Container `IsLinkedSpellContainer`, `Requirements !Combat`; each option: `Cooldown OncePerRest`, `TargetConditions Ally() and not Self() … not HasStatus('COURT_HOLDER') and not HasStatus('COURT_FULL', context.Source)`, applies its office status with duration −1 (no `IgnoreResting`, so the Long Rest ends it). Osiris registers `DB_ARCANA_Kingmaker_Court(owner, holder, office)`, marks the holder `COURT_HOLDER`, counts the seats and sets `COURT_FULL` on the Kingmaker when they reach `max(1, (Charisma − 10) / 2)` (`GetAbility`). An office that ends (death, Long Rest) leaves the Court; its seat stays taken until `LongRestFinished` | `Shout_Arcana_Util_Group_Faceless` (the mod's container); `story_header.div` `GetAbility` :154, `StatusRemoved` :1170, `LongRestFinished` :1250 |
| **King's Hand** (§6.2): while no ally Reigns, the Hand wears the crown and crits on 19–20 | The crown proc takes `KINGMAKER_KING` and `KINGMAKER_HAND_CROWN` (`ReduceCriticalAttackThreshold(1)`) off the Hand first; when no ally is chosen King, the Hand (alive, in combat) gets both. The crown is also checked at the Kingmaker's turn start when nobody is on the Wheel yet | `KINGMAKER_REIGNING` (the crit boost) |
| **Lord Commander** (§6.2): attack rolls against the King within 3 m have Disadvantage | Office status with `AuraRadius 3`, `AuraStatuses TARGET:IF(HasStatus('KINGMAKER_KING')):ApplyStatus(KINGMAKER_GUARDED,100,1)`; `KINGMAKER_GUARDED` = `Disadvantage(AttackTarget)` | vanilla aura statuses (`AuraStatuses "TARGET:IF(…)"`); `Disadvantage(AttackTarget)` (11 vanilla statuses) |
| **Master of Healing** (§6.2, SP104): healing an ally on the Wheel that is Fallen or Rising moves it one step | The office status gives a hidden passive, `StatsFunctorContext OnHeal`, which applies `KINGMAKER_HEAL_STEP_TECH` to a healed creature that is Fallen or Rising; Osiris checks the healer holds this Kingmaker's office and the creature is an ally on the Wheel, then moves it one step, crowns and settles | `DiscipleOfLife`, `DEN_HellridersPride_Passive` (`OnHeal` functors on the healed creature) |

Confirmed by the Owner (2026-10-15): each office is unique (one King's Hand, one Lord Commander…), given by the
once-per-Long-Rest cooldown of each option; the King's Hand is crowned at the Kingmaker's turn start even with nobody on the
Wheel.

### Probes — after the whole subclass (one rule each)

| # | Do | Proves it works | Plan B |
|---|---|---|---|
| P17 | Level 5, CHA 15 (+2): Convene the Court twice out of combat, then try a third | Two offices land; the third option can't be cast (`COURT_FULL`); in combat the container can't be cast | `GetAbility` key not `"Charisma"` → read the modifier from a boost-free stat |
| P18 | Appoint the King's Hand; start a fight with nobody on the Wheel | At your turn start the Hand wears **King** and crits on 19–20; when an ally reigns, the crown moves to it | — |
| P19 | Appoint the Lord Commander next to the King | Attacks against the King show Disadvantage while the King is within 3 m of the Commander | — |
| P20 | Master of Healing heals a Fallen ally, then a Falling one | Fallen → Rising at once; the Falling ally doesn't move | `OnHeal` doesn't fire from potions/items → note it |
| P21 | Long Rest | Every office and `COURT_FULL` are gone; the options can be cast again | Statuses survive the rest → Osiris removes them at `LongRestFinished` (already written) |
| P22 | A holder dies | Its office ends; the seat isn't given back until the Long Rest | — |
| P23 | Peripeteia with allies and enemies on the Wheel, some beyond 18 m | Within 18 m: Reigning ↔ Fallen, Rising ↔ Falling; an enemy turned Fallen next to a Reigning ally crosses at once; beyond 18 m nothing moves | — |
| P24 | Cast Peripeteia again in the same fight, with a higher slot | It can't (once per combat, variants included) | Variants don't share the cooldown → a `PERIPETEIA_USED` status like `ARCANE_MASTERY_USED` |

---

## Stage 4 — Hubris, Nemesis, Usurp and two more offices (level 7)

Written 2026-10-15; Claude implements (`55/_wip/Kingmaker/stage4/`, applied with `[fechado] ARC-0008`), rehearsed on a copy
of the mod first. Probes at the end of the subclass.

### What is written

| # | Kind | Entry | How |
|---|---|---|---|
| 01 | Status BOOST | `KINGMAKER_HUBRIS` (visible), `KINGMAKER_CROSSING_HUBRIS_TECH`, `KINGMAKER_USURP_TECH`, `KINGMAKER_EXPOSED` | `40_stage4.patch` |
| 02 | Status BOOST | `COURT_MASTER_OF_LAWS`, `COURT_MASTER_OF_SECRETS` (aura 9 m), `ASPECT_AWAKENED_WHEEL_II` | same |
| 03 | Passive | `Arcana_Passive_Hubris`, `Arcana_Passive_Aspect_WheelOfFortune_II` (Nemesis), `Arcana_Passive_Court_7` (hidden: opens the level-7 offices) | same |
| 04 | Spell Target | `Target_Arcana_Drawn_Spell_Usurp` (level-4 card, two targets) | same; variants `_5`, `_6` |
| 05 | Spell Target | `Target_Arcana_Util_Spell_Court_MasterOfLaws`, `_MasterOfSecrets`; Convene the Court's `ContainerSpells` gets them | same (`@set`) |
| 06 | LevelMap | `Kingmaker_CrossingHubris` (2d4 / 2d6 at 5 / 2d8 at 9) | `41_uuid.pl` (copy of `Kingmaker_Crossing` with one more die) |
| 07 | Spell list, progression | *Kingmaker Level 7* = Usurp; row `743d27d7…` (level 7): `PassivesAdded` Hubris, Tier II, Court level 7; `AddSpells` | `41_uuid.pl` |
| 08 | Osiris | `ARCANA_Kingmaker_Wheel`: + Hubris, Nemesis, Usurp, the Master of Laws (insertions only) | `42_goal.pl` |

### How each rule is built

| Rule (design) | Build | Anchor |
|---|---|---|
| **Hubris** (§8.3): an enemy that enters Reigning gains Hubris; its next Crossing deals one more die and spends it; an enemy dropped from Reigning to Fallen (Peripeteia, Usurp) pays at once | Every move notes an enemy entering Reigning (`PROC_ARCANA_Kingmaker_Fell`); `Settle` grants `KINGMAKER_HUBRIS` to those that still Reign (so an enemy the Master of Laws pushes through Reigning doesn't get it). A Crossing on an enemy with Hubris applies `KINGMAKER_CROSSING_HUBRIS_TECH` (`Cause.LevelMapValue(Kingmaker_CrossingHubris)` = two Crossing dice) and removes Hubris | `SIGIL` (`Cause.LevelMapValue`) |
| **Nemesis** (§9.3, Tier II): that Crossing drops every Falling enemy within 3 m to Fallen; they cross if a Reigning ally is near; the chain ends | The Hubris Crossing calls `PROC_ARCANA_Kingmaker_Nemesis`, which needs `DB_ARCANA_AspectReached(owner, 2)` and collects Falling enemies within 3 m (`GetDistanceTo`); at the end of `Settle` they move one step and the Wheel settles again. Only Falling enemies move and each crosses once per round, so it stops | ARC-0007 tiers (`ARCANA_Aspect_Common`) |
| **Usurp** (§7.7): one ally and one enemy on the Wheel trade positions; level-4 card, once per combat | `AmountOfTargets 2`; the first target waits in `DB_ARCANA_Kingmaker_UsurpFirst`, the second closes the pair; an ally + an enemy trade through a staging row (the ledger is never read while it changes); two of the same side don't trade | `Target_EnhanceAbility_3` (`AmountOfTargets 2`) |
| **Master of Laws** (§6.2, SP105): an enemy that attacks the King falls one step further at the next turn — never past Fallen, never up to Reigning | `AttackedBy(King, enemy)` with the King's status and a Master of Laws in this Kingmaker's Court sentences the enemy (`DB_ARCANA_Kingmaker_Condemned`); at the next turn start, after every move, a sentenced enemy now Reigning (came from Rising) or Falling (came from Reigning) takes one more step; the sentence is cleared | `story_header.div` `AttackedBy` :1184; vanilla goals `AttackedBy((CHARACTER)…)` |
| **Master of Secrets** (§6.2): enemies on the Wheel within 9 m can't be invisible or hide; Advantage against Falling enemies | Aura 9 m → `KINGMAKER_EXPOSED` on enemies on the Wheel: `StatusImmunity(SG_Invisible);StatusImmunity(SNEAKING)` and it removes both on apply; the office status has `IF(HasStatus('KINGMAKER_FALLING',context.Target)):Advantage(AttackRoll)` | `FAERIE_FIRE` (`StatusImmunity(SG_Invisible)`); a vanilla boost `IF(HasStatus('BLEEDING',context.Target)):Advantage(AttackRoll)` |
| **Level-7 offices** | Their options need `HasPassive('Arcana_Passive_Court_7', context.Source)` (the card-marker pattern): vanilla uses `ClassLevelHigherOrEqualThan` only in functors, never in a target condition | the mod's `ARCANA_IS_CARD` marker |

Interpretations accepted by the Owner with the `[fechado]` that applied the stage (2026-10-15): Hubris only for an enemy
that still Reigns after every step; Usurp on two of the same side moves nothing and spends the card; the Master of Laws
counts the blows that hit the King; the level-7 offices show locked before level 7; Exposed also ends an invisibility or a
hiding already in place.

### Probes — after the whole subclass (one rule each)

| # | Do | Proves it works | Plan B |
|---|---|---|---|
| P25 | Level 7: let an enemy reach Reigning; next turn it falls to Fallen next to a Reigning ally | It shows **Hubris** while Reigning; its Crossing deals two dice and Hubris goes | — |
| P26 | With Nemesis (5 Crossings): a Hubris enemy crosses with a Falling enemy within 3 m | The Falling one drops to Fallen and crosses too if an ally Reigns near; nothing loops | — |
| P27 | Usurp on a Reigning ally and a Fallen enemy; then on a Fallen ally and a Reigning enemy with Hubris | First: the ally becomes Fallen and the enemy Reigning (it gains Hubris). Second: the enemy drops to Fallen and crosses at once if an ally Reigns near, with its Hubris die | Two targets not offered → one target that trades with the King |
| P28 | Usurp on two allies | Nothing moves; the card is spent (once per combat) | — |
| P29 | Master of Laws held; a Rising enemy attacks the King | At the next turn it skips Reigning and lands on Falling (no Hubris) | `AttackedBy` doesn't fire on misses → note it |
| P30 | Same with a Reigning enemy; with a Falling one | Reigning → Fallen (and may cross); Falling → Fallen only | — |
| P31 | Master of Secrets; an enemy on the Wheel within 9 m tries to hide or turn invisible | It can't; an invisible one becomes visible; the holder's attacks against a Falling enemy have Advantage | `SNEAKING` immunity doesn't stop hiding → look for the vanilla anti-hide status |
| P32 | Level 5 character: open Convene the Court | Master of Laws and Master of Secrets are shown but can't be cast before level 7 | — |

---

## Stage 5 — Succession, the Wheel of Ixion and the last two offices (level 9)

Written 2026-10-15; Claude implements (`55/_wip/Kingmaker/stage5/`, applied with `[fechado] ARC-0008`), rehearsed on a copy
of the mod first. Probes at the end of the subclass.

### What is written

| # | Kind | Entry | How |
|---|---|---|---|
| 01 | Status BOOST | `KINGMAKER_COIN_TECH`, `KINGMAKER_COIN_RESTORE`, `KINGMAKER_COIN_SPENT` (technical); `COURT_MASTER_OF_COIN`, `COURT_MASTER_OF_SHIPS` | `50_stage5.patch` |
| 02 | Passive | `Arcana_Passive_Succession`, `Arcana_Passive_Court_MasterOfCoin` (hidden, given by the office), `Arcana_Passive_Court_9` (hidden: opens the level-9 offices) | same |
| 03 | Spell Zone | `Zone_Arcana_Drawn_Spell_WheelOfIxion` (level-5 card) | same; variant `_6` with 6d6 (`upcast_die` in `25.01`) |
| 04 | Spell Target | `Target_Arcana_Util_Spell_Court_MasterOfCoin`, `_MasterOfShips`; Convene the Court holds all seven offices | same (`@set`) |
| 05 | Spell list, progression | *Kingmaker Level 9* = Wheel of Ixion; row `ac94328c…` (level 9): `PassivesAdded` Succession, Court level 9; `AddSpells` | `51_uuid.pl` |
| 06 | Osiris | `ARCANA_Kingmaker_Wheel`: + Succession, the Master of Ships' Crossing, the Master of Coin (insertions only) | `52_goal.pl` |

### How each rule is built

| Rule (design) | Build | Anchor |
|---|---|---|
| **Succession** (§8.4): a dead enemy's position passes to the nearest enemy off the Wheel within 9 m of the body; an heir entering Reigning gains Hubris | On `Died` of an enemy on the Wheel (before the rule that takes it off), the candidates are the enemies of the Kingmaker in the same combat (`DB_ARCANA_Aspect_InCombat`, ARC-0007's roster), alive, on no Wheel, within 9 m of the body; the nearest is kept (`DB_ARCANA_Kingmaker_Heir`, the crown's best-of pattern) and bound at the dead one's position through `PROC_ARCANA_Kingmaker_Bind` — so Fallen crosses and Reigning gets Hubris like any binding | `IsEnemy` (`story_header.div` :1026), `GetDistanceTo` |
| **Wheel of Ixion** (§7.8): line 18 × 2 m, Fire 5d6, CHA save half, enemies only, binds at Falling, fire trail 2 turns that burns allies too | Zone `Shape Square`, `Range 18`, `Base 2`, `FrontOffset -2` (Lightning Bolt's line); `TargetConditions Enemy()` for the damage and the binding (`KINGMAKER_BIND_ENEMY_TECH`); `SurfaceType Fire`, `SurfaceLifetime 2` for the trail, which ignores the target conditions | `Zone_LightningBolt` (line), `Zone_Mephit_FireBreath` (fire surface), `Zone_BurningHands` (look) |
| **Master of Coin** (§6.2): once per round (SP121), when it hits a Fallen enemy, the Kingmaker regains a spell slot | The office gives a hidden passive, `StatsFunctorContext OnAttack`, `HasDamageEffectFlag(DamageFlags.Hit) and HasStatus('KINGMAKER_FALLEN')` → `KINGMAKER_COIN_TECH` on the enemy; Osiris checks the holder holds this Kingmaker's office and the Kingmaker hasn't `KINGMAKER_COIN_SPENT`, then applies it and `KINGMAKER_COIN_RESTORE` (`RestoreResource` of a Thread and of an `ArcanaSpellSlot` of the Kingmaker's slot level, the chain of `Arcana_Passive_ArcaneOverflow`). The spent mark (`KINGMAKER_COIN_SPENT`, applied for 6.0 s) ends after one round | `AgonizingBlast` (`OnAttack` + `HasDamageEffectFlag(DamageFlags.Hit)`); `RestoreResource(SpellSlot,…)` in vanilla status functors |
| **Master of Ships** (§6.2): a Crossing also pays within 9 m of the Ships | A second rule in `Settle` puts an enemy entering Fallen in the Crossing queue when it is within 9 m of a living Master of Ships of this Kingmaker's Court (once per round still holds) | — |
| **Level-9 offices** | Their options need `HasPassive('Arcana_Passive_Court_9', context.Source)` | stage 4 |

### Probes — after the whole subclass (one rule each)

| # | Do | Proves it works | Plan B |
|---|---|---|---|
| P33 | Level 9: kill a Falling enemy with another enemy off the Wheel 5 m from it and a third 8 m away | The 5 m one becomes Falling (Succession); the third doesn't | Roster empty (enemies not in `DB_ARCANA_Aspect_InCombat`) → collect candidates from `EnteredCombat` in this goal |
| P34 | Kill a Reigning enemy with an heir in range | The heir enters Reigning with Hubris | — |
| P35 | Wheel of Ixion through two enemies and an ally | Enemies take 5d6 (half on a CHA save) and enter Falling; the ally takes no damage from the wheel; the line burns for 2 turns and the ally standing in it burns | The Kingmaker's own square catches fire → `FrontOffset 0` |
| P36 | Ixion with a level-6 slot | 6d6 | — |
| P37 | Master of Coin hits a Fallen enemy, then another | One spell slot (of your slot level) comes back the first time only; the next round it works again | `RestoreResource` without `SELF` doesn't reach the Kingmaker → `SELF` |
| P38 | Master of Ships 5 m from an enemy entering Fallen, no Reigning ally near | The enemy crosses | — |
| P39 | Level 7 character: open Convene the Court | Coin and Ships are shown but locked; at 9 they open | — |
| P40 | Seven offices with CHA 20 (+5) | Five appointed, then the rest are locked (`COURT_FULL`) | — |

---

## Stage 6 — The Wheel Stops, Fortune's Reach, Tier III and Foreseen (levels 11–12)

Written 2026-10-15; Claude implements (`55/_wip/Kingmaker/stage6/`, applied with `[fechado] ARC-0008`), rehearsed on a copy
of the mod first. Decisions of the Owner for this stage: **SP112** (The Wheel Stops freezes the turn only), **SP113** (two
Kingmakers keep separate Wheels — amends SP93), **SP114** (Ready: Foreseen costs a Bonus Action). Probes at the end.

### What is written

| # | Kind | Entry | How |
|---|---|---|---|
| 01 | Status BOOST | `KINGMAKER_STOP_TECH`, `KINGMAKER_FORESEEN_TECH` (technical); `KINGMAKER_WHEEL_STOPPED`, `KINGMAKER_FORESEEN_READY` (visible); `ASPECT_AWAKENED_WHEEL_III` (unlocks *Ready: Foreseen*) | `60_stage6.patch` |
| 02 | Passive | `Arcana_Passive_FortunesReach`, `Arcana_Passive_Aspect_WheelOfFortune_III` | same |
| 03 | Interrupt | `Interrupt_Arcana_Inner_Reaction_Foreseen` (the mod's Aspect-reaction prefix; texts.md's working id was `Interrupt_Arcana_Reaction_Foreseen`) | same |
| 04 | Spell Shout | `Shout_Arcana_Drawn_Spell_TheWheelStops` (level-6 card, once per Long Rest), `Shout_Arcana_Created_Aspect_ReadyForeseen` (Bonus Action, once per combat) | same |
| 05 | Spell list, progression | *Kingmaker Level 11* = The Wheel Stops (row `10cd57aa…`); row `599e1b1a…` (level 12): `PassivesAdded` Fortune's Reach, Tier III | `61_uuid.pl` |
| 06 | Osiris | `ARCANA_Kingmaker_Wheel`: + the stop, the pressing, Tier III's hold, Foreseen, Fortune's Reach; **two rules changed** (the turn and the Master of Laws' step wait while the Wheel is stopped) | `62_goal.pl` |

### How each rule is built

| Rule (design) | Build | Anchor |
|---|---|---|
| **The Wheel Stops** (§7.10, SP112): for 2 of the Kingmaker's turns the Wheel doesn't turn; at each of those turn starts every Fallen enemy near a Reigning ally crosses | The card (self Shout) applies `KINGMAKER_STOP_TECH`; Osiris sets `DB_ARCANA_Kingmaker_Stopped(owner, 2)` and marks every creature on the Wheel (and every creature bound during the stop) with `KINGMAKER_WHEEL_STOPPED`. At the owner's turn start the move and the Master of Laws' step need `NOT Stopped`; every Fallen enemy is put back in the Crossing check (the once-per-round rule holds); then the count goes down and at 0 the marks go. The count `2` is written in the goal (`SPL_Kingmaker_TheWheelStops#duration`) | stage 2's Crossing check |
| **Fortune's Reach** (§8.5, level 12): the Crossing needs no distance | A third source in `Settle`: any Reigning ally on the Wheel, with the passive | — |
| **Tier III** (§9.4): an ally never enters Fallen; it stays Falling one more turn | Whatever the cause, an ally entering Fallen while the Kingmaker has `ASPECT_AWAKENED_WHEEL_III` is put back at Falling and held (`DB_ARCANA_Kingmaker_Held`); the next step of a held ally goes to Rising. The cycle keeps four steps | ARC-0007 tier statuses |
| **Ready: Foreseen** (§7.9, SP114) | Tier III's status unlocks the created card (Bonus Action, once per combat); it gives `KINGMAKER_FORESEEN_READY` until combat ends, which unlocks the reaction. The reaction: `OnPostRoll` + `HasInterruptedAttack()`, `Self;Nearby`, `InterruptDefaultValue Ask;Enabled`, `IF(HasStatus('KINGMAKER_REIGNING', context.Source)):AdjustRoll(-1d4)` (SP127), an enemy attacking the Kingmaker or an ally while Reigning or Falling → `KINGMAKER_FORESEEN_TECH` on the attacker; Osiris moves it one step (Reigning → Falling, Falling → Fallen and a possible Crossing), keeping its Hubris | `Interrupt_FightingStyle_Protection` (`OnPostRoll`, an attack on an ally), `Interrupt_BendLuck_Malus` (`AdjustRoll(-1d4)`); `OnSpellCast` is for spells only (ARC-0033) |
| **Two Kingmakers** (SP113) | Nothing to build: each Kingmaker's ledger is its own Wheel; a creature can be bound to one only | stage 1 |

### Probes — after the whole subclass (one rule each)

| # | Do | Proves it works | Plan B |
|---|---|---|---|
| P41 | Level 11: The Wheel Stops with an ally Reigning and an enemy Fallen 5 m away | For your next 2 turn starts nothing moves and the enemy crosses each time (not twice in a round); at the third the Wheel turns again and the marks go | — |
| P42 | During the stop: Turn the Spoke, Rota Fortunae, Dethrone a new enemy | They still move / bind; the new enemy is marked stopped | — |
| P43 | Level 12: an enemy enters Fallen 20 m from the only Reigning ally | It crosses (Fortune's Reach) | — |
| P44 | Tier III (8 Crossings): follow an ally around the Wheel; Peripeteia an ally from Reigning | Rising → Reigning → Falling → Falling → Rising, never Fallen; Peripeteia leaves it Falling | — |
| P45 | Tier III: cast Ready: Foreseen | It costs a Bonus Action, can't be cast twice in the fight, and *Foreseen* shows as a reaction | — |
| P46 | A Reigning enemy on the Wheel attacks an ally; take Foreseen | Before the roll it becomes Falling (no 19–20 crit, −1d4); a Falling attacker becomes Fallen and may cross | The step lands after the roll → swap the position statuses in the interrupt's own Properties |
| P47 | A Rising or Fallen enemy attacks | Foreseen isn't offered | `IsAttack()` false in `OnSpellCast` → drop it and keep the target condition |
| P48 | Two Kingmakers in the party | Each crowns and turns their own Wheel; one creature can't be on both | — |

---

## Stage 6a — Owner adjustments (applied 2026-11-16)

Decisions SP115–SP120 (`21.04/Kingmaker/DECISIONS.md`). Files: `_wip/Kingmaker/adjust_2026-11-14/` — the typing record
`TOOLKIT_Kingmaker_adjust_2026-11-14.md`, `70_adjust.patch` (stats both sides + texts, `stats_add.pl`), `71_files.pl`
(LevelMaps, Progressions, the goal) and the goal `ARCANA_Kingmaker_Wheel.txt`. Rehearsed on a copy of 51; the game
files came out identical to the rehearsal; check_cards OK; validate 0 errors (4 old warnings).

### How each rule is built

| Rule | Build |
|---|---|
| The crown (SP115) | `DB_ARCANA_Kingmaker_ReignTime(Owner, Ally, Rounds)`: +1 for every Reigning ally at the owner's `TurnStarted`, before the Wheel turns; 0 when an ally enters Reigning. `DB_ARCANA_Kingmaker_King(Owner, King)` holds the crown off the Wheel; `PROC_ARCANA_Kingmaker_Crown` seeds the King, a challenger needs strictly more rounds; statuses are removed only where they no longer belong. `Died` clears the rounds and hands a dead King's crown on; `CombatEnded` clears both |
| The Court (SP116) | `NOT DB_ARCANA_Kingmaker_Court(_, _Creature, _)` in every crown and Regent rule; appointing an office calls the crown again. King's Hand: `KINGMAKER_HAND_CROWN` (19–20) only while there is no King or the King is not Reigning |
| The Crossing (SP117) | Pairs `DB_ARCANA_Kingmaker_CrossPair(Owner, Enemy, Source)` from `NewFallen` (enemy side) and `NewRuler` (ally side, from `PROC_ARCANA_Kingmaker_Fell`); once per pair per round (`CrossedBy`); Fortune's Reach drops the distance; the Master of Ships is one more source. Hubris pays on the first pair only (`HubrisSpent`). Each hit on an enemy in a round uses the next of `KINGMAKER_CROSSING_TECH`, `_2`, `_3`, `_4` (`DB_ARCANA_Kingmaker_CrossStatus`), so two hits in the same moment are never merged. LevelMaps `Kingmaker_Crossing` 1d8/2d6/2d8, `Kingmaker_CrossingHubris` 2d8/3d6/3d8 |
| Swift Shears (SP123) | `KINGMAKER_SWIFT_SHEARS` (`TickType EndTurn`, StackId `KINGMAKER_SHEARS_FREE`): `UnlockSpellVariant(SpellId(...) or ... ,ModifyUseCosts(Replace,ActionPoint,0,0,ActionPoint),...)` over the five Atropos' Cut ids, removed `OnSpellCast` by them — the `RESONANT_SURGE_FREE` recipe. Given by `Arcana_Passive_SwiftShears` (`OncePerTurn`, `OnCast` of Turn the Spoke). No Osiris; Severance (SP124) is built the same way on Dethrone |
| Severance (SP124) | `Arcana_Passive_Severance` (`OncePerTurn`, `OnCast` of the five Atropos' Cut ids) → `ApplyStatus(SELF,KINGMAKER_SEVERANCE,100,1)`; the status (`TickType EndTurn`) unlocks `ModifyUseCosts(Replace,ActionPoint,0,0,ActionPoint)` + `ModifyIconGlow()` on the six Dethrone ids and is removed `OnSpellCast` by them. No Osiris |
| Atropos' Cut (SP120) | The Owner's Toolkit change; `25.01/SPL_Kingmaker_AtroposCut` now `upcast_die: each` — `gen_upcast_variants.pl` learnt it (every term gains a die of its own size) and reproduces the variants in game |

### Probes

`QA_ARC-0008`: L1.8–L1.12 (crown), L3.1, L3.3, L3.7–L3.11 (Crossing, Cut, Swift Shears), L4.1–L4.3 (Severance), L5.1,
L5.10–L5.11 (Court), L7 Hubris, L9.7 (Ships). Before them: recompile the Story (0 errors).
