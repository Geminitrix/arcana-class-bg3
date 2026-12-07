# Lionheart · balance pass (ARC-0009, 2026-12-07)

The arithmetic behind the Lionheart's numbers. **Approved by the Owner on 2026-12-07**, with the design changes of
§8 (LH79–LH83). The values live in `25_Master_Data` (`FEAT_Lionheart_*`, `SPL_Lionheart_*`). Design:
`21.04/Lionheart/DESIGN.md`. First educated guesses: every number has a playtest check in §9.

## Assumptions

The currency and parameters of `22.06/Arcana_Power_Budget.md`: 1 point = 1 expected damage on one target; E = 4
encounters, T = 4 turns; **A** = 4 / 8 / 11 and **D** = 132 / 304 / 504 in tiers 1 / 2 / 3 (levels 1–4 / 5–8 / 9–12);
slot value S(N) = 8 / 12 / 20 / 24 / 28 / 32; a card costs **A + S(card level)**. Woven Spell Slot level 1–6 at
character levels 1 / 3 / 5 / 7 / 9 / 11.

| | T1 | T2 | T3 |
|---|---|---|---|
| Lionheart attack, p(hit) (enemy AC 13 / 15 / 16) | 0.65 | 0.65 | 0.70 |
| Enemy Strength save fail (DC 13 / 15 / 17, STR −1 adjustment) | 0.55 | 0.60 | 0.65 |
| Enemy Wisdom save fail (WIS −1 adjustment) | 0.55 | 0.60 | 0.65 |
| Strength modifier (preset STR 15 + 2; feats at 4 and 8) | +3 (+4 at level 4) | +4 (+5 at level 8) | +5 |
| Weapon (Greatsword 2d6 + STR), physical ×0.93 | 0.65 × 10 × 0.93 = **6.0** | 0.65 × 11 × 0.93 = **6.65** | 0.70 × 12 × 0.93 = **7.8** |

Party of 4. The Villain makes 1 attack a round at T1, ≈ 1.5 at T2, ≈ 2 at T3; about half of them land on the
Lionheart (it stands in reach, and the Maiden penalises its attacks on anyone else). Fighter anchor at T2: 2 attacks
≈ 13.3 a turn (+ fighting style ≈ 15); Barbarian ≈ 18–21 with Rage and Reckless Attack.

## 1. Courage — `FEAT_Lionheart_Courage`

| | T1 | T2 | T3 |
|---|---|---|---|
| Approach (ends the turn in reach ≈ 80 % of turns) | 0.8 | 0.8 | 0.8 |
| Threat (Villain attacks on the Lionheart, hit or miss) | 0.5 | 0.75 | 1.0 |
| **Gain per round** | **≈ 1.3** | **≈ 1.55** | **≈ 1.8** (≈ 2.5 with two Villains, Tier II) |

- **First price (2):** Courage ≈ 1.3 after turn 1, so turn 2 about half the time, turn 3 always — the worked example
  of DESIGN §4.6.
- **The flow at T2:** *Second Edge* spends ≈ 0.6 a round (it needs a weapon attack with the Action, so only on Lion
  turns, ≈ 60 %). The rest, ≈ 4 a fight, pays one *Strangle* (2–3) and about one card price. Courage overflows the
  cap, so its marginal value is low: **≈ 0.5A a point**. The riders can be small (§3) and the auto-pay rule
  (LH76) costs little.
- **Cap 3 / 5 / 7** stays: 3 holds one price plus *Second Edge*; 5 is *Lion's Judgement*; 7 feeds a large
  *Strangle* at level 12.
- **Reach: 3 m** centre to centre. Osiris `GetDistanceTo` measures from centre to centre: 1.5 m of melee plus two
  body radii, reach weapons, a Large Villain. To confirm in game (DESIGN §14).

## 2. The forms — `FEAT_Lionheart_Forms`

**Lion, extra damage against the Villain 1d4 → 1d6 (level 4) → 1d8 (level 8).** A turn in the Lion at T2: weapon 6.65
+ the die 0.65 × 3.5 × 0.93 = 2.1 → 8.75, + *Second Edge* on ≈ 80 % of Lion turns (7.0) = **≈ 15.8**, between the
Fighter (≈ 15) and the Barbarian (18–21), with no slot spent. At level 8 (1d8, STR +5): (7.25 + 2.7) × 1.8 =
**17.9**, under the T2 per-turn cap of 19. Keep.

