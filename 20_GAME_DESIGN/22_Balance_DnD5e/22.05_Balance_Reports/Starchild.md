---
id: 22.05/Starchild
owner: Balance Designer
source: 21.04/Starchild/DECISIONS.md (SC0–SC44), DESIGN.md §12, REFINE_Starchild.md, 25 (*_Starchild_*)
reviewed: 2026-10-16 ARC-0023 — created (propagation, 00.08); directions only, values in the balance pass; 2026-10-17 ARC-0025 — stage 1 probes (_wip): no change; 2026-12-09 ARC-0038 — subclass names (DECISIONS reworded by the rename, no new decision) checked, no change; 2026-12-09 ARC-0025 — standards pass SC37–SC44: section added; 2026-12-09 ARC-0025 — SC45 (Design and Narrative gates passed) checked, no change; 2026-12-09 ARC-0025 — SC46 (old entries deleted, stats order) checked, no change; 2026-12-09 ARC-0025 — SC47 (build ids) checked, no change; 2026-12-15 ARC-0025 — DoD: current verdict and the playtest changes (SC51–SC53)
---

# 22.05 · Balance — The Starchild

**Current verdict (2026-12-15, ARC-0025 DoD):** the rework is built and the Owner played `QA_ARC-0025` whole (87 pass,
2 skipped, 0 failed). The arithmetic of SC33–SC44 below stands; the playtests changed the sizes in the table that
follows (Owner, SC51–SC53; values in `25`). Nothing in play read as above band; V5 and V6 stay to watch in long
campaigns. The 3.1 sections below are history (the kit has left the game). Currency and parameters:
`22.06/Arcana_Power_Budget.md`.

## Playtest changes — SC51–SC53 (QA_ARC-0025, 2026-12-14 / 15)

| Change | Direction | Arithmetic (level and slot of first use, modifier +4 to 7, +5 from 8) | Verdict |
|---|---|---|---|
| Halo +2 AC always on (Starshield +3; was +3 / +4 only while marked) | **Down** in size, **up** in uptime | A slot-2 bonus action: +2 AC for 3 turns on any ally ≈ Shield of Faith without Concentration | ✅ in the slot-2 band |
| Corona: Burning on an enemy that ends its turn within 3 m | **Up** (area, no hit needed) | Burning 1d4 a turn on each enemy that stays near the ally | ✅ a zone of denial; small dice |
| Guiding Light 2 per hit to any ally (Polaris 4; was 1d6 + mod, marked allies) | **Down** per hit, **up** in reach | 3 turns × ~2 hits × 2 = 12 over the mark (Polaris 24) | ✅ a slot-3 action that supports martial allies |
| Cleansing Rain heals 1d4 / 1d6 per slot above 1, no modifier (was 1d4 / 1d8 per slot + mod) | **Down** | Slot 2 marked: 2.5 (Starwater 3.5) instead of 9 + 4 | ✅ the cleanse is the card; the heal a bonus |
| High Noon: Burning on every enemy still inside (was a 9 m zone) | **Sideways** | 1d4 a turn × 2 turns on each enemy held, plus the Restrain save | ✅ the larger zone did not match the visual |
| Flare once per combat (3 copies) | **Down** | One Flare a fight from a deck of three | ✅ brakes the area damage the 3.1 kit left open |
| The playtests' cooldowns back (Sing a Hymn, Rekindle Nova, Cleansing Rain Starwater) | — | as designed (SC23, Rekindle once per long rest, Cleansing Rain per short rest) | ✅ |

## History — the 3.1 kit (left the game with ARC-0025)

