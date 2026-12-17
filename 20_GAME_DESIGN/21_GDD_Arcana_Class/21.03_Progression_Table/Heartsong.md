---
id: 21.03/Heartsong
owner: Lead Class Designer
source: 21.04_Subclasses/Heartsong/DESIGN.md §10 (R59, R67, R83)
reviewed: 2026-10-16 ARC-0014 — rewritten with the spread map (R59) and the 1/5/9 growth (R67); 2026-10-16 ARC-0021 — display name *Heartsong* (R69); 2026-12-09 ARC-0038 — subclass names checked, no change; 2026-12-15 ARC-0046 — level map v2 (R83): growth at 4 and 8, Emotional Contagion at 10, UI passives, Tier III *The Golden Ewer*; 2026-12-15 ARC-0046 — R83 note (the Owner confirmed the UI passives for the ranks), no change; 2026-12-15 ARC-0046 — R84 (Design and Narrative gates passed, ids of DESIGN §13.3 approved), no change; 2026-12-15 ARC-0046 — stage 0 outputs in 55/_wip (the generator, no design change); 2026-12-15 ARC-0046 — stage 1 applied (the generator keeps four Toolkit edits; no design change); 2026-12-15 ARC-0046 — R85 (Awe does not stack), nothing here to change; 2026-12-17 ARC-0046 — R88 Surge targets; R86, R87, R89 do not change the table
---

# 21.03 · Progression — The Heartsong (levels 1–12)

What each level grants **on top of the base class** (`21.03/Arcana.md`). **Approved design (R1–R83).** The game holds
R1–R68 (growth at 5 and 9, Emotional Contagion at 9, no UI passives, Tier III *Aspect of Empathy* —
`05.02/Heartsong.md`) until the ARC-0046 build ships. Numbers: `25_Master_Data` (`*_Heartsong_*`). Cards are listed by
in-game name; ids in `23.02_Spell_Sheets/Heartsong/` and `DESIGN.md` §13.3.

**Level map v2 — every level 1–12 carries something** (R83): the feat levels 4 and 8 carry the growth steps; a
*(UI)* passive only names on the level-up screen what arrived (R81).

| Level | Passives | Cards and features | Why here |
|---|---|---|---|
| **1** | Emotional Alchemy (refund, R49, kindness rule) · Empathic Sight · Overload (also makes Emotional Overload free) | *Weave Surge* (container): Joy, Trust, Fear · Heartstring · Emotional Overload I (one target) | The mechanic plays from level 1: two primary feelings, and the meter's release |
| **2** | *Weave Surge: Anticipation* (UI) | *Weave Surge*: Anticipation · Temper (Bonus Action) | A second play each turn; Optimism |
| **3** | Opposites *(working name)* · Tier I *Resonance* · 14 - Temperance: Awakening · *Weave Surge: Surprise and Sadness* (UI) | *Weave Surge*: Surprise, Sadness · Aspect card The Two Cups (conjured when Tier I wakes) | The first opposite pairs: Catharsis is taught when it is usable |
| **4** | Deeper Feelings | First growth step: the dice states, Catharsis, *Overloaded* | Feat level; a predictable step |
| **5** | *Weave Surge: Disgust and Anger* (UI) · *Emotional Overload II* (UI) | *Weave Surge*: Disgust, Anger (the whole wheel) · Emotional Overload II (two targets, slot 3) | The whole wheel and a stronger release at vanilla's level-5 spike |
| **6** | Complex Feelings | — | Distance 2 alone, one level after the wheel completes |
| **7** | Overwhelm · Tier II *Harmony* | — | Distance 0, once per creature per fight |
| **8** | Deeper Feelings | Second growth step | Feat level; a predictable step |
| **9** | Mixed Feelings · *Emotional Overload III* (UI) | Emotional Overload III (the area, slot 5) | Distance 3; the release floods the field |
| **10** | — | Emotional Contagion (level 3 card) · Ready: Compassion (reaction card) | Feelings spread through a crowd; answers an ally's pain |
| **11** | — | Shared Heart (capstone, level 5 card) | Links the party; Joy on cast |
| **12** | Tier III *The Golden Ewer* | — | The dam breaks: the meter fills, the dance lasts longer |
| 13–20 | Reserved (expansion module, `21.07`) | | |

Emotions are level-1 cards whose generated upcast variants reach 2 / 2 / 3 / 3 / 4 targets with slots 2–6 (R88). Emotional
Overload is one button whose slot variants set its rank (1–2, 3–4, 5–6; R82). Growth steps (the dice states,
*Overloaded*, Catharsis) at levels 4 and 8; Heartstring's base damage keeps the vanilla cantrip map. A card's level is
its power and its Thread cost, not the level it is learnt at (R73). Awakening goals: 3 / 5 / 8 reactions (R79).