**Lion damage reduction 2 → 3 → 4** (draft was 2 / 3 / 5). Value = 0.6 × reduction × attacks received a turn. At level 8 a
T2 hit is ≈ 11: reduction 5 cuts ≈ 45 %, as much as the Barbarian's resistance (≈ 50 %), always on and with no uses; 4
cuts ≈ 36 % (T3 hit ≈ 14: 29 %). 0.6 × 4 × 1.25 = 3 points ≈ 0.38A a Lion turn, beside the budget's 0.3A for
physical resistance. **Owner: 2 / 3 / 4.**

**Maiden penalty −1d4 → −1d6 → −1d8** on the Villain's attack rolls against anyone but the Lionheart: −12.5 % /
−17.5 % / −22.5 % to hit (−1d8 ≈ Disadvantage at p 0.65). Bane is 0.25A per enemy; it applies to about half of the
Villain's attacks and pushes the rest onto the Lionheart (which feeds Courage) → ≈ 0.15–0.25A a turn. Keep.

**Maiden AC.** Unarmoured 10 + DEX + STR: 13 at level 1 (STR 17, DEX 10), 14 at 4, 15 at 8; a STR 20 / DEX 14
build reaches 17, the Barbarian's 10 + DEX + CON. In light armour (studded leather 12 + DEX, +1 / +2 magic armour as the game goes) the
flat bonus that matches the unarmoured AC is **+1 / +1 / +2** at ranks 1 / 2 / 3. Unarmoured, the Lion falls to 10 + DEX:
the AC lost (≈ 3 × 0.08A) is close to the reduction gained (0.3A), so switching form trades defence, not wins it.

**The Garland II:** allies within 3 m get **+1 AC** while in the Maiden: 0.08A × ≈ 1.5 allies ≈ 0.12A a turn.

## 3. Spells

The Maiden's damage is **Strength modifier × slot level** (`StrengthModifier*N`, written into each `_N` variant by
`gen_upcast_variants.pl`; the Owner's idea, LH79): symbolic damage that grows like an upcast; her value is the
control. The cantrip *Grip* follows the class's cantrip steps (×1, ×2 at level 5, ×3 at level 10).