| Feature | Verdict | Why |
|---|---|---|
| Starcall → Rejuvenation → free Astral Infusion | ✅ in band (estimate) | A bonus-action heal every turn paid by an action spent on damage; the loop is the subclass |
| Astral Infusion 1d10 per slot level | ⚠️ **watch** | A bonus action above vanilla Healing Word (1d4 + modifier per level); paid by her HP or by Rejuvenation, which Starcall gives every turn |
| Solar Purge (21 conditions, one cast) | ⚠️ **watch** | Wider than any vanilla cleanse; short-rest cooldown is the only brake |
| Solar Flare 8d6 + Stun 1 turn, 3 copies, no cooldown | ❌ **high** | Damage plus Stun on an area at level 11 with no cooldown; the Stun leaves in SC26 |
| Final Spark + Recast (kill resets every cooldown) | ❌ **high** | A cooldown reset on a kill; removed by SC26 |
| Awakening goals 5× / 8× / 12× level of healing | ❓ untested | Depends on allies being hurt first; replaced by SC17 |
| Tier III +3 Wisdom | ❌ off-standard | An ability bonus (DM-A2); removed by SC16 |

## SC0–SC32 — approved design (ARC-0023, 2026-10-16; built by ARC-0025)

| Change | Direction | Knob (`25`, `pending_build`) | Verdict until tested |
|---|---|---|---|
| SC6 Hymns shape every heal: Stars focused, Sun radiant spill, Moon tidal | **Flat** in total, different shape | `SPL_Starchild_Outpouring` `stars_focus`, `sun_spill_share`, `moon_now_share`, `moon_tide_turns` | ⚠️ the Sun's spill total over several allies must stay **below** the Stars on one ally (SC6 brake, B1) |
| SC10 Dusk / Nightfall marks; her heal answers them (Dawn on Nightfall) | **Up** on marked allies | `FEAT_Starchild_DuskAndNightfall` `dusk_answer`, `dawn_answer`, thresholds ‹½› / ‹¼› | ⚠️ waiting for Nightfall must stay a gamble: the Dawn bonus below the expected cost of an ally's exposure (B3) |
| SC11 Downed clears the mark | **Down** for yo-yo reviving | — (rule) | ✅ stops the BG3 Downed-then-heal loop from paying Dawn |
| SC12 Light in the Dark (level 8, SC37) | **Up** at 8 | `FEAT_Starchild_LightInTheDark` `self_bonus` | ⚠️ her bonus + the target's mark ≤ Dawn (cap in `25`) |
| SC13 Elpis' Jar answers every mark at once | **Up** with the field's danger | `SPL_Starchild_ElpisJar` `plain_heal`, `dusk_heal`, `dawn_heal` | ⚠️ the strongest heal of the class at level 7; once per combat is the brake |
| SC16–SC19 Awakening: answered marks; Tier I Great Star + Undying Hope, Tier II conditions, Tier III Eclipse | **Up** at 7 and 12; +3 Wisdom and damage riders **leave** | `FEAT_Starchild_AspectAwakening` `goals_next` ‹3 / 5 / 8›, `STA_Starchild_TierConditions` `duration_next` | ⚠️ price the best case (B2); check Great Star vs Eclipse evens out across singers (B4) |
| SC19 First heal of the turn gate | **Down** (one empowered heal per round) | `first_heal_gate` (1 turn, StartTurn) | ✅ caps Tier II / III to one trigger per round |
| SC20, SC25, SC26 card rework (Halo no Concentration, Guiding Light an enemy mark, Flare without Stun, Final Spark removed) | **Down** on damage and control, **up** on support | `SPL_Starchild_*` | ⚠️ Halo without Concentration stacks with other Concentration buffs — the Dusk / Nightfall condition is the brake |
| SC27–SC28 Lantern skill bonus | Flat (exploration) | `SPL_Starchild_Lantern` `skill_bonus` | Must stay below Weaver Hand: Guide |
| SC23 Unsung costs a bonus action | **Down** (small) | — | ✅ |

