---
id: 32.04/ARC-0046_Heartsong
owner: Lore Writer
ticket: ARC-0046
source: 32.01/Heartsong.md §"Texts the ARC-0046 build needs" (drafts, 2026-12-15) · 21.04/Heartsong/DESIGN.md §8–§10 · DECISIONS.md R35, R62, R75, R79–R83 · 33.03
reviewed: 2026-12-15 ARC-0046 — Narrative gate, the build's texts — pass
---

# 32.04 · Narrative gate — The Heartsong, standards pass (ARC-0046)

Result: **pass** — Owner, 2026-12-15 ("Aprovo os dois", R84). Applied with the build; the final polish waits for ARC-0006. Numbers in the
texts come from `25` (`*_arc0046` keys) through `[n]` parameters, never typed.

## The texts

| # | Piece | Name | Text | Decision |
|---|---|---|---|---|
| N1 | `Arcana_Passive_Aspect_Temperance_Awakening` | 14 - Temperance: Awakening | Cause reactions during a fight to awaken the Aspect of Empathy until combat ends. Every feeling you braid, every emotion you intensify and every Catharsis counts. Each goal you reach awakens one more tier.<br><br>Level 3: cause 3 reactions to gain Resonance and The Two Cups.<br><br>Level 7: cause 5 reactions to also gain Harmony.<br><br>Level 12: cause 8 reactions to gain The Golden Ewer.<br><br>The Awakening status shows how much is left to the next tier. | R75, R79, R80 |
| N2 | `RESONANCE` (hidden, named) · `Arcana_Passive_Aspect_Temperance_I` | Resonance | Catharsis deals or restores an extra 1d8. | R75 (today's text) |
| N3 | `HARMONY` (hidden, named) · `Arcana_Passive_Aspect_Temperance_II` | Harmony | Feelings you braid last 2 turns longer. Once per turn, a Weave Surge costs no action, and the emotion it leaves brings its mood at once. | R75 (today's text) |
| N4 | `THE_GOLDEN_EWER` (hidden, named) · `Arcana_Passive_Aspect_Temperance_III` | The Golden Ewer | When it awakens, your Overload fills at once, and creatures dancing from your Emotional Overload dance for [1] turns. | R80 |
| N5 | `ASPECT_AWAKENED_TEMPERANCE_III` | 14 - Temperance: Awakened III | Resonance: (N2) Harmony: (N3) The Golden Ewer: (N4) — cumulative, like the Windborn's | R75 |
| N6 | `ASPECT_PROGRESS_TEMPERANCE_III` | Awakening | Reactions left to cause to awaken The Golden Ewer. | R80 |
| N7 | `Arcana_Passive_WeaveSurge_2` (UI) | Weave Surge: Anticipation | Your Weave Surge can now pour Anticipation. It braids with Joy and Anger, and snaps against Surprise. | R81 |
| N8 | `Arcana_Passive_WeaveSurge_3` (UI) | Weave Surge: Surprise and Sadness | Your Weave Surge can now pour Surprise and Sadness. Opposite emotions now snap into Catharsis. | R81 |
| N9 | `Arcana_Passive_WeaveSurge_5` (UI) | Weave Surge: Disgust and Anger | Your Weave Surge can now pour Disgust and Anger: the whole wheel of emotions is yours. | R81 |
| N10 | `Arcana_Passive_EmotionalOverload_5` (UI) | Emotional Overload II | Emotional Overload now reaches 2 creatures. | R81, R83 |
| N11 | `Arcana_Passive_EmotionalOverload_9` (UI) | Emotional Overload III | Emotional Overload now reaches every enemy within [1] of a point. | R81, R83 |
| N12 | `Arcana_Passive_DeeperFeelings_4`, `_8` | Deeper Feelings | Your moods and feelings grow stronger. | R62, R83 (today's text) |
| N13 | `HEARTSONG_OVERLOAD_FULL` | Overloaded | Today's text with "both growing at levels 4 and 8". | R83 |
| N14 | `Target_Arcana_Drawn_Spell_EmotionalContagion`, `HEARTSONG_CONTAGION` | Emotional Contagion | Today's texts with "every ally of it within [1]" / "every ally within [1]" in place of "every creature" — the open review note of `32.01` | R35 |

N1 keeps *the Aspect of Empathy* as the name of the awakened state (the Aspect's name, `33.03`); only Tier III gets
its own name (`_SUBCLASS_STANDARD.md` §7: tier names from the card or the myth). The Two Cups joins the Level 3 line,
as the Windborn's Awakening names its card with its tier.

## Checks

- **Style** (`bg3_english_writing_style`): British spelling; no em dash in the game texts; `[n]` as noun phrases;
  tier names capitalised as names; the UI passives follow the level-up voice ("Your … can now …").
- **Vanilla collisions** (ARC-0021), 2026-12-15: none. The status ids `RESONANCE`, `HARMONY`, `THE_GOLDEN_EWER` and the
  new passive and band ids are absent from vanilla `Shared` / `Gustav` Stats (Status_*, Passive) and from the mod; the
  names *The Golden Ewer*, *Resonance*, *Harmony*, *Deeper Feelings*, *Emotional Overload II/III* are not a vanilla
  English name (exact match in `english.loca`).
- **The wheel** (N7, N8): Anticipation braids with its neighbours Joy and Anger and snaps against its opposite
  Surprise (`DESIGN.md` §4, generator `@WHEEL`); Catharsis arrives with *Opposites* at level 3.
- **Myth** (N4): Iris carries the water of the Styx in a golden ewer — Hesiod, *Theogony*, the Styx passage
  (`31.02/Heartsong.md`).

**Translations affected:** the other languages keep the old strings until the localization round (ARC-0013).

## Build note (2026-12-15, stage 0)

N1's last line is built as every §7.1 Aspect writes it: *The <Awakening Progress> status shows how much is left to the
next tier*, the name opening the progress status (the Windborn's text). N5 keeps plain tier labels, as the Windborn's.