| Spell | Proposed | Arithmetic | R |
|---|---|---|---|
| ***Lion's Claw*** (cantrip) | Weapon attack, shove 1.5 m on a hit | T2: 6.65 = 0.83A; *Second Edge* may follow | ≈ 0.85 |
| ***Maiden's Grip*** (cantrip) | STR save; on a failure STR × 1 / 2 / 3 Bludgeoning and movement 0 | T2 (×2 = 8): 0.6 × 8 × 0.93 = 4.5 + root 0.6 × 0.3A = 1.4 → 5.9 = 0.74A. T3 (×3 = 15): 9.1 + 2.1 = 11.2 = 1.0A | ≈ 0.75–1.0 |
| ***Lion's Pounce*** (1, Bonus Action) | Leap 9 m, no opportunity attacks; **+2d6** on the next weapon hit; +1d6 per slot level above 1 | T1: 0.65 × 7 × 0.93 = 4.2 + the leap (≈ 0.6A over a fight, worth more on turn 1) 2.4 + no opportunity attacks 0.4 = 7.0 vs S(1) + 0.6A = 10.4. Thunderous Smite's dice; the leap carries it | ≈ 0.7 |
| ***Maiden's Shelter*** (1, Bonus Action) | 9 m movement; an adjacent ally thrown back 5 m (+1.5 m per slot level above 1) | Situational: ≈ 1.1A when it saves an ally from the Villain, near nothing otherwise | situational |
| ***Lion's Rend*** (1) | Weapon + **2d8**, +1d8 per slot level above 1; **2 Courage:** Bleeding 2 turns | T1: 6.0 + 0.65 × 9 × 0.93 = 5.4 → 11.4 vs A + S(1) = 12 (Divine Smite's dice). Bleeding: 2 × 2 × 0.8 + Disadvantage on CON saves ≈ 3.5 for 2 Courage | 0.95 |
| ***Maiden's Throw*** (1) | STR × slot level Bludgeoning, STR save half; on a failure thrown 4.5 m (+1.5 m per slot level) and Prone; **a creature where it lands** makes the save too; **2 Courage:** +3 m and +2d4 fall damage | T1 slot 1: 3 × 0.93 × 0.775 = 2.2 + Prone 0.55 × 1.6 = 0.9, × 1.3 for a second creature ≈ 30 % of the time = 4.0 + hazards (chasms, surfaces) ≈ 1 = **5.0** vs 12. At slot 6 (level 11, ×6 = 30): 30 × 0.93 × 0.825 × 1.3 + 3.4 + 2 ≈ 35 vs 43 | 0.4 (slot 1) – 0.8 (slot 6); situational |
| ***Lion's Roar*** (3) | Radius **6 m**, WIS save; **2d4** Thunder (half on a success); Frightened **2 turns** on a failure (+1 turn per slot level above 3) | T2, ≈ 2.5 enemies: damage 2.5 × 5 × 0.8 = 10 + Frightened 2.5 × 0.6 × 0.6A × 2.5 × 8 = 18 → 28 vs A + S(3) = 28 | 1.0 |
| ***Maiden's Seal*** (3) | **STR save**; STR × slot level Bludgeoning (half on a success); on a failure Silenced, Concentration broken, no reaction for **2 turns** (+1 per slot level above 3) | T2 at slot 3 (×3 = 12) against a caster (fails STR ≈ 0.7): 12 × 0.93 × 0.85 = 9.5 + 0.7 × (Silence 0.8A + reaction 0.1A) × 2.5 + broken Concentration 0.7 × 1.5A × 0.7 → 18.5 = 28 vs 28 | 1.0 |
| ***Strangle the Lion*** (3, once per combat) | The Villain only, **no save**: Restrained **2 turns**; **2d8 + 1d8 per Courage spent** Bludgeoning (+1d8 per slot level above 3); *Second Edge* free that turn | Restrained = vanilla RESTRAINED (Advantage against it, Disadvantage on its attacks, no movement) ≈ 1A a turn, × 2.5 for 2 turns × 0.83 for a boss = 16.6. Courage 2.5: 4.5d8 = 20.3 × 0.93 = 18.8. Free *Second Edge*: saves 1 Courage ≈ 4. Total 39.4 vs A + S(3) + 2.5 Courage × 0.5A = 38. Level 12, Courage 7: 9d8 = 37.7 + 22.8 + 5.5 = 66 vs 31 + 38.5 = 69.5 | 1.04 · 0.95 at level 12 |
| ***Lion's Fang*** (5) | Weapon + **8d8**, +1d8 at slot 6; Bleeding → Gaping Wound 2 turns; **3 Courage:** Hamstring 2 turns | T3: 7.8 + 0.70 × 36 × 0.93 = 23.4 → 31.2 + Gaping Wound (2 per hit × ≈ 2 hits × 2 turns × 0.8 × P(Bleeding) 0.5 = 3.2) = 34.4 vs A + S(5) = 39. Hamstring ≈ 0.4A for 3 Courage: light (Courage overflows at T3) | 0.88 |
| ***Maiden's Palm*** (5) | **STR save**, each enemy of the Lionheart's choice within 1.5 m; Disarmed **2 turns** on a failure (+1 at slot 6; **3 Courage:** +2 turns); the main target takes STR × slot level Bludgeoning (half on a success) | T3 at slot 5 (×5 = 25): 25 × 0.93 × 0.825 = 19.2 + Disarmed (a weapon-using Villain loses about half its damage ≈ 1A a turn, × 2.5, × 0.7 weapon users, × 0.65) 12.5; ≈ 1.6 targets: + 0.6 × 12.5 = 7.5 → 39 vs 39. With the damage on every target it would be 51 (R 1.3) — so only the main target | 1.0 |
| ***Lion's Judgement*** (6, Long Rest, Unique) | 5 Courage; weapon attack **with Advantage**; on a hit, below **25 %** HP **and below 60 HP** → dies; otherwise weapon + **12d8 Radiant** | Damage branch: 0.91 × (12 + 54) = 60. Execute branch ≈ the same (the remaining HP plus its denied turn). + Maiden and 12 m ≈ 3 → ≈ 62 vs A + S(6) + 5 Courage × 0.5A = 70.5. The cap of 60 = a 240-HP enemy at 25 %: normal enemies die at 25 %, a 400-HP boss only from 15 % (59 HP). Capstone ceiling (once per Long Rest, T3) 86 | 0.88 |
| ***Infinity*** (Aspect card) | 2 turns, both forms | The other form's effects ≈ 0.5A × 2 turns, for a free Bonus Action once per combat | in range |