**Net reading:** power moves from damage (Solar Flare's Stun, Final Spark, Moonlit / Sunlit dice) and a flat Tier III
stat into **healing that rewards timing**. The Timing axis (SC7) is the brake: the strongest heals need an ally already
in danger, and a fallen ally loses the mark.

## Checks for the balance pass (DESIGN §12)

| B# | Check | Pass if |
|---|---|---|
| B1 | Sun spill total vs Stars single heal, at levels 1, 5, 10 | Sun total < Stars single, in every band |
| B2 | Best case: first heal on a Nightfall ally under Eclipse (Dawn + three shapes + three conditions) | Within the level-12 budget of `22.06` |
| B3 | Dawn bonus vs the expected damage an ally takes between Dusk and Nightfall | Waiting is a gamble, not the default |
| B4 | Great Star (Tier I) vs Eclipse (Tier III) per Hymn | No Hymn gains clearly more from the Awakening |
| B5 | The three Hymns equally viable (SC4) | Each Hymn wins a recognisable fight (Stars boss, Sun spread damage, Moon long fights) |
| B6 | PC deck (DM-P12): Comet and Outpouring in the same hand | Probability computed and acceptable |

## What would prove it wrong (playtest — merge into the playtest ticket)

| V# | Fight | Metric | Right if | Wrong if |
|---|---|---|---|---|
| V1 | Level 4, any | Turns she waits for Nightfall vs answers Dusk | Both happen; waiting sometimes costs an ally | Always one or the other |
| V2 | Level 3–7 | Turn the Awakening tiers wake | Wakes in a fight with real danger | Wakes in easy fights, or never |
| V3 | Level 7, Sun day | Total Sun healing vs a Stars day on the same fight | Each wins its own fight | One Hymn always wins |
| V4 | Level 12, Tier III | Eclipse first heal per round | Feels like the peak, not a wipe of the fight | Decides the fight alone |

## ARC-0025 Stage 0 · R1 the heal core — approved 2026-10-17 (SC33)

Vanilla anchors (Shared `Spell_Target.txt`): Healing Word `1d4+SpellCastingAbilityModifier` (+1d4 per level), Cure
Wounds `1d8+modifier` (+1d8 per level). N = slot level; example slot 3, modifier +4 (level 5). Currency `22.06` §2, §7:
1 HP healed = 0.6; ×0.8 on a hurt ally, ×0.5 spill on allies who may be healthy, healing over time ×0.7.

| Hymn | Heal | Average | Points |
|---|---|---|---|
| Stars — Lodestar Balm | N×1d10 + mod | 20.5 | 20.5×0.6×0.8 = **9.8** |
| Sun — Noonday Pour | target N×1d6 + mod; 1 ally within 3 m N×1d4; 1 enemy next to the target 1d4 Fire | 14.5 + 7.5 + 2.5 dmg | 6.96 + 2.25 + 1.6 = **10.8** |
| Moon — Rising Tide | N×1d4 + mod now; N×1d4 at each of 2 turn starts; attacker −3 m | 11.5 + 15 | 5.5 + 5.0 + ~0.3 = **10.8** |

Marks: Dusk +N×1d4 (+7.5), Dawn +N×1d8 (+13.5), the Hymn part doubled. Waiting (B3): at level 5 an ally at 40% of
~44 HP has ~18 HP, one enemy round on them ~16 (2A) — about an even chance of Downed for +6 HP over Dusk → a gamble.
Against vanilla: a slot-3 Healing Word heals 11.5 as a bonus action; Outpouring heals 11.5–20.5 and pays HP without
Afterglow — **watch** at the band check (B1 of the playtest), as the specialist healer it is meant to lead.

## ARC-0025 Stage 0 · R2 the Awakening — approved 2026-10-17 (SC34)

Goals 3 / 5 / 8 (cumulative): ~1 answer a turn in a hard fight + Hesperus + Elpis' Jar (several at once) → Tier I by
turn 2, II by 3, III by 4 of a T = 4 fight (`22.06` §1); same steps as the Kingmaker. Conditions on one enemy turn
(2A): Dazzled −1d4 (≈12.5% fewer hits) 1 turn ≈ 3 · half movement 2 turns ≈ 3.5 · Burning 1d4 × 2 turns ≈ 4 (less vs
fire resistance) — within a point (SC4). Great Star: 2 answers of Lodestar Balm — level 5 ≈ 2 × 20.5 HP ≈ 20 points,
level 12 ≈ 2 × 38 HP ≈ 36 points (≈ 3A) for a once-per-combat 0-Thread card. **Watch:** the answers count for the
Awakening; if Tier III comes before turn 3, answer once only.

## ARC-0025 Stage 0 · R3 the cards — approved 2026-10-17 (SC35)

Values per card in `25` (`SPL_Starchild_*`). Checks: **Elpis' Jar** level 7 (slot 4, +4), one Nightfall + one Dusk +
two unmarked = 32 + 24 + 14 + 14 = 84 HP ≈ 40 points ≈ 5A once per combat — the kit's strongest turn. **Flare** 6d6
(21) on ~3 targets + Burning ≈ a slot-3 Fireball, below the slot-6 band on purpose (SC26). **Halo** +3 AC on a focused
ally for 3 turns ≈ 0.7A — **watch** (weak by the formula; a level-2 bonus action, no Concentration). **Rekindle** ≈ 3A
(`22.06` §7) plus the Dawn it sets up. Durations ≤ 5 turns; the Moon's "longer" variants stay within T + 1.

## ARC-0025 Stage 0 · R4 — approved 2026-10-17 (SC36)

Lantern +1 to two skills for the group within 6 m, against Weaver Hand: Guide's +1d4 (≈2.5) on one check of one
target with Concentration. Light in the Dark + spellcasting modifier, never on a Dawn: slot 5, Dusk +12.5 + 5 = 17.5
< Dawn +22.5 (cap SC12).

## ARC-0025 standards pass — SC37–SC44, 2026-12-09

No size changes except Flare's base (SC43); the rest moves levels or action types. Slot levels from `05.01` §3
(Warlock-like: L2 at 3–4, L4 at 7–8, L5 at 9–10, L6 at 11–12); modifier +4 to level 7, +5 from 8.

| Change | Direction | Arithmetic | Verdict |
|---|---|---|---|
| SC37 Nightfall and Dawn at 4 (was 5) | **Up** one level earlier | Slot 2 Lodestar Balm on Nightfall: 2d10 + 4 + Dawn 2d8 = 11 + 4 + 9 = 24 (vs 15 unmarked, 20 on Dusk) | ✅ the Dawn bonus scales with the slot, so arriving earlier arrives smaller |
| SC37 Light in the Dark at 8 (was 10) | **Up** two levels earlier | Slot 4: Dusk +10 + 5 = 15 < Dawn +18 | ✅ the SC12 cap holds at 8 |
| SC39 Undying Hope gives Dusk at level 3 | **Down** at 3 | The rescue answers +2d4 (5) instead of +2d8 (9) at slot 2 | ✅ |
| SC40 / SC44 Dawnbringer at 11 (was 12), an Action | **Up** one level earlier | 3 turns of Dusk answered as Nightfall: slot 6, +6d8 − 6d4 = +12 a heal; the turn it is cast still heals (Outpouring) | ⚠️ watch V5 — the capstone budget (`22.06`) |
| SC43 Flare a level-5 card at 10 | **Down** at 10 | 5d6 (17.5, half on a save) on ~3 targets + Burning; answer 5d4 + 5 (17.5); at 11 the approved 6d6 / 6d4 + 5 via `_6` | ✅ below the slot-5 band on purpose (SC26) |
| SC41 The Great Star answers by itself | **Up** (action economy) | 2 answers of Lodestar Balm at her slot (slot 2: 2d10 + 4 = 15, + the mark's bonus) with no action spent, once per combat | ⚠️ watch V6 — free healing at Tier I |
| SC44 Tether an Action | — | Rescue + Outpouring the same turn; no Comet that turn | ✅ the turn's choice (Comet vs control) stays |

| # | Level, Hymn | Watch | Healthy | Broken |
|---|---|---|---|---|
| V5 | Level 11, any | Dawnbringer's 3 turns | A strong close to a hard fight | Every Dusk a Dawn makes waiting for Nightfall pointless all fight |
| V6 | Level 3–6, any | The Great Star's two free answers | It saves a fight once | Tier I becomes the strongest heal of the day at 3 |
