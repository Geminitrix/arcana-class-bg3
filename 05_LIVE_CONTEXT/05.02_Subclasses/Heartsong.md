---
source: 51 (Progressions, Lists, Stats, Story goals, loca; dump_progression.pl and dossier_texts.pl 2026-12-15) · 21.04/Heartsong/DESIGN.md · HANDOFF ARC-0002 §9–§11
synced_at: 2026-12-15 (ARC-0046 audit: the game after ARC-0017 stages 1–4)
state: synced
reviewed: 2026-10-16 ARC-0014 — no change in the game; R49–R68 are an approved design, build pending (21.04/Heartsong/DESIGN.md); 2026-10-16 ARC-0021 — display name checked, no change; 2026-12-09 ARC-0038 — subclass names (DECISIONS reworded by the rename, no new decision) checked, no change; 2026-12-17 ARC-0046 — R88 is in the game (the Owner's Toolkit edits: Surge targets 2/2/3/3/4, rank III 3 m at slot 5); R86, R87 and R89 wait for the apply; 2026-12-17 ARC-0046 — R86, R87, R89 applied (Overloaded level + 1 turns, Joy's contagion on its bearer, the glossary statuses and tags); this page's full update is the ARC-0046 close (SPEC stage 5); 2026-12-15 ARC-0046 — resynced from the game (rules sections now describe R49–R68 as built); ARC-0017 superseded, its QA retired; the ARC-0046 standards pass (R70–R83) is a design, build pending; 2026-12-15 ARC-0046 — R83 note (the Owner confirmed the UI passives for the ranks), no change; 2026-12-15 ARC-0046 — R84 (Design and Narrative gates passed, ids of DESIGN §13.3 approved), no change; 2026-12-15 ARC-0046 — stage 0 outputs in 55/_wip (the generator, no design change); 2026-12-15 ARC-0046 — stage 1 applied (the generator keeps four Toolkit edits; no design change); 2026-12-15 ARC-0046 — R85 (Awe does not stack), nothing here to change
---

# 🌈 The Heartsong — XIV · Temperance · Aspect of Empathy

**Built and tested in the game files (levels 1–12, ARC-0002 closed 2026-10-12); not in the published 3.1.0.28.**
> **R49–R68 in the game since 2026-10-16** (ARC-0017 stages 1–4), **never played**: ARC-0017 was closed as superseded
> and `QA_ARC-0017` retired. **ARC-0046** (standards pass, 2026-12-15) approved R70–R83 — level map v2 (growth at 4 and
> 8, Emotional Contagion at 10, UI passives), Awakening 3 / 5 / 8 in the §7.1 model with Tier III *The Golden Ewer*, one
> Osiris goal per feature; build pending, then `QA_ARC-0046` level by level. Everything below is the game today.
Control and support through emotions; casts with INT, secondary WIS. Design: `21.04/Heartsong/DESIGN.md`;
decisions R1–R83: `21.04/Heartsong/DECISIONS.md`. Tag `THEHEARTSONG` (`c3a59afe-c03e-4fe0-9c7c-dc45ee46e21e`).

## Chassis
Saves WIS, CHA · Light armour · Daggers, Quarterstaffs, Light Crossbows, Darts · skill list *The Empath* (4 + 2
Expertise) · preset STR 8 DEX 10 CON 10 INT 15 WIS 15 CHA 13 · starting gear `EQP_CC_Heartsong` · sound set Cleric ·
colour coral.

## Progression in the game
| Level | Granted |
|---|---|
| 1 | Weave Surge (container, a child per emotion) · Heartstring (cantrip) · Emotional Overload · passives Emotional Alchemy, Empathic Sight, Overload |
| 2 | Temper |
| 3 | Opposites · Tier I Resonance · *14 - Temperance: Awakening* |
| 5 | Deeper Feelings |
| 6 | Complex Feelings |
| 7 | Overwhelm · Tier II Harmony |
| 9 | Deeper Feelings · Emotional Contagion · Mixed Feelings |
| 10 | Ready: Compassion |
| 11 | Shared Heart |
| 12 | Tier III Aspect of Empathy |

