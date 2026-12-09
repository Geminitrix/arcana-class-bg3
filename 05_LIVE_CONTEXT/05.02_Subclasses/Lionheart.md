---
source: 51 (Progressions, Lists, ClassDescriptions, Stats, Story goals ARCANA_Lionheart_* and ARCANA_Aspect_Strength, CardDB.lua) · 21.04/Lionheart/DESIGN.md · DECISIONS.md (LH1–LH94) · SPEC_ARC-0009
synced_at: 2026-12-09 (ARC-0040, ARC-0041 and ARC-0042 fixes in the game files, ARC-0042 replay round included; the Owner is replaying QA_ARC-0009)
state: synced
---

# 🦁 The Lionheart — VIII · Strength · Aspect of Courage

**Built in the game files (levels 1–12, ARC-0009, 2026-12-07; playtest fixes ARC-0040 and ARC-0041, 2026-12-09):** the
Owner is playing `61.02/Lionheart/QA_ARC-0009.md` (probes P1–P22). Not in the published 3.1.0.28.
Frontline duellist: the enemy with the highest maximum HP is the **Villain**; standing in its reach builds **Courage**,
spent by cards with a price; every card has a **Lion** side (steel, damage) and a **Maiden** side (open hands, control).
Casts with INT, secondary STR. Design: `21.04/Lionheart/DESIGN.md`; progression as designed: `21.03/Lionheart.md`.
Progression `7643bf5a-62fa-44c4-ab73-572e655554d2` (internal name kept, LH1).

## Chassis
Saves STR, WIS · Light armour · Shortswords, Scimitars, Longswords, Greatswords, Rapiers, Spears, Javelins, Glaives,
Halberds, Pikes · skill list *The Lion Tamer* (4 + 2 Expertise) · preset *Heart and Hand* STR 15 DEX 10 CON 13 INT 15
WIS 10 CHA 8 · starting gear `EQP_CC_Lionheart` · a multiclass level-1 row (no saves, no skills).

## Progression in the game
| Level | Granted |
|---|---|
| 1 | Stand Before the Beast · Drawing Steel · One Beast · Claw / Grip (cantrip) · Pounce / Shelter · Rend / Throw |
| 2 | The Garland I (Unbowed, Turn the Blow) |
| 3 | *8 - Strength: Awakening* · Tier I Wear the Hide (and the card Infinity) |
| 4 | the forms' second rank |
| 5 | Second Edge · Strangle the Lion (ultimate) |
| 6 | Roar / Seal |
| 7 | The Garland II · Tier II Many Heads |
| 8 | the forms' third rank |
| 9 | The Ordeal |
| 10 | Fang / Palm |
| 11 | Lion's Judgement (Unique) |
| 12 | Tier III The Twelfth Labour |

## How it works in the game
- **The Villain** (`ARCANA_Lionheart_StandBeforeTheBeast`): chosen at the Lionheart's turn start while it has none —
  highest maximum HP, then level, then the nearer, never a summon; kept until it dies, leaves or stops being an enemy.
- **Courage** (`ARCANA_Lionheart_Courage`): the ledger is Osiris, `LIONHEART_COURAGE_1…7` only shows it. +1 at turn
  end within 3 m of a Villain, +1 per attack roll a Villain makes at the Lionheart; cap 3 / 5 / 7; halves when a
  Villain dies or leaves. Cards pay through `LIONHEART_COURAGE_SPEND_N_TECH`.
