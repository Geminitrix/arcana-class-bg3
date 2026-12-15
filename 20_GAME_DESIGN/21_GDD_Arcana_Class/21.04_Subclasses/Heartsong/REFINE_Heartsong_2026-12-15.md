---
id: 21.04/Heartsong/REFINE_Heartsong_2026-12-15
owner: Lead Class Designer (with the Mod Engineer)
status: reviewed — the Owner answered every finding on 2026-12-15 (R70–R78 in DECISIONS.md); this file stays as the record of why
ticket: ARC-0046
created: 2026-12-15
variant: subclass (short — a standards pass, not a redesign)
sources: _SUBCLASS_STANDARD.md v2.1 · _SUBCLASS_REFINING.md · Heartsong/DESIGN.md · Heartsong/DECISIONS.md (R1–R69) · 05.00 · 05.02/Heartsong.md · ARC-0017 · 22.06 §1 (T = 4) · game files via 51 (dump_progression.pl; Spell_Target, Spell_Shout, Passive, Status_BOOST; Story goals ARCANA_Heartsong_*, ARCANA_Aspect_Temperance, ARCANA_Aspect_Common) · Windborn WB16 · Veilwalker DV35, DV45 · Lionheart LH77, LH78, LH85, LH88 · Starchild SC37, SC43
---

# The Heartsong — standards pass (audit from the game)

> A review, written to `_SUBCLASS_REFINING.md`. It audits the Heartsong **as the game holds it today** (ARC-0017's
> stages 1–4, applied 2026-10-16) against the standards the four finished subclasses (Windborn, Veilwalker, Lionheart,
> Starchild, plus the Kingmaker) were brought to. The mechanic, the wheel and the states are not reopened. Each finding
> is followed by the Owner's verdict and the decision it became. Numbers: placeholders only (ADR-0005).

## 1. Summary

| F | Finding | Priority | DM / rule | Verdict | Decision |
|---|---|---|---|---|---|
| F1 | Levels 4 and 8 are empty; the four finished subclasses put a rank of a known button there | must | J8, J4 · WB16, DV35, LH77, SC37 | agreed | R70 |
| F2 | Level 9 is the densest after level 1 | should | J4 | agreed | R70 |
| F3 | The level-up does not announce what arrives (emotions at 2, 3, 5; Emotional Overload ranks) | must | J1, J2 | agreed | R72 |
| F4 | Three cards are below the slot level of the level they arrive at | should | LH78, SC43 | **not adopted** | R73 |
| F5 | Tier III goal is 15 reactions; every other Aspect asks 8 (10 for the High Priestess) | must | J6, A1 | agreed — lower it | R74 |
| F6 | The Awakening is in the old model; Tier III is named *Aspect of Empathy* | must | §7, §7.1 · DV45, LH88 | agreed | R75 |
| F7 | The refund (Emotional Alchemy) lives in the Overload's goal | could | OR-16 | agreed | R76 |
| F8 | `Target_Arcana_Created_Spell_CompassionTrust` is a helper, not a card | could | OR-59 | agreed | R77 |
| F9 | The design, the live context and the ticket state disagree with the game | must | D2 | agreed | R78 |
| F10 | R49–R68 are in the game with no test played (QA_ARC-0017 retired) | must | §10.5, OR-4 | agreed | R78 |

## 2. The current state — the level map in the game

From `dump_progression.pl` (the Heartsong progression) and the `RequirementConditions` of the *Weave Surge* children.

| Level | What arrives | New concepts |
|---|---|---|
| 1 | Emotional Alchemy · Empathic Sight · Overload · *Weave Surge* (Joy, Trust, Fear) · Heartstring · Emotional Overload I | 5 |
| 2 | Anticipation · Temper | 2 |
| 3 | Surprise, Sadness · Opposites (Catharsis) · Tier I *Resonance* + The Two Cups | 3–4 |
| 4 | — | 0 |
| 5 | Disgust, Anger · Emotional Overload II · Deeper Feelings | 3 |
| 6 | Complex Feelings (8 new feeling names) | 1 |
| 7 | Overwhelm (8 intense states) · Tier II *Harmony* | 2 |
| 8 | — | 0 |
| 9 | Mixed Feelings · Emotional Contagion · Emotional Overload III · Deeper Feelings | 4 |
| 10 | Ready: Compassion | 1 |
| 11 | Shared Heart | 1 |
| 12 | Tier III *Aspect of Empathy* | 1 |

The finished subclasses at 4 and 8 (game): Windborn — Zephyr and Twinkle Toes ranks; Veilwalker — Splinter on Command,
the Double's cap and Twice-Told Whispers; Starchild — Outpouring's ranks (Nightfall, Light in the Dark); Lionheart — the
forms' ranks (level maps `_4`, `_8`); Kingmaker — Severance at 4.

## 3. Findings

**F1 · Levels 4 and 8 are empty.** `_SUBCLASS_STANDARD` §6.3 still says they stay empty, but every finished subclass
took the same exception (WB16, DV35, LH77, SC37): a rank of a button the player already uses — a predictable concept
(§6.5) — fills the feat level, so no level-up is empty. The standard's §6.3 text is behind those four decisions: a note
for a standard revision, not for this review (§10 of the method: one review, one scope).