**Upcast (LH78).** One die a slot level on the Lion's side, and on the Maiden's side more control and one more × of
Strength. Like every Arcana card, a card cast above its level is worth less than a card of that level: *Rend* at
slot 3 (level 5) = 6.65 + 4d8 × 0.605 = 10.9 + 3.5 = 21 vs 28 (R 0.75), at slot 6 R 0.74. Kingmaker's *Dethrone*
upcasts the same way. Native cards (Strangle, Roar / Seal, Fang / Palm) carry the higher levels.

## 4. Passives

| Passive | Value | Verdict |
|---|---|---|
| *Second Edge* (level 5) | Extra Attack (0.9 × the attack) on ≈ 80 % of Lion turns from turn 2, 1 Courage each | ≈ 0.85A a Lion turn; below the Fighter's free Extra Attack on Maiden turns and turn 1 — earned, as LH30 wanted |
| *The Garland I* (level 2) | Unbowed ≈ 0.05A; *Turn the Blow* (reaction, shove 1.5 m) ≈ 0.2A for a reaction (0.3A) | minor, fine |
| *The Garland II* (level 7) | Reduction against spells (+≈ 40 % of the reduction's value) and +1 AC to allies | minor, fine |
| *The Ordeal* (level 9) | Courage to the cap when an ally drops (≈ once in two fights) ≈ 2–3 points ≈ 1.25A | minor, fine |

## 5. Aspect Awakening — `FEAT_Lionheart_AspectAwakening`

Goals **3 / 5 / 8** Courage spent, the same figures as the Kingmaker (SP74):
- Tier I = 3 → level 3: only the card prices (2 each) spend, so the second price, turn **3–4**. At level 5 and later, with
  *Second Edge*, turn 2–3.
- Tier II = 5 → level 7: ≈ 1.5 spent a round (*Second Edge*, *Strangle*'s whole spend, a price) → turn **4**.
- Tier III = 8 → level 12: ≈ 2.2 spent a round (cap 7, two Villains) → turn **4**.

**A lone boss** needs no rule (the Kingmaker needed one): it attacks more often, all of it on the party, and feeds
the threat gain faster. **Holding Courage for *Strangle*** delays Tier I by about one turn; spending it on the way speeds it up —
the tension DESIGN §8.1 wants.

**Tier III, *The Twelfth Labour*** (⚠️ in the stub): rise once per combat at full HP and full Courage. A rise ≈ revive
in combat (3A = 33) + Courage 7 (≈ 38) ≈ 70, but it needs Tier III (turn ≈ 4, so only in long fights), lethal damage
and a Villain standing: ≈ 0.3 of fights × 0.5 long enough ≈ 0.15 × 70 × 4 ≈ 42 a day ≈ **8 % of D**, under a
capstone (20 %). ✓, to watch in playtest.

## 6. Totals

Per turn at T2, counted as the Kingmaker report counts (action + the subclass's own features; the class's slot pool on
top): Lion turns (≈ 60 %) ≈ 1.97A (weapon 0.83A + die 0.26A + *Second Edge* 0.88A); Maiden turns (≈ 40 %) ≈ 0.95A (*Grip*
0.74A or a card at R ≈ 1, + the penalty); reduction ≈ 0.17A; card prices ≈ 0.1A → **≈ 1.9A against 2.4A (≈ 80 %)**
before the cards, **≈ 95–105 %** with one card at R ≈ 1 every other turn. **T1 ≈ 80 %** (no *Second Edge* yet; a weak start, like the Kingmaker's 88 %). **T3 ≈ 85 %**
before the capstone and Tier III, **≈ 95 %** with them (*Lion's Judgement* ≈ 0.35A a turn over the day, two Villains
≈ +0.2A). Lean weak, the budget's safe side. To confirm in playtest.

## 7. Technical notes for the build

- `StrengthModifier*N`: the vanilla expression parser multiplies (`1d4*SpellPowerLevel`); a modifier times a
  literal has no vanilla example — test. Fallback: `StrengthModifier+StrengthModifier+…`. Wrap in `max(1,…)` like
  vanilla `max(1,StrengthModifier)`, so a low-Strength build never deals 0 or less.
- `HasHPLessThan(60)` is a literal (Power Word Kill uses `HasHPLessThan(101)`).
- Bleeding, Gaping Wound, Hamstring: vanilla statuses with their vanilla 2-turn durations (`ApplyStatus(BLEEDING,100,2)` 28× in vanilla).
- Disarmed for 2 turns: vanilla `DisarmWeapon()` drops the weapon; how a duration keeps it from being picked up is
  a T2 check for the build.

## 8. Design changes the numbers asked for (Owner, 2026-12-07)

| # | Change | Why |
|---|---|---|
| LH79 | **The Maiden deals a little damage: Strength modifier × slot level** (Bludgeoning; *Grip* ×1 / ×2 / ×3 by the cantrip steps); *Lion's Roar* deals 2d4 Thunder | Pure control put the Maiden's sides at R 0.3–0.6: "which hand?" would always answer the Lion. The Owner wanted small, symbolic damage (d4 first, then this formula); by slot used, not by character level, or a slot-1 card at level 11 would deal ×6 (R 1.85) |
| LH80 | **Crowd control on *Throw* and *Palm*:** the thrown enemy lands on another creature (both save, take the damage, fall Prone); *Palm* reaches each enemy of choice within 1.5 m (only the main target takes the damage) | The Maiden's focus is control of the group (Owner); one target left them at R 0.68 and 0.57 |
| LH81 | ***Strangle the Lion* has no saving throw**; Restrained 2 turns | Already paid by a slot, ≥ 2 Courage, once per combat, the Villain only |
| LH82 | ***Seal* and *Palm* use Strength saves** | Same as *Grip* and *Throw*; vanilla Disarming Attack; casters are weak in Strength, so *Seal* lands where it matters |
| LH83 | **Lion reduction 2 / 3 / 4** (not 5 at level 8) | 5 would equal the Barbarian's resistance with no uses |

Also from the arithmetic (no design change): *Seal* and *Roar* last **2 turns**; the light-armour bonus **+1 / +1 / +2**;
*The Garland II* **+1 AC**; *Lion's Judgement* attacks **with Advantage**, cap **60 HP**, **12d8 Radiant**.

## 9. How to check (playtest)

| Number | Fight | Metric | Wrong if |
|---|---|---|---|
| Courage gain, reach 3 m | Normal fight, level 3 and 5 | Courage at the start of turn 2; turn of the first price | Fewer than 1 on turn 2, or the approach gain never fires next to a Large Villain |
| Lion die, *Second Edge* | Normal fight, level 5 and 8 | Lionheart's damage share vs a Fighter in the same party | Above the Barbarian (≈ 21 a turn at T2) or below 12 |
| Reduction 2 / 3 / 4 | Melee-heavy fight, level 8 | Damage taken in the Lion vs the Maiden | The Lion takes less than half of what the Maiden takes |
| Maiden damage (STR × slot) | Any | Maiden sides chosen | Never chosen outside chasm fights, or chosen over the Lion every turn |
| *Throw* landing, *Palm* group | Fight with 3+ melee enemies | Creatures Prone / Disarmed per cast | More than 3 a cast routinely |
| *Strangle the Lion* | Boss fight, level 5 and 12 | Damage + Restrained turns | More than a quarter of the boss's HP alone |
| *Lion's Judgement* | Boss, level 11 | Turn the boss becomes executable | Executable above 15 % of a 400-HP boss |
| Awakening 3 / 5 / 8 | Normal fight levels 3, 7, 12; lone boss level 5 | Turn of each tier | Later than turn 5, or earlier than turn 2 |
| *The Twelfth Labour* | Long boss fight, level 12 | Times it saves the Lionheart a day | Every fight |
