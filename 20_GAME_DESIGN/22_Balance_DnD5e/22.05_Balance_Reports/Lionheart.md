---
id: 22.05/Lionheart
owner: Balance Designer
source: 21.04/Lionheart/DECISIONS.md (LH1–LH83), DESIGN.md §4–§8
reviewed: 2026-10-17 ARC-0027 — created (propagation, 00.08); 2026-12-07 ARC-0009 — LH77, LH78 checked; 2026-12-07 ARC-0009 — balance pass approved by the Owner (LH79–LH83); 2026-12-09 ARC-0041 — LH92 (every side enters its form; Shelter's movement is a status) checked, no change; 2026-12-09 ARC-0042 — LH93: Strangle's free Second Edge re-estimated (watch); the Lion's reduction now also covers throws (small: throws are rare); 2026-12-09 ARC-0042 — LH94: Fang 5d8, Judgement 20 % and 10d8, One Beast; 2026-12-09 ARC-0042 — LH95 (Palm single-target, Wear the Hide to the next turn's start); 2026-12-09 ARC-0043 — LH96 (Shelter's movement goes to the pulled ally; the Owner's icons and VFX) checked, no change; 2026-12-09 ARC-0044 — the Shelter text script in _wip (LH96, no new decision) checked, no change
---

# 22.05 · Balance — The Lionheart (current verdict)

**Balance pass done and approved by the Owner on 2026-12-07** (ARC-0009). The arithmetic is in
`2026-12-07_ARC-0009_Lionheart_Balance.md`; the values are in `25_Master_Data` (`FEAT_Lionheart_Courage`,
`FEAT_Lionheart_Forms`, `FEAT_Lionheart_AspectAwakening`, seven `SPL_Lionheart_*`). Not built yet: every verdict is
arithmetic, to confirm in playtest (report §9). Currency: `22.06/Arcana_Power_Budget.md`.

| Area | Verdict | Numbers |
|---|---|---|
| Courage gain (approach + threat, reach 3 m, cap 3 / 5 / 7) | ✅ balanced | ≈ 1.3 / 1.55 / 1.8 a round; first price on turn 2–3; overflows the cap at T2–T3 (a point ≈ 0.5A) |
| Lion: +1d4 → 1d6 → 1d8 vs the Villain | ✅ balanced | A Lion turn at T2 ≈ 15.8, between the Fighter (≈ 15) and the Barbarian (18–21) |
| Lion reduction 2 → 3 → 4 | ✅ balanced (LH83) | ≈ 36 % of a T2 hit at level 8, under the Barbarian's resistance |
| Maiden: AC 10 + DEX + STR unarmoured, +1 / +1 / +2 in light armour; −1d4 → 1d8 on the Villain | ✅ balanced | Matches the Barbarian's formula; the penalty ≈ 0.15–0.25A a turn |
| Maiden damage (STR × slot level; *Grip* ×1 / 2 / 3) | ✅ balanced (LH79) | *Grip* 0.74–1.0A; *Seal* R 1.0; *Palm* R 1.0 (LH80) |
| *Throw* | ⚠️ situational | R 0.4 at slot 1 → 0.8 at slot 6; its value is BG3's chasms and surfaces, and the second creature (LH80) |
| *Pounce* +1d6, *Rend* +1d8, *Fang* +5d8 (LH94, was 8d8) (+1 die per slot level above the card's) | ✅ lowered in ARC-0040 (LH87): the playtest found *Rend* and *Pounce* too strong early (≈ 25 damage on one target at level 1, against 11-HP enemies) | level 1: *Rend* 9 → 4.5, *Pounce* 7 → 3.5 extra; slot 6: 31.5 → 27 and 24.5 → 21; *Fang* 45.5 → 32 average with a 1d8 + 5 weapon, R ≈ 0.88 → ≈ 0.62 before its riders (the Owner found it too high in play) |
| *Roar* (6 m, 2d4 Thunder, Frightened 2 turns) | ✅ balanced | R 1.0 with ≈ 2.5 enemies |
| *Second Edge* (Extra Attack for 1 Courage) | ✅ balanced | ≈ 80 % of Lion turns from turn 2 |
| *Strangle the Lion* (no save, Restrained 2 turns, 2d8 + 1d8 per Courage, then *Second Edge* at once and free, LH93) | ⚠️ watch (LH81, LH93) | R 1.04 → ≈ 1.3 with the free weapon attack (an estimate: ≈ 7 damage at level 5, 1d8 + 3 + the Lion's 1d6 at 65 % to hit); ≈ 1.1 at level 12 with 7 Courage. Once per combat, at Courage 0. If it plays strong: no rider (ARC-0042 option A) |
| *Lion's Judgement* (Advantage; under 20 % dies, no HP cap; else 10d8 Radiant; needs 5 Courage on the button — LH94) | ⚠️ watch | 54 → 45 damage when it doesn't kill; any boss is executable from 20 % (a 400-HP boss: 80 HP, was 60). Once per Long Rest, so the stronger execute stays rare |
| ***One Beast*** (LH94: damage to anyone but the Villain halved) | ⚠️ a drawback, watch | Area and group cards lose value: *Roar* with ≈ 2.5 enemies R 1.0 → ≈ 0.7 (the Villain full, ≈ 1.5 others half); *Throw*'s second creature loses half its damage, not their control. The single-target hand (*Rend*, *Fang*, *Strangle*) is untouched. Pushes the subclass further into its niche: strong on one beast, weak on a swarm |
| Awakening 3 / 5 / 8 Courage spent | ✅ balanced | Each tier on turn 3–4 at its level; no lone-boss rule needed |
| *The Twelfth Labour* | ✅ watch | ≈ 8 % of D a day (Tier III, lethal damage and a Villain standing) |
| Upcast (one die, or one more × of Strength and more control, per slot level) | ✅ as the class | Below a native card of that level (R ≈ 0.75), like every Arcana card |
| Totals | ✅ lean weak | T1 ≈ 80 %, T2 ≈ 95–105 % with cards, T3 ≈ 95 % with the capstone and Tier III |