**F2 · Level 9 is dense.** A rule with eight new names, a new card, a rank and a growth step arrive together.

**F3 · The level-up does not announce what arrives.** The eight emotions are children of the *Weave Surge* container,
unlocked by `RequirementConditions` `ClassLevelHigherOrEqualThan(2|3|5,'Arcana')`; the progression only lists the
container. Emotional Overload's ranks come with the slot variant (R66). The level-5 level-up screen shows only
*Deeper Feelings* ("Your moods and feelings grow stronger"): the headline "the whole wheel; the release reaches two"
never shows (DM-J1), and the ranks are never announced (DM-J2).

**F4 · Card level against the slot of the level it arrives.** Emotional Contagion (level 9) is L3, Ready: Compassion
(10) L3, Shared Heart (11) L5; the Lionheart (LH78) and the Starchild (SC43) set a card's level to the highest slot of
that level. **Not adopted** (R73): on PC a card's level is its Thread cost, so it follows the card's power, not the level
it is learnt at.

**F5 · Tier III goal.** `ARCANA_Aspect_Common`: Temperance 3 / 6 / **15**; Fool, Star, Wheel, Strength 3 / 5 / 8; High
Priestess 4 / 7 / 10. In the reference fight (`22.06` §1, T = 4) turn 1 makes no reaction (only a peak that fades leaves a
mood), reactions and new peaks alternate until Tier II's free Surge, and enemies save. Estimate (opinion, to check in
play): 15 lands around turn 5–6, past the reference fight (DM-J6).

**F6 · The Awakening model.** In the game: no named hidden tier statuses; the *Awakening* passive's LSTags are
`Type="Passive"` (the model wants statuses); icons `Spell_Enchantment_CalmEmotions` (the model wants
`Action_Mag_SpellSlotRestoration` and `_1/_2/_3`); the tier statuses carry no cumulative `Passives`; Tier III is named
*Aspect of Empathy*, which §7 forbids.

**F7 · OR-16.** `ARCANA_Heartsong_Overload.txt` holds the Overload (count, reset, empty meter, settle, Overloaded rider,
Mental Fatigue, Tier III fill) **and** the refund region (R16), which belongs to Emotional Alchemy.

**F8 · OR-59.** `Target_Arcana_Created_Spell_CompassionTrust` is the Trust that Ready: Compassion casts — a helper, not a
card made during play: origin `Inner`.

**F9 · Sources disagree.** `DESIGN.md` and `05.02/Heartsong.md` say "R49–R68 approved, build pending", but stages 1–4 are
in the game; `05.00` still lists ARC-0017's tests as pending (closed 2026-12-09); `DESIGN.md` §8 lacks the *Deeper
Feelings* passives (`Arcana_Passive_DeeperFeelings_5`, `_9`); §13.3 still asks to rename `THEHEARTWEAVER`, which no game
file holds.

**F10 · No test.** QA_ARC-0017 (33 tests, none played) was retired with ARC-0017; R49–R68 are untested in play.

## 4. The level map options (F1, F2)

| Level | A (adopted) | B | C |
|---|---|---|---|
| 4 | Emotional Overload II | Deeper Feelings | Emotional Overload II |
| 5 | Disgust, Anger · Deeper Feelings | Disgust, Anger · Emotional Overload II | Disgust, Anger · Deeper Feelings |
| 8 | Emotional Overload III | Deeper Feelings | Emotional Overload III |
| 9 | Mixed Feelings · Emotional Contagion · Deeper Feelings | Mixed Feelings · Emotional Contagion · Emotional Overload III | Mixed Feelings · Deeper Feelings |
| 10 | Ready: Compassion | Ready: Compassion | Emotional Contagion · Ready: Compassion |

- **A** — the Starchild's move (SC37): the signature button's ranks on the feat levels; level 9 one piece lighter; the
  growth rhythm 1 / 5 / 9 of R67 kept. **T2:** the slot does not change at 4 or 8 (slots change at 3, 5, 7, 9, 11), so
  the ranks need a level gate instead of the slot variant of R66 — rank passives have a precedent (Starchild,
  `Arcana_Passive_Nightfall`, `Arcana_Passive_LightInTheDark`); the zero-cost variant trap (Owner test 2026-10-16:
  `ModifyUseCosts` to 0 does not release variants above the current slot) rules out unlocking higher variants early.
- **B** — the cheapest build (level maps move 5/9 → 4/8, the Lionheart's LH77), but breaks R67 and leaves 9 dense.
- **C** — the lightest level 9, at the cost of two cards at 10.

## 5. Open questions (the brainstorm, one per message)

1. The Tier III goal size (R74 — lower than 15).
2. The Tier III name (R75 — from the card or its myth, in order after *Resonance* and *Harmony*).
3. How the level-up announces what arrives (R72 — the mechanism).
4. Emotional Overload ranks at 4 and 8 — technique (R71, T2), settled in the spec with a probe.

## 6. Rollout

Decisions R70–R78 → `DESIGN.md` rewritten once the open questions are answered → propagation by `00.08` (`21.03`, `25`,
`32.01`, `33.03`, `05.02`) → Design and Narrative gates → `SPEC_ARC-0046`, `TOOLKIT_ARC-0046` (OR-5) and
`QA_ARC-0046` (level by level) → the Owner types and plays (OR-11).