- **The forms** (Stats, ranks at 4 and 8): the fight starts in the Maiden, a weapon attack enters the Lion, each card side
  enters its form (*Lion's Pounce* applies the Lion itself: a jump is not a weapon attack, LH92). While in the Maiden each Villain wears the ward (`ARCANA_Lionheart_DrawingSteel`).
- **One Beast** (level 1, LH94): damage the Lionheart deals to anyone but a Villain is halved, through an 18 m aura
  (`LIONHEART_ONE_BEAST_AURA`) that gives every other character `LIONHEART_ONE_BEAST` (`DamageReduction(All,Half)`; probe P22).
- **Maiden's Shelter** pulls the ally behind the Lionheart (negative `Force`, LH94); its 9 m of movement is the visible status `LIONHEART_SHELTER_STRIDE` until the end of the turn
  (LH92; probe P18).
- **Maiden's Throw landing** (`ARCANA_Lionheart_RendThrow`, probe P10): a burst where the thrown enemy lands. Its six
  spells were lost in a Toolkit save on 2026-12-08 and restored by ARC-0042 (with Moonstone, lost in the same save).
- **The Lion's reduction** covers weapon attacks and throws (LH93, P20). **Strangle the Lion** needs 2 Courage on the
  button and grants Second Edge at once, free (LH93, P21). **Turn the Blow** is cast by the Lionheart (P19).
- **Wear the Hide** answers `PROC_ARCANA_Lionheart_VillainFalling`, called before the Villain is replaced (LH93); the
  Villain goal loses a dying Villain on `Dying`, which fires before `LeftCombat` (LH94).
- **The Garland II**: its spell reduction is `LIONHEART_GARLAND_LION_4/_8`, applied and removed with the Lion (LH94).
- **Fang / Palm**: *Fang* weapon + 5d8 (6d8 at slot 6); *Palm* Disarmed 1 turn and `LIONHEART_CLOSED_JAWS` (Disadvantage on
  attack rolls, no reactions) 2 / 3 turns, +1 with 3 Courage (LH94).
- **The Ordeal** (`ARCANA_Lionheart_TheOrdeal`): an ally downed within 9 m makes its attacker the Villain and fills Courage.
- **Lion's Judgement** (`ARCANA_Lionheart_LionsJudgement`): below 20 % dies (no HP cap), else 10d8 Radiant; the button
  needs 5 Courage (LH94); a kill gives the 12 m stride.
- **Aspect Awakening 8 - Strength** (`ARCANA_Aspect_Strength`): goal = Courage spent, **counts down** (3 / 5 / 8);
  I Wear the Hide + Infinity · II Many Heads (a second Villain) · III The Twelfth Labour.
- Every id: `SPEC_ARC-0009`; new UUIDs: `52.04`.

## Depth audit (2026-10-15, design; updated 2026-12-07 after the build)
Against `21.04/_SUBCLASS_STANDARD.md` §3.

| Question | State | Evidence / what is still due |
|---|---|---|
| I1 fun | ⚠️ | Not played — `61.02/Lionheart/QA_ARC-0009.md` |
| I2–I6 | ✅ | Stand before the beast; the champion archetype; Courage as approach (Rachman); axis Courage (free); names from the card and Heracles' Labours |
| S1–S6 | ✅ | Card read literally; Heracles; Rachman; Garen, Jarvan IV, Seiya / Naruto; aikido |
| W1–W2 | ✅ | Class sentence (LH74, in game); Seal, Garland, Infinity, The Twelfth Labour carry the Weave |
| M1–M6, K1–K6 | ✅ | One rule (Stand Before the Beast); something at every level 1–12, the forms in ranks at 1, 4, 8 (LH77); ultimate Strangle the Lion; cantrip and Bonus Action at 1 |
| B1–B4 | ❌ | Numbers in `25` (`FEAT_Lionheart_*`, `SPL_Lionheart_*`), verdicts in `22.05/Lionheart.md`; to confirm in playtest |
| T1–T3 | ⚠️ | Stats + Osiris, upcasts generated; probes P1–P16 open (Maiden AC in light armour, `Sheathing`, Turn the Blow's push, the landing) |
| D1 Identity Sheet | ⚠️ | Aspect VFX and icons open |
| D2 sources agree | ✅ | Game files match `SPEC_ARC-0009` (2026-12-07) |

## Open
Probes P1–P22 and QA_ARC-0009 (Owner, replaying from level 1) · *Maiden's Palm*'s group part (every enemy within 1.5 m)
is not built: it needs a new explosion spell id · *Turn the Blow* casts `Target_Arcana_Inner_Spell_TurnTheBlow`
(ARC-0040; replay L2.4) · icons and Aspect VFX · the Palerider's rework loses Bleeding / Gaping
Wound / Hamstring to the Lionheart's vocabulary.
