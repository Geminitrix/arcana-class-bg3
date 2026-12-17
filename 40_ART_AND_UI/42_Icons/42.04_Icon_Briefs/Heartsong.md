---
id: 42.04/Heartsong
owner: Icon Artist
source: 21.04/Heartsong/DESIGN.md §2.7 (colours, spectrum), §5; 31.02/Heartsong.md; icons in game (Stats `Icon`, 2026-10-15)
reviewed: 2026-10-16 ARC-0014 — R49–R68: the Weave Surge container, Opposites, Overloaded; Emotional Overload takes the vanilla Synaptic Discharge icon (R51); 2026-10-16 ARC-0021 — display name checked, no change; 2026-12-09 ARC-0038 — subclass names (DECISIONS reworded by the rename, no new decision) checked, no change; 2026-12-15 ARC-0046 — Awakening icons to the §7.1 standard, Tier III *The Golden Ewer* (R75, R80); the UI-only passives (R81) borrow their emotion's or Emotional Overload's icon; 2026-12-15 ARC-0046 — R83 note (the Owner confirmed the UI passives for the ranks), no change; 2026-12-15 ARC-0046 — R84 (Design and Narrative gates passed, ids of DESIGN §13.3 approved), no change; 2026-12-15 ARC-0046 — stage 0 outputs in 55/_wip (the generator, no design change); 2026-12-15 ARC-0046 — stage 1 applied (the generator keeps four Toolkit edits; no design change); 2026-12-15 ARC-0046 — R85 (Awe does not stack), nothing here to change; 2026-12-17 ARC-0046 — R89 the glossary statuses reuse vanilla Spell_Enchantment_CalmEmotions, no new icon
---

# 42.04 · Icon briefs — The Heartsong

**State today:** the subclass icon exists (`42.02/class_and_subclasses/resonant.png`); every one of the 25 Heartsong
spells, passives and tiers borrows a **vanilla** icon, and **9 share `Spell_Enchantment_CalmEmotions`** — the
hotbar can't tell Temper, Emotional Overload, The Two Cups and the passives apart. `42.02/features/the resonant/` is empty.

**Family style:** a pouring motif (cup, ewer, stream) in the subclass coral `#bd4f2b` / `#f39a78`; each Weave Surge in
its emotion's colour on Plutchik's wheel (the spectrum, DESIGN §2.7): Joy yellow · Trust light green · Fear dark green ·
Surprise cyan · Sadness blue · Disgust violet · Anger red · Anticipation orange.
Pipeline: source `42.01` → PNG `42.02/features/the resonant/` → DDS BC7 `42.03`; origin in `00.06/ASSET_ORIGIN_REGISTER.md`.