## How it works in the game
- **Weave Surge** — one card (container `Target_Arcana_Drawn_Gen_WeaveSurge`), a child per emotion unlocked by level
  (Joy, Trust, Fear at 1; Anticipation 2; Surprise, Sadness 3; Disgust, Anger 5); each a level-1 card, 2 / 2 / 3 / 3 / 4
  targets with slots 2–6 (the Owner's Toolkit edit, R88). Allies never roll (`SpellAutoResolveOnAlly`), never constructs. A peak (1 turn) fades into a mood
  (5 turns); only a peak that fades on its own leaves a mood. A Surge on a mood reacts by distance on the wheel and
  spends the mood — feeling (1 at 1, 2 at 6, 3 at 9), Overwhelm (0, level 7, once per creature per fight, leaves
  nothing), Catharsis (4, *Opposites* at 3) — and refunds the slot once per turn (Osiris, a region of
  `ARCANA_Heartsong_Overload`). Dice states grow at 5 and 9 (*Deeper Feelings*).
- **Overload** from level 1: +1 per peak, +2 per reaction; settles to half after a fight. Full → *Overloaded*
  (`HEARTSONG_OVERLOAD_FULL`): −1/−2/−3 to INT, WIS, CHA saves and 1d4/2d4/3d4 Psychic each turn (bands 1 / 5 / 9),
  and once per turn a Surge that takes hold of an enemy deals it the same. **Emotional Overload** (level 1, Bonus
  Action, free through the *Overload* passive, needs *Overloaded*): WIS save, every feeling spent for Psychic per feeling
  (half on a success), dance 1 turn on a fail, Mental Fatigue either way; ranks by slot variant — 1 target, 2 (slots
  3–4), area 3 m (slot 5) or 9 m (slot 6; R88).
- **Temper** (level 2, Bonus Action) spends a mood to replay its emotion for 1 turn (WIS save if not an ally).
  **Heartstring** (cantrip) adds 1d4 per feeling. **Emotional Contagion** (level 9) copies the target's mood to its
  allies within 6 m (Concentration). **Ready: Compassion** (level 10) casts Trust on an ally hit by an enemy (helper
  `Target_Arcana_Created_Spell_CompassionTrust`). **Shared Heart** (level 11) links allies: feelings shared, Joy on cast,
  a Catharsis heals them all.
- **Aspect Awakening 14 - Temperance:** goal = reactions caused, **counts down** what is left (3 / 6 / 15 —
  `ARCANA_Aspect_Common`); I Resonance (Catharsis +1d8, The Two Cups) · II Harmony (feelings 2 turns longer, one free
  Surge a turn that brings its mood at once) · III Aspect of Empathy (the meter fills; the dance lasts 2 turns). Old UI
  model: no named tier statuses, LSTags to the passives, `Spell_Enchantment_CalmEmotions` icons.
- Goals: `ARCANA_Heartsong_Overload` (with the refund region), `ARCANA_Heartsong_Grudge`, `ARCANA_Aspect_Temperance`,
  `ARCANA_Heartsong_SharedHeart`. Generator `82_Automation/stats/gen_emotion_alchemy.pl`. Every id: `05.03`, `05.04`.

## Strengths · weaknesses
Control from level 1 · one spell buffs or debuffs · ally effects never roll · slots last through refunds —
needs a turn of setup · enemies resist with WIS saves · constructs feel nothing · the Overload hurts if held.

## Depth audit (2026-10-11, updated 2026-10-15)
Against `21.04/_SUBCLASS_STANDARD.md` §3; the gaps found before the raise were closed by R1–R48 (HANDOFF ARC-0002 §2).

| Question | State | Evidence / what is still due |
|---|---|---|
| I1 fun | ✅ | Probes P0–P33 played and passed (Owner, 2026-10-11/12); balance playtest still proposed (ARC-0010) |
| I3, S3–S6, I6 | ✅ | Archetype "the empath who plays the room"; Iris, Harmonia (R2); fiction R3; Heartweaver names retired (R20–R21, ARC-0003) |
| M3–M6, K2–K6 | ✅ | Emotional Alchemy at 1, converters, ultimate Emotional Overload, Temper and Heartstring at 1–3 |
| P5 fight length | ✅ | Slot refund on a reaction, once per turn (R16) |
| A2 tiers | ✅ | Tier III Aspect of Empathy (R14) |
| B1–B4 | ⚠️ | Numbers in `25`; Emotional Overload 3–4 uses a day since R31 and Harmony to watch (`22.05/Heartsong.md`) |
| D2 sources agree | ⚠️ | Two descriptions behind the mechanic (ARC-0011); the player guide (`75.02`) still shows the old kit (ARC-0006) |

Every other question: ✅.

## Open
ARC-0046 (standards pass): DESIGN and propagation done 2026-12-15; next the Design and Narrative gates, then SPEC /
TOOLKIT / `QA_ARC-0046`, the build, and the Owner plays it level by level. Balance watch (`22.05/Heartsong.md`).
Texts: Emotional Contagion still says *every creature* (`32.01/Heartsong.md`). Icons all borrowed
(`42.04/Heartsong.md`). Player guide: ARC-0006 (after the rework). Card levels of the class: a later spell-level audit
(R73).
