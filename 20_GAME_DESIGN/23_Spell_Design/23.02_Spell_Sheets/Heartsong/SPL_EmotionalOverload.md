---
id: 23.02/Heartsong/SPL_EmotionalOverload
owner: Spell Designer
game_id: Target_Arcana_Created_Spell_EmotionalOverload
design: 21.04/Heartsong/DESIGN.md §6.2, §9
reviewed: 2026-10-16 ARC-0014 — R49–R68 (design approved, build pending); 2026-10-16 ARC-0021 — display name checked, no change; 2026-12-15 ARC-0046 — R81, R82 (one button, ranks by variant); 2026-12-17 ARC-0046 — R86–R88 where the sheet states them (Overloaded level + 1 turns, Surge targets 2/2/3/3/4, Emotional Overload a spell with rank III 3 m at slot 5, Heartstring a bonus action)
---

# Emotional Overload — created (ultimate)

**Intent:** Pour everything the Heartsong felt into the enemy.

**Rules in words:** Wisdom save; every feeling on the target is spent either way. Fail: Psychic damage per feeling and Irresistible Dance 1 turn (2 at Tier III; charm-immune creatures don't dance). Success: half the damage, no dance. Either way: vanilla Mental Fatigue for turns equal to the Heartsong's level. Ends Overloaded, empties the meter. Rank I one enemy within 18 m · II two enemies · III every enemy within 9 m of a point within 18 m (R51, R68).

| | |
|---|---|
| Gained at | level 1 (ranks II at 5, III at 9 — R51, R66, R67: one button, the slot variant's `AmountOfTargets` / area sets the rank, R82; a UI passive announces each rank, R81; rank III is 3 m with slot 5 and 9 m with slot 6, R88) |
| Cost / resource | Bonus Action · only while Overloaded · the full meter is its cost · a level-1 slot spell made free by a hidden passive (R66) · a spell (`IsSpell`, R88 — the Owner's Toolkit edit) |
| Numbers | `25.01_spells/SPL_Heartsong_EmotionalOverload.yaml` |
| In game | R1–R48 built and passed (ARC-0002); R49–R68 approved 2026-10-16 (ARC-0014) — build pending |