| Icon | For | Subject · symbol | Palette | Replaces (vanilla today) | Priority |
|---|---|---|---|---|---|
| ICO_Heartsong_Surge_Joy | Weave Surge: Joy | A burst of light spilling from a cup | Yellow + coral | Spell_Enchantment_Heroism | 2 |
| ICO_Heartsong_Surge_Trust | Weave Surge: Trust | Two hands clasped over one stream | Light green | Spell_Abjuration_ShieldOfFaith | 2 |
| ICO_Heartsong_Surge_Fear | Weave Surge: Fear | A thread pulled taut around a shrinking figure | Dark green | Spell_Illusion_PhantasmalKiller | 2 |
| ICO_Heartsong_Surge_Surprise | Weave Surge: Surprise | A cup knocked mid-pour, droplets frozen in air | Cyan | Spell_Enchantment_Enthrall | 2 |
| ICO_Heartsong_Surge_Sadness | Weave Surge: Sadness | A single falling drop, threads going slack | Blue | Spell_Necromancy_RayOfInfeeblement | 2 |
| ICO_Heartsong_Surge_Disgust | Weave Surge: Disgust | A cup turned away, stream recoiling | Violet | Spell_Conjuration_StinkingCloud | 2 |
| ICO_Heartsong_Surge_Anger | Weave Surge: Anger | A boiling stream, threads snapping red | Red | Spell_Enchantment_CrownOfMadness | 2 |
| ICO_Heartsong_Surge_Anticipation | Weave Surge: Anticipation | An open eye in the stream, poised | Orange | Spell_Transmutation_Longstrider | 2 |
| ICO_Heartsong_Heartstring | Heartstring (cantrip) | A heart hanging from one plucked thread | Coral | Spell_Enchantment_ViciousMockery | 3 |
| ICO_Heartsong_Temper | Temper | A stream flowing back up into its cup | Coral + the spectrum | Spell_Enchantment_CalmEmotions (shared) | **1** |
| ~~ICO_Heartsong_EmotionalOverload~~ | Emotional Overload — **no brief needed after the build:** it uses vanilla `Spell_IntellectDevourer_SynapticDischarge` (R51); the row below stays as an option |
| ICO_Heartsong_EmotionalOverload | Emotional Overload (ultimate) | A cup overflowing with every colour into one figure | Full spectrum, dark ground | Spell_Enchantment_CalmEmotions (shared) | **1** |
| ICO_Heartsong_EmotionalContagion | Emotional Contagion | One figure's colour rippling to the figures around it | Coral | Spell_Enchantment_Friends | 3 |
| ICO_Heartsong_ReadyCompassion | Ready: Compassion | A hand catching a falling drop | Indigo (Compassion, DESIGN §2.6) | Spell_Abjuration_Sanctuary | 3 |
| ICO_Heartsong_SharedHeart | Shared Heart (capstone) | Several hearts joined by one braided thread | Coral + gold | Spell_Abjuration_WardingBond | 2 |
| ICO_Heartsong_TheTwoCups | The Two Cups (Aspect card) | The Temperance figure pouring between two cups — card art style | Gold, coral, the spectrum | Spell_Enchantment_CalmEmotions (shared) | **1** |
| ICO_Heartsong_EmotionalAlchemy | Emotional Alchemy | Two coloured streams braiding into a third | Two spectrum colours | Spell_Enchantment_CalmEmotions (shared) | **1** |
| ICO_Heartsong_EmpathicSight | Empathic Sight | An eye with threads of colour in the iris | Coral | Spell_Divination_SeeInvisibility | 3 |
| ICO_Heartsong_Overload | Overload (meter) | A cup filling to the brim, cracking | Coral → red | Spell_Enchantment_CalmEmotions (shared) | **1** |
| ICO_Heartsong_ComplexFeelings | Complex Feelings | Second ring of a wheel lighting up | Spectrum | Spell_Enchantment_Bless | 3 |
| ICO_Heartsong_Overwhelm | Overwhelm | One colour flooding the whole wheel | Spectrum, one dominant | Spell_Illusion_PhantasmalKiller | 3 |
| ICO_Heartsong_MixedFeelings | Mixed Feelings | Outer ring of the wheel, opposite colours touching | Spectrum | Spell_Enchantment_Confusion | 3 |
| ICO_Heartsong_Awakening | 14 - Temperance: Awakening and its tiers (Resonance, Harmony, The Golden Ewer) | The Temperance card glowing, one cup per tier | Gold + coral | Spell_Enchantment_CalmEmotions (shared) → **`Action_Mag_SpellSlotRestoration`** and `_1/_2/_3` for the tiers in the ARC-0046 build (standard §7.1, R75) | **1** |

Priority 1 = the six that today share one icon (readability bug in the hotbar). Statuses (peaks, moods, feelings)
keep vanilla icons until a status-icon pass is decided.

## New after ARC-0014 (R49–R68, build pending)

| Icon | For | Subject · symbol | Palette | Replaces (vanilla today) | Priority |
|---|---|---|---|---|---|
| ICO_Heartsong_WeaveSurge | *Weave Surge* — the container of the eight emotions (R54) | A golden ewer pouring a rainbow stream | The full spectrum on coral | — (new; until drawn, a vanilla enchantment icon) | **1** |
| ICO_Heartsong_Opposites | Opposites *(working name)* — the level-3 passive (R60) | Two opposite colours meeting and snapping in a spark | Spectrum pairs | — (new) | 3 |
| ICO_Heartsong_Overloaded | *Overloaded* — the Mental Fatigue variant on the Heartsong (R51) | A cracked cup leaking every colour into the figure holding it | Coral → red | vanilla Mental Fatigue's `GenericIcon_Intent_Debuff` until drawn | 2 |

The eight emotion icons above become the container's children: they stay, one per emotion.
