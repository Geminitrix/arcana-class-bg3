---
id: QA_ARC-0009
title: Playtest — The Lionheart — new subclass (levels 1–12)
type: playtest
subclass: lionheart
build: ARC-0009
status: ready
owner: QA Lead
sources: [TC_ARC-0009]
created: 2026-10-17
---

# QA_ARC-0009 · The Lionheart — new subclass (levels 1–12)

**Goal:** play every test, level by level, and mark it on Arcana Test Guides (https://claude.ai/artifact/3us5sESX9EbPDksY6H7W1E);
results come back here at `/sync-test-guides`. **Intent:** ARC-0009 is proven in the game, or each failure becomes a fix (bug) or
a decision (design feedback, OR-1). One file per ARC (OR-4): merged on 2026-10-17 from TC_ARC-0009. Built from
`SPEC_ARC-0009` (probes P1–P21 are marked in the Rule line) and the numbers of `25` (balance pass 2026-12-07).

## Before you start

- The Lionheart's Stats, lists, progression and goals are in the game (`[fechado] ARC-0009`), the Toolkit project was
  reloaded before anything was saved there, and the Story compiled with `0 error(s), 0 warning(s)` (Claude reads
  `Story/log.txt`).
- A new character: Arcana, subclass Lionheart, preset *Heart and Hand* (STR 15, Strength modifier +2). Carry a
  Shortsword (starting gear), a Glaive and one piece of light armour; start each level unarmoured unless the test says
  otherwise.
- "The Villain" is the enemy with the *Villain* status over its head; "Courage N" is the *Courage* status on the
  Lionheart. Read damage and rolls in the combat log.
- The reference fight: one big enemy (an ogre, or any enemy clearly above the rest in maximum HP), two or three small
  ones, and one ally of yours. Tier II tests need two big enemies.

## Level 1 — Stand Before the Beast, Drawing Steel, Claw / Grip, Pounce / Shelter, Rend / Throw

**Setup:** the Lionheart at level 1 with one ally, in the reference fight.

### L1.1 · The enemy with the highest maximum HP becomes the Villain on your first turn
- **Rule:** LH §4.2 (choice)
- **Steps:** Start the reference fight; wait for the Lionheart's first turn.
- **Expected:** the ogre gets *Villain* at the start of that turn; no other enemy has it.
- **Fails if:** no enemy, or a smaller one, gets *Villain*.
- **Result:** pass

### L1.2 · A summon is never the Villain
- **Rule:** LH §4.2 (summons never count)
- **Steps:** A fight where an enemy summons a creature with more maximum HP than the others (or an ally's summon turns hostile); end a few turns.
- **Expected:** *Villain* stays on a non-summoned enemy.
- **Fails if:** a summon gets *Villain*.
- **Result:** pass

### L1.3 · When the Villain dies, the next enemy by maximum HP becomes the Villain
- **Rule:** LH §4.2 (*One Labour at a Time*)
- **Steps:** Kill the ogre.
- **Expected:** the enemy with the next highest maximum HP gets *Villain* at once.
- **Fails if:** no one gets it, or it waits for the next turn.
- **Result:** pass

### L1.4 · A new Villain halves Courage, rounding down
- **Rule:** LH §4.2, `FEAT_Lionheart_Courage` villain_change
- **Steps:** Reach Courage 3; kill the Villain (no card that spends Courage).
- **Expected:** Courage 1 after the new Villain is chosen.
- **Fails if:** Courage stays 3, drops to 0, or rounds up to 2.
- **Result:** pass

### L1.5 · A reinforcement doesn't take the title from a living Villain
- **Rule:** LH §4.2
- **Steps:** A fight where a bigger enemy joins after the start (or summon one with a mod/debug tool as an enemy); keep the Villain alive.
- **Expected:** *Villain* stays on the first Villain.
- **Fails if:** the newcomer takes *Villain* while the first one lives.
- **Result:** pass

### L1.6 · Ending your turn next to the Villain gives 1 Courage
- **Rule:** LH §4.3 approach gain
- **Steps:** Walk next to the Villain; end the turn.
- **Expected:** Courage goes up by 1 at the end of the turn.
- **Fails if:** Courage doesn't change.
- **Result:** pass

### L1.7 · Ending your turn 3 m from the Villain with a Glaive gives 1 Courage
- **Rule:** LH §4.3, reach 3 m (centre to centre)
- **Steps:** Equip the Glaive; end the turn at the Glaive's reach from the Villain, not adjacent.
- **Expected:** +1 Courage.
- **Fails if:** nothing is gained.
- **Result:** pass

### L1.8 · Ending your turn one step beyond reach gives nothing
- **Rule:** LH §4.3, reach 3 m
- **Steps:** End the turn about 4 m from the Villain.
- **Expected:** Courage doesn't change.
- **Fails if:** Courage goes up.
- **Result:** pass

### L1.9 · The Villain missing you gives 1 Courage
- **Rule:** LH §4.3 threat gain · SPEC P1
- **Steps:** Let the Villain attack the Lionheart until one attack misses.
- **Expected:** +1 Courage on the miss.
- **Fails if:** a miss gives nothing.
- **Plan B:** SPEC P1 (Osiris on hits; misses go to the Owner).
- **Result:** pass

### L1.10 · The Villain hitting you gives 1 Courage
- **Rule:** LH §4.3 threat gain
- **Steps:** Let the Villain hit the Lionheart.
- **Expected:** +1 Courage per attack roll that hits.
- **Fails if:** a hit gives nothing or gives 2.
- **Result:** pass

### L1.11 · A saving-throw area from the Villain: record whether it gives Courage
- **Rule:** LH §4.5 (decide from the result)
- **Steps:** A Villain with an area spell or breath that uses a saving throw; catch the Lionheart in it.
- **Expected:** note whether Courage goes up; the design expects it doesn't.
- **Fails if:** — (observe; the Owner decides)
- **Kind:** observe
- **Result:** skipped

### L1.12 · A gain at the cap is lost
- **Rule:** LH §4.3 cap 3
- **Steps:** Reach Courage 3; end the turn next to the Villain.
- **Expected:** Courage stays 3.
- **Fails if:** Courage shows 4 or a later spend acts as if it had more than 3.
- **Result:** pass

### L1.13 · Courage is 0 at the start of a fight and gone after it
- **Rule:** LH §4.3 reset
- **Steps:** End a fight with Courage 2; start another.
- **Expected:** no *Courage* status between fights; the new fight starts at 0.
- **Fails if:** Courage carries over.
- **Result:** pass

### L1.14 · The fight starts in the Maiden
- **Rule:** LH §5.1, `LIONHEART_MAIDEN`
- **Steps:** Start a fight.
- **Expected:** the Lionheart has *Maiden* from the first moment of the fight.
- **Fails if:** no form, or the Lion.
- **Result:** pass

### L1.15 · A basic weapon attack puts you in the Lion
- **Rule:** LH §5.2 *Drawing Steel*
- **Steps:** In the Maiden, make a basic Shortsword attack.
- **Expected:** *Lion* replaces *Maiden*.
- **Fails if:** the Maiden stays, or both show.
- **Result:** pass

### L1.16 · An opportunity attack puts you in the Lion
- **Rule:** LH §5.2
- **Steps:** In the Maiden, let an enemy walk out of the Lionheart's reach.
- **Expected:** after the opportunity attack the Lionheart is in the Lion.
- **Fails if:** the Maiden stays.
- **Result:** pass

### L1.17 · A Maiden side never draws steel
- **Rule:** LH §5.2
- **Steps:** In the Lion, play *Maiden's Grip*.
- **Expected:** the Lionheart enters the Maiden and stays in it.
- **Fails if:** the Lion stays or comes back.
- **Result:** pass

### L1.18 · In the Maiden the weapon is sheathed
- **Rule:** LH §5.2 · SPEC P5
- **Steps:** Enter the Maiden with the Shortsword equipped; watch two turns.
- **Expected:** the weapon is sheathed while still equipped.
- **Fails if:** — (cosmetic; note what is seen)
- **Kind:** observe
- **Result:** pass

### L1.19 · The Lion's weapon hits on the Villain deal +1d4
- **Rule:** LH §5.1, `FEAT_Lionheart_Forms` lion_damage 1d4
- **Steps:** In the Lion, hit the Villain with a weapon attack.
- **Expected:** the log shows an extra 1d4 of the weapon's type.
- **Fails if:** no extra damage.
- **Result:** pass

### L1.20 · The Lion's bonus doesn't apply to other enemies
- **Rule:** LH §5.1
- **Steps:** In the Lion, hit a goblin.
- **Expected:** no extra 1d4.
- **Fails if:** the goblin takes the extra die.
- **Result:** pass

### L1.21 · In the Lion, a weapon hit on you is reduced by 2
- **Rule:** LH §5.1, lion_reduction 2 · SPEC P3
- **Steps:** In the Lion, take a weapon hit.
- **Expected:** the damage is 2 lower (the log shows the reduction).
- **Fails if:** no reduction.
- **Plan B:** SPEC P3.
- **Result:** pass

### L1.22 · In the Lion at level 1, a spell's damage is not reduced
- **Rule:** LH §5.1 (spells from *The Garland II*)
- **Steps:** In the Lion, take damage from an enemy spell or cantrip.
- **Expected:** full damage.
- **Fails if:** the spell is reduced.
- **Result:** pass

### L1.23 · In the Maiden, the Villain attacking an ally rolls −1d4
- **Rule:** LH §5.1, maiden_penalty 1d4
- **Steps:** In the Maiden, let the Villain attack the ally.
- **Expected:** the attack roll shows −1d4.
- **Fails if:** no penalty.
- **Result:** pass

### L1.24 · In the Maiden, the Villain attacking you rolls normally
- **Rule:** LH §5.1
- **Steps:** In the Maiden, let the Villain attack the Lionheart.
- **Expected:** no −1d4 on that roll.
- **Fails if:** the penalty applies to the Lionheart.
- **Result:** pass

### L1.25 · The penalty ends when you enter the Lion
- **Rule:** LH §5.1
- **Steps:** Enter the Lion; let the Villain attack the ally.
- **Expected:** no penalty.
- **Fails if:** the −1d4 is still there.
- **Result:** pass

### L1.26 · In the Maiden, unarmoured AC is 10 + Dexterity + Strength
- **Rule:** LH §5.1, maiden_ac_unarmoured · SPEC P4
- **Steps:** Unarmoured, enter the Maiden; read the AC.
- **Expected:** 12 with the preset (10 + 0 + 2).
- **Fails if:** another value.
- **Result:** pass

### L1.27 · In the Maiden, light armour gives its AC + 1
- **Rule:** LH §5.1, maiden_ac_light_armour 1 · SPEC P4
- **Steps:** Equip the light armour; enter the Maiden; read the AC.
- **Expected:** the armour's AC + 1, no Strength.
- **Fails if:** another value.
- **Plan B:** SPEC P4.
- **Result:** pass

### L1.28 · *Lion's Claw* shoves the target 1.5 m on a hit
- **Rule:** LH §6.1, claw_shove 1.5 m
- **Steps:** Play *Lion's Claw* on an enemy and hit.
- **Expected:** weapon damage and the target pushed 1.5 m away; the Lionheart in the Lion.
- **Fails if:** no push.
- **Result:** pass

### L1.29 · *Maiden's Grip* on a failed save: movement 0
- **Rule:** LH §6.1
- **Steps:** Play *Maiden's Grip* on an enemy until one fails the Strength save; watch its next turn.
- **Expected:** it can't move until the start of the Lionheart's next turn.
- **Fails if:** it moves.
- **Result:** pass

### L1.30 · *Maiden's Grip* on a failed save deals the Strength modifier
- **Rule:** LH79, grip_damage ×1 · SPEC P8
- **Steps:** Same as L1.29; read the damage.
- **Expected:** 2 Bludgeoning (Strength modifier +2 × 1).
- **Fails if:** another value, or the spell doesn't load (a parse error on `StrengthModifier*1`).
- **Plan B:** SPEC P8 (a sum instead of the product).
- **Result:** pass

### L1.31 · *Maiden's Grip* on a successful save does nothing
- **Rule:** LH §6.1 (damage only on a failure)
- **Steps:** Play *Maiden's Grip* until the target succeeds.
- **Expected:** no damage, normal movement.
- **Fails if:** any damage or effect.
- **Result:** pass

### L1.32 · *Lion's Pounce* leaps 9 m to an enemy without opportunity attacks
- **Rule:** LH §6.2, pounce_range 9 m
- **Steps:** From 8 m, with an enemy next to the Lionheart, *Pounce* to the Villain.
- **Expected:** the Lionheart lands by the Villain; the adjacent enemy gets no opportunity attack.
- **Fails if:** the leap fails or provokes.
- **Result:** pass

### L1.33 · After *Lion's Pounce*, the next weapon hit deals +1d6, once
- **Rule:** LH §6.2, pounce_damage 1d6 (LH87) · SPEC P9
- **Steps:** *Pounce*, then make two weapon attacks that turn (the second needs an extra action or skip it and attack next turn).
- **Expected:** the first hit deals +1d6; the second attack, and the next turn, deal none.
- **Fails if:** no bonus, or it applies twice.
- **Plan B:** SPEC P9.
- **Result:** pass

### L1.34 · *Pounce / Shelter* is once per turn
- **Rule:** LH §6.2
- **Steps:** Play *Lion's Pounce*; try to play it again the same turn.
- **Expected:** not available.
- **Fails if:** a second Pounce works.
- **Result:** pass

### L1.35 · *Maiden's Shelter* pulls an ally behind you and gives you 9 m
- **Rule:** LH §6.2, shelter_pull 5 m, shelter_movement 9 m (LH92, LH94) · SPEC P18
- **Steps:** Play *Maiden's Shelter* on an adjacent ally; read the card's text first.
- **Expected:** the text says *pull*; the ally ends behind the Lionheart, not Prone, no damage; the Lionheart shows *Maiden's Shelter* (the status) and can move 9 m more this turn.
- **Fails if:** the ally is pushed away instead, falls Prone or takes damage; no movement is gained; or the text still says *push*.
- **Result:** note — Replay: the text says pull (the Owner's negative Force kept), applied 2026-12-09 (ARC-0042, LH94). Before: pass

### L1.36 · *Lion's Rend* with 1 Courage: no Bleeding, nothing spent
- **Rule:** LH §4.3 prices, `SPL_Lionheart_RendThrow`
- **Steps:** At Courage 1, hit the Villain with *Lion's Rend*.
- **Expected:** weapon damage + 1d8, no Bleeding, Courage still 1.
- **Fails if:** Bleeding, or Courage drops.
- **Result:** pass

### L1.37 · *Lion's Rend* with 2 Courage: Bleeding for 2 turns and Courage 0
- **Rule:** LH §6.3, rend_bleeding · SPEC P2
- **Steps:** At Courage 2, hit with *Lion's Rend*.
- **Expected:** weapon damage + 1d8, *Bleeding* for 2 turns, Courage 0.
- **Fails if:** no Bleeding (the rider read Courage after the spend) or Courage isn't spent.
- **Plan B:** SPEC P2.
- **Result:** pass

### L1.38 · *Lion's Rend* that misses still spends its price
- **Rule:** LH §4.4 (the spend comes before the effects)
- **Steps:** At Courage 2, play *Lion's Rend* until it misses.
- **Expected:** Courage 0, no Bleeding.
- **Fails if:** Courage stays 2.
- **Result:** pass

### L1.39 · *Maiden's Throw* on a failure: thrown 4.5 m, Prone, 2 damage
- **Rule:** LH §6.3, throw_distance 4.5 m, throw_damage ×1
- **Steps:** Play *Maiden's Throw* on a goblin until it fails the Strength save.
- **Expected:** 2 Bludgeoning, thrown about 4.5 m away from the Lionheart, *Prone*.
- **Fails if:** no throw, no Prone, or another damage.
- **Result:** pass

### L1.40 · *Maiden's Throw* on a success: half damage, no throw
- **Rule:** LH §6.3
- **Steps:** Same, until the target succeeds.
- **Expected:** 1 Bludgeoning; it stays in place, not Prone.
- **Fails if:** it is thrown or knocked Prone.
- **Result:** pass

### L1.41 · *Maiden's Throw* can't target a Huge creature
- **Rule:** LH §6.3 (up to Large)
- **Steps:** Try *Maiden's Throw* on a Huge enemy.
- **Expected:** the target is not valid.
- **Fails if:** it can be targeted.
- **Result:** skipped

### L1.42 · A thrown enemy landing on another knocks it Prone on a failed save
- **Rule:** LH80, throw_landing · SPEC P10 (the landing spells restored, ARC-0042)
- **Steps:** Throw a goblin toward a second goblin standing about 4.5 m behind it, until the throw lands on or next to it.
- **Expected:** the second goblin makes a Strength save; on a failure it takes 2 Bludgeoning and is *Prone*.
- **Fails if:** the second goblin is untouched.
- **Plan B:** SPEC P10 (the landing rule goes to the Owner).
- **Result:** pass

### L1.43 · *Maiden's Throw* with 2 Courage throws 3 m farther and deals +2d4
- **Rule:** LH §6.3, throw_courage 3 m, 2d4
- **Steps:** At Courage 2, *Maiden's Throw* until it fails.
- **Expected:** about 7.5 m, +2d4 Bludgeoning, Courage 0.
- **Fails if:** the same distance as without Courage, or no extra damage.
- **Result:** pass

### L1.44 · Every card side puts you in its form; *Lion's Pounce* enters the Lion
- **Rule:** LH §5.2 ("Playing a card's side puts the Lionheart in that side's form") · LH92 (ARC-0041 G2)
- **Steps:** In the Maiden, play *Lion's Pounce* on an enemy and attack nothing. Next turn, play *Maiden's Shelter*. Then play *Lion's Claw* and *Maiden's Grip*, and check the form after each.
- **Expected:** after *Pounce* the Lionheart is in the Lion (the Maiden is gone); after *Shelter*, the Maiden; after *Claw*, the Lion; after *Grip*, the Maiden.
- **Fails if:** any side leaves the Lionheart in the other form.
- **Result:** pass

### L1.45 · *One Beast*: an enemy that isn't the Villain takes half damage
- **Rule:** LH §7.6, LH94, damage_factor 0.5 · SPEC P22
- **Steps:** In a fight with a Villain and another enemy, hit the other enemy with *Lion's Claw*; read the combat log.
- **Expected:** the damage is halved (the log shows the reduction).
- **Fails if:** full damage.
- **Plan B:** SPEC P22 (swap `context.Source` and `context.Target` in `LIONHEART_ONE_BEAST`).
- **Result:** —

### L1.46 · *One Beast*: the Villain takes full damage
- **Rule:** LH §7.6, LH94 · SPEC P22
- **Steps:** Same fight; hit the Villain with *Lion's Claw*.
- **Expected:** full damage.
- **Fails if:** halved.
- **Plan B:** SPEC P22.
- **Result:** —

### L1.47 · *One Beast*: an ally hit by the Lionheart takes half damage
- **Rule:** LH §7.6, LH94 (enemies, allies and neutrals)
- **Steps:** Attack an ally within 18 m with a weapon (force the attack).
- **Expected:** the damage is halved; an ally's damage to the same target is not.
- **Fails if:** full damage, or another character's damage is halved too.
- **Result:** —

### L1.48 · *One Beast* shows among your passives
- **Rule:** LH §7.6, LH94
- **Steps:** Open the character sheet at level 1 (a new Lionheart and a multiclass into it).
- **Expected:** *One Beast* listed with its text, next to *Stand Before the Beast* and *Drawing Steel*.
- **Fails if:** missing in either.
- **Result:** —

## Level 2 — The Garland I

**Setup:** the same Lionheart at level 2, in the reference fight.

### L2.1 · *Unbowed*: in the Lion you can't be knocked Prone
- **Rule:** LH §7.3 *The Garland I*
- **Steps:** In the Lion, let an enemy try to trip or knock the Lionheart Prone (or Grease / a Prone effect).
- **Expected:** the Lionheart is not Prone.
- **Fails if:** Prone lands.
- **Result:** pass

### L2.2 · *Unbowed*: in the Lion you can't be shoved
- **Rule:** LH §7.3 · SPEC P7
- **Steps:** In the Lion, let an enemy (or the ally) shove the Lionheart.
- **Expected:** the shove has no effect.
- **Fails if:** the Lionheart moves.
- **Plan B:** SPEC P7 (Prone immunity only).
- **Result:** pass

### L2.3 · *Unbowed* doesn't apply in the Maiden
- **Rule:** LH §7.3
- **Steps:** In the Maiden, have the ally shove the Lionheart.
- **Expected:** the Lionheart is pushed.
- **Fails if:** the shove fails because of *Unbowed*.
- **Result:** pass

### L2.4 · *Turn the Blow*: an enemy next to you that attacks an ally is shoved 1.5 m
- **Rule:** LH §7.3, turn_the_blow_shove 1.5 m, LH93 · SPEC P19
- **Steps:** In the Maiden, stand next to an enemy that attacks the ally; take the reaction.
- **Expected:** after its attack resolves, the Lionheart pushes the enemy 1.5 m (the Lionheart casts it, not the ally).
- **Fails if:** no reaction offered, no push, or the ally does the push.
- **Result:** pass — Funcionou.

### L2.5 · *Turn the Blow* doesn't change the attack
- **Rule:** LH §7.3 (it doesn't interrupt the attack)
- **Steps:** Same as L2.4.
- **Expected:** the attack's roll and damage are unchanged.
- **Fails if:** the attack is cancelled or its roll changes.
- **Result:** pass

### L2.6 · *Turn the Blow* is not offered in the Lion
- **Rule:** LH §7.3 (a Maiden rule)
- **Steps:** In the Lion, same situation.
- **Expected:** no reaction prompt.
- **Fails if:** it is offered.
- **Result:** pass

## Level 3 — The Nemean Lion, Infinity, and slot 2

**Setup:** the Lionheart at level 3; the reference fight; Woven Spell Slots of level 2 available.

### L3.1 · The Awakening counts Courage spent: 3 wake Tier I
- **Rule:** LH §8.1, goal_tier1 3
- **Steps:** Spend 2 Courage (*Rend* with 2), then gain and spend 2 more.
- **Expected:** the countdown shows 3 → 1 → Tier I *The Nemean Lion* awakens when the third point is spent.
- **Fails if:** it doesn't awaken, or awakens before 3.
- **Result:** pass

### L3.2 · *Wear the Hide*: at Tier I a dead Villain doesn't halve Courage
- **Rule:** LH §8.2, LH93
- **Steps:** At Tier I (the Tier I card *Infinity* came) with Courage 3, kill the Villain with an attack that spends no Courage: *Lion's Claw* or a plain weapon attack (*Lion's Rend* pays 2).
- **Expected:** Courage stays 3 with the new Villain.
- **Fails if:** Courage halves.
- **Result:** note — Replay: the Villain goal loses a dying Villain on Dying (it fired LeftCombat first, so the loss was "LEFT"), applied 2026-12-09 (ARC-0042, LH94). Compile the Story first. Before: FAIL, Não funcionou...

### L3.3 · *Wear the Hide*: resistance to all damage for 1 turn
- **Rule:** LH §8.2, wear_the_hide 1 turn
- **Steps:** Same as L3.2; take damage before the Lionheart's next turn.
- **Expected:** the damage is halved; the status ends at the next turn.
- **Fails if:** no resistance, or it lasts longer.
- **Result:** note — Replay: the Villain goal loses a dying Villain on Dying (it fired LeftCombat first, so the loss was "LEFT"), applied 2026-12-09 (ARC-0042, LH94). Compile the Story first. Before: FAIL, Não funcionou, matei o Vilão e nao ganhei o status Wear the Hide. Pode ter alguma coisa a ver na ordem dos goals nos Stories, ou o status que não estou recebendo.

### L3.4 · At Tier I a Villain that stops being an enemy still halves Courage
- **Rule:** LH §8.2, §4.5
- **Steps:** At Tier I with Courage 3, have the ally charm the Villain (Charm Person, Command or similar that makes it non-hostile).
- **Expected:** a new Villain; Courage 1.
- **Fails if:** Courage stays 3.
- **Result:** skipped

### L3.5 · Tier I creates *Infinity*, once per combat
- **Rule:** LH §6.9
- **Steps:** Awaken Tier I; cast *Infinity* (Bonus Action); try again.
- **Expected:** it appears at Tier I, costs no slot, and can't be cast twice in the fight.
- **Fails if:** it doesn't appear, costs a slot, or casts twice.
- **Result:** pass

### L3.6 · Under *Infinity* a weapon attack doesn't end the Maiden
- **Rule:** LH §6.9
- **Steps:** In the Maiden, cast *Infinity*; make a weapon attack.
- **Expected:** both *Lion* and *Maiden* show.
- **Fails if:** the Maiden goes.
- **Result:** pass

### L3.7 · Under *Infinity* both forms' effects apply
- **Rule:** LH §6.9, infinity 2 turns
- **Steps:** Under *Infinity*, hit the Villain with a weapon; then let the Villain attack the ally.
- **Expected:** +1d4 on the hit and −1d4 on the Villain's attack.
- **Fails if:** either is missing.
- **Result:** pass

### L3.8 · *Infinity* ends after 2 turns, leaving one form
- **Rule:** LH §6.9
- **Steps:** Play two turns under *Infinity*.
- **Expected:** at its end the Lionheart is in one form only (the last one entered).
- **Fails if:** both stay, or none.
- **Result:** pass

### L3.9 · *Lion's Pounce* at slot 2: +2d6
- **Rule:** LH78, pounce_damage +1d6 per slot
- **Steps:** Cast *Pounce / Shelter* with a level-2 slot; *Lion's Pounce*, then hit.
- **Expected:** +2d6 on the hit.
- **Fails if:** +1d6 or +3d6.
- **Result:** pass

### L3.10 · *Maiden's Shelter* at slot 2 throws the ally 6.5 m
- **Rule:** LH78, shelter_throw +1.5 m per slot
- **Steps:** Cast with a level-2 slot; *Maiden's Shelter*.
- **Expected:** about 6.5 m.
- **Fails if:** 5 m.
- **Result:** pass

### L3.11 · *Lion's Rend* at slot 2: +2d8
- **Rule:** LH78, rend_damage +1d8 per slot
- **Steps:** Cast *Rend / Throw* with a level-2 slot; hit with *Lion's Rend*.
- **Expected:** weapon damage + 2d8.
- **Fails if:** + 1d8 or + 3d8.
- **Result:** pass

### L3.12 · *Maiden's Throw* at slot 2: 6 m and twice the Strength modifier
- **Rule:** LH78, LH79
- **Steps:** Cast with a level-2 slot; *Maiden's Throw* until it fails.
- **Expected:** about 6 m; 4 Bludgeoning (+2 × 2).
- **Fails if:** 4.5 m, or 2 damage.
- **Result:** pass

### L3.13 · Every paid *Rend* counts 2 towards the Awakening
- **Rule:** LH §8.1 · SPEC P17 (ARC-0040 F6)
- **Steps:** At level 3, with 2 Courage, hit with *Lion's Rend* (it pays 2); watch the *Awakening Progress* status. Gain 2 more and pay again.
- **Expected:** the countdown drops by 2 at each paid *Rend*: 3 → 1 → Tier I awakens (the *8 - Strength: Awakened I* status).
- **Fails if:** the countdown doesn't move, or moves by 1.
- **Result:** pass

## Level 4 — the forms, rank 2

**Setup:** the Lionheart at level 4 (feat taken), the reference fight.

### L4.1 · The Lion's bonus on the Villain is 1d6
- **Rule:** LH §5.1, lion_damage 4: 1d6
- **Steps:** In the Lion, hit the Villain.
- **Expected:** +1d6.
- **Fails if:** still 1d4.
- **Result:** pass

### L4.2 · The Lion reduces weapon and thrown hits by 3
- **Rule:** lion_reduction 4: 3, LH93 · SPEC P20
- **Steps:** In the Lion, take a weapon hit, then a hit from a thrown weapon or object.
- **Expected:** both reduced by 3.
- **Fails if:** by 2, or the throw isn't reduced.
- **Result:** pass

### L4.3 · The Maiden's penalty on the Villain is −1d6
- **Rule:** maiden_penalty 4: 1d6
- **Steps:** In the Maiden, the Villain attacks the ally.
- **Expected:** −1d6.
- **Fails if:** −1d4.
- **Result:** pass

### L4.4 · The Maiden's light-armour bonus stays +1
- **Rule:** maiden_ac_light_armour 4: 1
- **Steps:** Light armour on; enter the Maiden.
- **Expected:** the armour's AC + 1.
- **Fails if:** another value.
- **Result:** pass

## Level 5 — Second Edge, Strangle the Lion

**Setup:** the Lionheart at level 5; the reference fight.

### L5.1 · *Second Edge*: with 0 Courage no extra attack is offered
- **Rule:** LH §6.7
- **Steps:** At Courage 0, attack with a weapon using the Action.
- **Expected:** no extra attack.
- **Fails if:** an extra attack is offered.
- **Result:** pass

### L5.2 · *Second Edge*: with 1 Courage the extra attack is offered and using it spends 1
- **Rule:** LH §6.7, price_second_edge 1 · SPEC P11
- **Steps:** At Courage 1, attack with the Action; make the extra attack.
- **Expected:** the extra attack is offered; after it, Courage 0.
- **Fails if:** not offered, or nothing is spent.
- **Plan B:** SPEC P11.
- **Result:** pass

### L5.3 · *Second Edge* not used spends nothing
- **Rule:** LH §6.7 · SPEC P11
- **Steps:** At Courage 1, attack with the Action; end the turn without the extra attack.
- **Expected:** Courage still 1 (plus any approach gain).
- **Fails if:** Courage drops.
- **Result:** pass

### L5.4 · *Strangle the Lion* can't be cast with 1 Courage
- **Rule:** LH §6.5, strangle_minimum 2, LH93
- **Steps:** At Courage 1, try *Strangle the Lion* on the Villain; read its description.
- **Expected:** not castable: the button is greyed out, and the description says it needs at least 2 Courage.
- **Fails if:** it casts.
- **Result:** pass

### L5.5 · *Strangle the Lion* with 3 Courage: Restrained without a save and 5d8 Bludgeoning
- **Rule:** LH81, `SPL_Lionheart_StrangleTheLion` · SPEC P12
- **Steps:** At Courage 3, cast it (level-3 slot) on the Villain.
- **Expected:** *Restrained* for 2 turns with no saving throw; 2d8 + 3d8 Bludgeoning (5d8 in all).
- **Fails if:** a save is rolled, or the damage doesn't grow with Courage.
- **Plan B:** SPEC P12.
- **Result:** pass

### L5.6 · *Strangle the Lion* spends all Courage
- **Rule:** LH §6.5
- **Steps:** Same as L5.5.
- **Expected:** Courage 0 after the cast.
- **Fails if:** any Courage left.
- **Result:** pass

### L5.7 · After *Strangle the Lion*, *Second Edge* comes at once and costs nothing
- **Rule:** LH §6.5, LH93 · SPEC P21
- **Steps:** Cast *Strangle the Lion* on the Villain (as in L5.5); then look at the weapon attacks.
- **Expected:** a weapon attack is offered without spending an Action; making it spends no Courage (still 0); the Lionheart is in the Lion.
- **Fails if:** no attack offered, it costs an Action, or something is spent.
- **Result:** pass

### L5.8 · *Strangle the Lion* is once per combat
- **Rule:** LH §6.5
- **Steps:** Cast it; gain 2 Courage again; try again.
- **Expected:** not castable a second time in the fight.
- **Fails if:** it casts again.
- **Result:** pass

### L5.9 · *Strangle the Lion* targets only the Villain
- **Rule:** LH §6.5
- **Steps:** At Courage 2, try it on a goblin.
- **Expected:** not a valid target.
- **Fails if:** the goblin can be targeted.
- **Result:** pass

### L5.10 · *Maiden's Grip* deals twice the Strength modifier from level 5
- **Rule:** LH79, grip_damage 5: ×2, LH93
- **Steps:** *Maiden's Grip* until a failure; read its tooltip.
- **Expected:** 4 Bludgeoning (with +2); the description says the damage doubles at level 5 and triples at level 10, and the tooltip shows no damage number.
- **Fails if:** 2.
- **Result:** pass

## Level 6 — Roar / Seal

**Setup:** the Lionheart at level 6; the reference fight with the small enemies close.

### L6.1 · *Lion's Roar*: enemies within 6 m that fail take 2d4 Thunder and are Frightened 2 turns
- **Rule:** LH §6.4, roar_radius 6 m, roar_damage 2d4, roar_frightened 2
- **Steps:** Stand among the enemies; *Lion's Roar* (level-3 slot).
- **Expected:** each enemy within 6 m rolls Wisdom; on a failure 2d4 Thunder and *Frightened* for 2 turns.
- **Fails if:** another radius, no damage, or no Frightened.
- **Result:** pass

### L6.2 · *Lion's Roar*: a success takes half and isn't Frightened
- **Rule:** LH §6.4
- **Steps:** Same; read an enemy that succeeds.
- **Expected:** half the Thunder damage, no Frightened.
- **Fails if:** full damage or Frightened.
- **Result:** pass

### L6.3 · *Maiden's Seal*: a failure Silences, breaks Concentration and blocks the reaction for 2 turns
- **Rule:** LH §6.4, seal_duration 2
- **Steps:** *Maiden's Seal* (level-3 slot) on an enemy caster concentrating on a spell, until it fails.
- **Expected:** *Silenced*, its Concentration ends, no reaction, for 2 turns.
- **Fails if:** any of the three is missing.
- **Result:** pass

### L6.4 · *Maiden's Seal* deals three times the Strength modifier at slot 3
- **Rule:** LH79, seal_damage ×slot
- **Steps:** Same; read the damage on a failure and on a success.
- **Expected:** 6 Bludgeoning on a failure, 3 on a success.
- **Fails if:** other values.
- **Result:** pass

## Level 7 — The Hydra, The Garland II, cap 5

**Setup:** the Lionheart at level 7; a fight with **two** big enemies and some small ones.

### L7.1 · At Tier II there are two Villains
- **Rule:** LH §8.3 *Many Heads*, goal_tier2 5
- **Steps:** Spend 5 Courage in the fight.
- **Expected:** Tier II *The Hydra* awakens and the second-highest maximum HP enemy also gets *Villain*.
- **Fails if:** one Villain only.
- **Result:** pass

### L7.2 · Each head gives at most one gain per trigger per turn
- **Rule:** LH §8.3
- **Steps:** With two Villains, let one Villain attack the Lionheart twice in its turn.
- **Expected:** +1 from that Villain, not +2.
- **Fails if:** +2.
- **Result:** pass

### L7.3 · *The Garland II*: in the Lion, a spell's damage is reduced by 3
- **Rule:** LH §7.3, lion_reduction 4: 3 · SPEC P3
- **Steps:** In the Lion, take damage from an enemy spell.
- **Expected:** reduced by 3.
- **Fails if:** no reduction.
- **Plan B:** SPEC P3.
- **Result:** note — Replay: the spell reduction is a hidden status that comes and goes with the Lion (the passive's check read the attacker), applied 2026-12-09 (ARC-0042, LH94). Before: FAIL, O Lionheart estava com Lion e tomou o cantrip FireBolt e não reduziu o dano, depois tomou o WitchBolt e também não reduziu o dano.

### L7.4 · *The Garland II*: in the Maiden, allies within 3 m gain +1 AC
- **Rule:** LH §7.3, garland_ii_ally_ac 1
- **Steps:** In the Maiden, the ally within 3 m; read its AC; move it to 5 m.
- **Expected:** +1 AC within 3 m; none at 5 m.
- **Fails if:** no bonus, or the bonus at 5 m.
- **Result:** pass

### L7.5 · The Courage cap is 5
- **Rule:** cap 7: 5
- **Steps:** Gain Courage without spending.
- **Expected:** it stops at 5.
- **Fails if:** it stops at 3 or goes past 5.
- **Result:** pass

### L7.6 · *Strangle the Lion* at slot 4 deals one more die
- **Rule:** LH78
- **Steps:** At Courage 2, cast it with a level-4 slot.
- **Expected:** 2d8 + 1d8 (slot) + 2d8 (Courage) = 5d8.
- **Fails if:** 4d8.
- **Result:** pass

### L7.7 · *Roar / Seal* at slot 4: Frightened and Sealed for 3 turns
- **Rule:** LH78, roar_frightened / seal_duration +1 per slot
- **Steps:** Cast each side with a level-4 slot on targets that fail.
- **Expected:** 3 turns each; *Seal* deals 8 (+2 × 4).
- **Fails if:** 2 turns.
- **Result:** pass

### L7.8 · *One Beast*: at Tier II each Villain takes full damage
- **Rule:** LH §7.6, LH94 · SPEC P22
- **Steps:** With two Villains, hit each with a weapon; then hit a third enemy.
- **Expected:** both Villains take full damage; the third enemy takes half.
- **Fails if:** a Villain's damage is halved, or the third enemy's is not.
- **Result:** —

## Level 8 — the forms, rank 3

**Setup:** the Lionheart at level 8 (feat taken).

### L8.1 · The Lion's bonus on the Villain is 1d8
- **Rule:** lion_damage 8: 1d8
- **Steps:** In the Lion, hit the Villain.
- **Expected:** +1d8.
- **Fails if:** 1d6.
- **Result:** pass

### L8.2 · The Maiden's penalty on the Villain is −1d8
- **Rule:** maiden_penalty 8: 1d8 · SPEC P6
- **Steps:** In the Maiden, the Villain attacks the ally.
- **Expected:** −1d8.
- **Fails if:** another value, or no penalty.
- **Plan B:** SPEC P6.
- **Result:** pass

### L8.3 · The Lion reduces weapon hits by 4
- **Rule:** lion_reduction 8: 4
- **Steps:** In the Lion, take a weapon hit.
- **Expected:** reduced by 4.
- **Fails if:** by 3.
- **Result:** pass

### L8.4 · The Maiden's light-armour bonus is +2
- **Rule:** maiden_ac_light_armour 8: 2
- **Steps:** Light armour on; enter the Maiden.
- **Expected:** the armour's AC + 2.
- **Fails if:** + 1.
- **Result:** pass

## Level 9 — The Ordeal

**Setup:** the Lionheart at level 9; a fight where an enemy can down the ally.

### L9.1 · An ally downed within 9 m: the enemy that downed them becomes the Villain
- **Rule:** LH §7.5 *The Ordeal*
- **Steps:** Let a goblin (not the Villain) down the ally within 9 m of the Lionheart.
- **Expected:** that goblin gets *Villain*; Courage is not halved.
- **Fails if:** the Villain doesn't change.
- **Result:** pass

### L9.2 · *The Ordeal* fills Courage to the cap
- **Rule:** LH §7.5
- **Steps:** Same as L9.1.
- **Expected:** Courage 5.
- **Fails if:** another value.
- **Result:** pass

### L9.3 · An ally downed beyond 9 m changes nothing
- **Rule:** LH §7.5
- **Steps:** Same with the ally about 12 m away.
- **Expected:** no new Villain, no fill.
- **Fails if:** either happens.
- **Result:** pass

### L9.4 · *Lion's Rend* at slot 5 deals +5d8
- **Rule:** LH78 (*Rend* at slot 5, +4 dice)
- **Steps:** Cast *Rend / Throw* with a level-5 slot; hit with *Lion's Rend*.
- **Expected:** weapon damage + 5d8.
- **Fails if:** fewer dice.
- **Result:** pass

## Level 10 — Fang / Palm

**Setup:** the Lionheart at level 10; enemies with weapons.

### L10.1 · *Lion's Fang* deals +5d8 on a hit
- **Rule:** LH §6.6, fang_damage 5d8 (LH94)
- **Steps:** Cast *Fang / Palm* (level-5 slot); hit with *Lion's Fang*; read the tooltip too.
- **Expected:** weapon damage + 5d8, and the tooltip says so.
- **Fails if:** another value.
- **Result:** note — Replay: Fang lowered to 5d8, applied 2026-12-09 (ARC-0042, LH94). Before: pass

### L10.2 · *Lion's Fang* turns Bleeding into a Gaping Wound
- **Rule:** LH §6.6, fang_gaping_wound 2
- **Steps:** Make the Villain bleed (*Rend* with 2 Courage); hit it with *Lion's Fang*.
- **Expected:** *Bleeding* ends and *Gaping Wound* (2 turns) takes its place.
- **Fails if:** both stay, or no Gaping Wound.
- **Result:** pass

### L10.3 · *Lion's Fang* with 3 Courage: Hamstrung, Courage spent
- **Rule:** LH §6.6, fang_hamstring 2, price 3
- **Steps:** At Courage 3, hit with *Lion's Fang*.
- **Expected:** *Hamstring* (movement halved) for 2 turns; Courage 0.
- **Fails if:** no Hamstring or no spend.
- **Result:** pass

### L10.4 · *Maiden's Palm*: each enemy within 1.5 m saves; a failure disarms it and holds its jaws shut
- **Rule:** LH80, LH82, LH94, palm_targets · SPEC P13
- **Steps:** Two armed enemies adjacent to the Lionheart; *Maiden's Palm* on one.
- **Expected:** both roll Strength; each that fails drops its weapon (*Disarmed*) and shows *Closed Jaws*; allies are never affected.
- **Fails if:** only the main target rolls, or a failure gives no *Closed Jaws*.
- **Plan B:** SPEC P13.
- **Result:** note — Replay: Disarmed 1 turn and Closed Jaws (Disadvantage on attack rolls, no reactions) 2 turns, applied 2026-12-09 (ARC-0042, LH94, the Owner's choice). Before: pass, Não faz sentido desarmar por mais de 1 turno, porque a pessoa pode simplesmente pegar a arma de volta. Pensar em adicionar mais algum efeito além do desarm que faça sentido com a spell e seja condizente com o nivel aprendido. Pergunte o que pode ser adicionado ou alterado, dando sugestões boas.

### L10.5 · Disarmed lasts 1 turn; *Closed Jaws* lasts 2
- **Rule:** palm_disarmed 1, palm_closed_jaws 2 (LH94) · SPEC P14
- **Steps:** Same; watch the disarmed enemy's next turns: attack it, and provoke its reaction.
- **Expected:** *Disarmed* ends after 1 turn; for 2 turns it attacks with Disadvantage and takes no reactions.
- **Fails if:** *Disarmed* lasts longer, or *Closed Jaws* doesn't hold.
- **Plan B:** SPEC P14.
- **Result:** note — Replay: test rewritten for the new Palm, applied 2026-12-09 (ARC-0042, LH94). Before: pass, Sim, mas como disse antes na QA L10.4, precisa mudar.

### L10.6 · *Maiden's Palm* deals damage to the main target only
- **Rule:** LH80, palm_damage ×slot
- **Steps:** Same as L10.4; read the damage.
- **Expected:** the main target takes 10 Bludgeoning (+2 × 5) on a failure (5 on a success); the other takes none.
- **Fails if:** the second enemy takes damage, or another value.
- **Result:** pass

### L10.7 · *Maiden's Palm* with 3 Courage: *Closed Jaws* 3 turns
- **Rule:** palm_closed_jaws (+1 turn with 3 Courage, LH94)
- **Steps:** At Courage 3, *Maiden's Palm* until a failure.
- **Expected:** *Disarmed* 1 turn, *Closed Jaws* 3 turns; Courage 0.
- **Fails if:** *Closed Jaws* 2 turns.
- **Result:** note — Replay: test rewritten for the new Palm, applied 2026-12-09 (ARC-0042, LH94). Before: pass, Sim, mas como disse antes na QA L10.4, precisa mudar.

### L10.8 · *Maiden's Grip* deals three times the Strength modifier from level 10
- **Rule:** grip_damage 10: ×3
- **Steps:** *Maiden's Grip* until a failure.
- **Expected:** 6 Bludgeoning (with +2).
- **Fails if:** 4.
- **Result:** pass

## Level 11 — Lion's Judgement

**Setup:** the Lionheart at level 11; a fight with a weak enemy and a strong one (any enemy you can bring to 20–30% of its HP).

### L11.1 · *Lion's Judgement* rolls with Advantage
- **Rule:** `SPL_Lionheart_LionsJudgement` attack · SPEC P16
- **Steps:** At Courage 5, cast it (level-6 slot) on an enemy.
- **Expected:** the attack roll shows Advantage.
- **Fails if:** a single roll.
- **Plan B:** SPEC P16.
- **Result:** pass — Answered in ARC-0042 (LH94): the button needs 5 Courage, below 20 % dies with no HP cap, 10d8 otherwise; see L11.2–L11.4. Before: Funcionou, mas quero mudar. Colocar no RequirementsConditions que o Lionheart tenha courage igual a 5, para que a spell não esteja habilitada se não tiver Courage igual a 5. Além disso, o Lion's Judgement executa inimigos abaixo de 20% de vida apenas, não precisa ter menos de 60 de HP, apenas estar abaixo de 20%. Além disso, o dano bruto para inimigos que não estão abaixo de 20% é um pouco menor, o 12d tá muito alto.

### L11.2 · *Lion's Judgement*'s button is off below 5 Courage
- **Rule:** price_lions_judgement 5, RequirementConditions (LH94)
- **Steps:** At Courage 4, look at the button; then reach 5.
- **Expected:** greyed out at 4, usable at 5.
- **Fails if:** usable at 4, or the button stays off at 5.
- **Result:** note — Replay: the button needs 5 Courage (RequirementConditions), applied 2026-12-09 (ARC-0042, LH94). Before: pass

### L11.3 · An enemy below 20% dies, whatever its HP
- **Rule:** execute_hp_percent 20, no HP cap (LH94)
- **Steps:** Bring the strong enemy below 20% of its HP (more than 60 HP left if you can); hit it with *Lion's Judgement*.
- **Expected:** it dies; the text says "below 20%".
- **Fails if:** it survives.
- **Result:** note — Replay: below 20 % dies with no HP cap, applied 2026-12-09 (ARC-0042, LH94). Before: pass

### L11.4 · An enemy at 20% or more takes 10d8 Radiant instead
- **Rule:** damage 10d8 (LH94)
- **Steps:** Bring an enemy to 20–30% of its HP; hit it.
- **Expected:** weapon damage + 10d8 Radiant; no instant death; the tooltip says 10d8.
- **Fails if:** it dies outright, or another value.
- **Result:** note — Replay: 10d8 and the 20 % line, applied 2026-12-09 (ARC-0042, LH94). Before: pass

### L11.5 · After a kill you enter the Maiden with 12 m of movement
- **Rule:** after_kill 12 m
- **Steps:** Same as L11.3.
- **Expected:** *Maiden* and +12 m of movement.
- **Fails if:** still in the Lion, or no movement.
- **Result:** —

### L11.6 · *Lion's Judgement* is once per Long Rest
- **Rule:** LH §6.8
- **Steps:** Cast it; take a Short Rest; try again.
- **Expected:** not available until a Long Rest.
- **Fails if:** available after the Short Rest.
- **Result:** pass

### L11.7 · *Lion's Fang* at slot 6 deals +6d8
- **Rule:** LH78, LH94
- **Steps:** Cast *Fang / Palm* with a level-6 slot; hit with *Lion's Fang*.
- **Expected:** weapon damage + 6d8.
- **Fails if:** + 5d8, or the old 9d8.
- **Result:** note — Replay: 6d8 at slot 6, applied 2026-12-09 (ARC-0042, LH94). Before: pass

### L11.8 · *Maiden's Palm* at slot 6: *Closed Jaws* 3 turns
- **Rule:** LH78, LH94, palm_closed_jaws 3 at slot 6
- **Steps:** Cast *Fang / Palm* with a level-6 slot; *Maiden's Palm* until a failure.
- **Expected:** *Disarmed* 1 turn, *Closed Jaws* 3 turns; 12 damage to the main target (+2 × 6).
- **Fails if:** *Closed Jaws* 2 turns.
- **Result:** note — Replay: test rewritten for the new Palm, applied 2026-12-09 (ARC-0042, LH94). Before: pass, Como disse precisa mudar.

## Level 12 — The Twelfth Labour

**Setup:** the Lionheart at level 12; the reference fight.

### L12.1 · Tier III awakens at 8 Courage spent
- **Rule:** goal_tier3 8
- **Steps:** Spend 8 Courage in one fight.
- **Expected:** Tier III *The Twelfth Labour* awakens.
- **Fails if:** it doesn't.
- **Result:** pass

### L12.2 · *The Twelfth Labour*: lethal damage with a Villain standing — you rise at full HP
- **Rule:** LH §8.4 · SPEC P15
- **Steps:** At Tier III with the Villain alive, let the Lionheart drop to 0 HP.
- **Expected:** the Lionheart doesn't go down: HP at maximum.
- **Fails if:** downed, or 1 HP.
- **Plan B:** SPEC P15.
- **Result:** pass

### L12.3 · *The Twelfth Labour* fills Courage
- **Rule:** LH §8.4, twelfth_labour
- **Steps:** Same as L12.2.
- **Expected:** Courage 7.
- **Fails if:** Courage unchanged.
- **Result:** pass

### L12.4 · *The Twelfth Labour* is once per combat
- **Rule:** LH §8.4
- **Steps:** After L12.2, drop to 0 HP again in the same fight.
- **Expected:** the Lionheart goes down.
- **Fails if:** they rise again.
- **Result:** pass

### L12.5 · With no Villain standing, *The Twelfth Labour* doesn't fire
- **Rule:** LH §8.4
- **Steps:** At Tier III, kill every enemy but one summon (or let no Villain stand); drop to 0 HP.
- **Expected:** the Lionheart goes down.
- **Fails if:** they rise.
- **Result:** pass

### L12.6 · The Courage cap is 7
- **Rule:** cap 12: 7
- **Steps:** Gain Courage without spending.
- **Expected:** it stops at 7.
- **Fails if:** it stops at 5.
- **Result:** pass

## Any level — full run

**Setup:** any level unless the test names one.

### A.1 · The console edition plays every rule the same
- **Rule:** LH §14 (console edition), SPEC global constraints
- **Steps:** Without Script Extender, play a fight at level 12 using every card side and the Awakening.
- **Expected:** every rule above behaves the same.
- **Fails if:** any rule needs Script Extender.
- **Result:** pass

### A.2 · Two Lionhearts each keep their own Villain and Courage
- **Rule:** LH §4.5
- **Steps:** Two Lionhearts in the party, one fight.
- **Expected:** each has a Villain (possibly the same enemy) and their own Courage; one's gains don't move the other's.
- **Fails if:** Courage or Villains mix.
- **Result:** pass

### A.3 · A downed Lionheart keeps the Villain and Courage
- **Rule:** LH §4.5
- **Steps:** Courage 2; the Lionheart goes down and is helped up.
- **Expected:** the same Villain, Courage 2.
- **Fails if:** either is lost.
- **Result:** pass

### A.4 · A save loaded in a fight keeps the Villain and Courage
- **Rule:** SPEC §1–§2 (Osiris ledger)
- **Steps:** Save mid-fight at Courage 2; load.
- **Expected:** the same Villain and Courage 2; gains and spends keep counting from 2.
- **Fails if:** the status shows 2 but the next gain counts from 0, or the Villain is lost.
- **Result:** pass

### A.5 · A Fighter's Extra Attack and *Second Edge* don't stack
- **Rule:** SPEC §8 (shared `StackId`)
- **Steps:** A Lionheart 5 / Fighter 5 multiclass at Courage 1; attack with the Action.
- **Expected:** one extra attack only; note whether it spends Courage.
- **Fails if:** two extra attacks.
- **Kind:** observe
- **Result:** skipped

### A.6 · Out of combat there are no forms and no Courage
- **Rule:** LH §4.3 reset, SPEC §3
- **Steps:** End a fight in the Lion with Courage 2.
- **Expected:** no *Lion*, *Maiden*, *Courage* or *Villain* left after the fight.
- **Fails if:** any remains.
- **Result:** pass — Fora do combate o personagem está conseguindo ficar como Lion e Maiden, mas isso não é nenhum problema, porque sempre que inicia um combate ele muda para Maiden, então dê como Pass, sem problema isso.

### A.7 · The deck counts each two-sided card as one card
- **Rule:** LH §5.3, SPEC §17
- **Steps:** PC edition; open the deck builder with the Lionheart's cards.
- **Expected:** *Claw / Grip*, *Pounce / Shelter*, *Rend / Throw*, *Roar / Seal* and *Fang / Palm* each count as one card; *Lion's Judgement* is unique.
- **Fails if:** a side shows as its own card, or Judgement can be added twice.
- **Edition:** PC
- **Result:** skipped

## Appendix — TC_ARC-0009 (design-stage draft, verbatim)

Header of the original file:

```
id: 61.02/Lionheart/TC_ARC-0009
owner: QA Lead
source: 21.04/Lionheart/DESIGN.md §14 (To test in game), §4.5 (edge cases)
reviewed: 2026-10-17 ARC-0027 — created (propagation, 00.08)
```

### TC_ARC-0009 · The Lionheart — acceptance suite (draft, before the build)

- **Decision it informs:** keep each rule as designed, or send it back to the Lead Class Designer.
- **State:** not built. At the build kit (work flow stage 4) this suite becomes `GUIDE_ARC-####.json`, level by level,
  with the steps and the numbers of the balance pass.
- **Scenario:** console edition, a Lionheart built through the real progression at 1, 3, 5, 7, 9, 11, 12; a fight with an
  ogre and goblins (one clear Villain) and one with two brutes (Tier II).

| Rule | Level | Expected | Result |
|---|---|---|---|
| Villain choice | 1 | The highest max HP gets *Villain* on the first turn; a summon never does | pending |
| Villain lifecycle | 1 | Death → next Villain, Courage halved (rounded down); a reinforcement never takes the title from a living Villain | pending |
| Approach gain | 1 | Ending the turn in reach gives 1 (a Glaive's reach too); one step beyond gives 0 | pending |
| Threat gain | 1 | The Villain misses the Lionheart: +1; a saving-throw area: decide from the result (§4.5) | pending |
| Cap | 1 / 7 / 12 | A gain at the cap is lost; caps 3 / 5 / 7 | pending |
| Drawing Steel | 1 | A basic weapon attack, an opportunity attack and a Lion side enter the Lion; a Maiden side never does; the weapon stays sheathed in the Maiden | pending |
| Maiden penalty and AC | 1 | The Villain attacking an ally rolls the penalty, the Lionheart normally; unarmoured AC = 10 + DEX + STR; light armour: armour + flat bonus | pending |
| Lion reduction | 1 / 7 | Weapon hits reduced; spells only from level 7 | pending |
| Card prices | 1 | Rend with 1 Courage: no Bleeding, nothing spent; with 2: Bleeding, 0 left | pending |
| The Garland I | 3 | The Lion can't be shoved or knocked Prone; Turn the Blow shoves an enemy that attacks an ally | pending |
| Second Edge | 5 | 0 Courage: no extra attack; 1: offered, spends 1 when used | pending |
| Strangle the Lion | 5 | Not castable with 1 Courage; with 3 spends 3; extra attack free that turn; once per combat | pending |
| Wear the Hide | 3 | A dead Villain at Tier I: Courage whole, resistance 1 turn; a fleeing Villain still halves | pending |
| Many Heads | 7 | Two Villains; each gives one gain per trigger per turn | pending |
| The Ordeal | 9 | An ally downed within 9 m: the killer becomes the Villain, Courage fills | pending |
| Lion's Judgement | 11 | A weak enemy under 25% dies; a boss under 25% above the cap takes heavy damage; then the Maiden and +12 m | pending |
| The Twelfth Labour | 12 | Lethal damage with a Villain standing: rise at full HP and Courage, once per combat; no Villain: down | pending |
| Infinity | 3 | 2 turns of both forms; a weapon attack doesn't end the Maiden | pending |
| Console edition | all | Every rule above without Script Extender | pending |

## Gates

- [ ] DoD (`00.03`) — every test pass or skipped; each fail fixed or decided (OR-1)

## Log

- 2026-10-17 — QA_ARC created (ARC-0027, Owner: one QA file per playtest): sources TC_ARC-0009 merged; nothing removed.
- 2026-12-07 — LH77 moved levels (The Garland I 3→2, forms' dice 3/7→4/8, Roar / Seal 5→6, Fang / Palm 9→10); the appendix stays verbatim, the level-by-level tests of stage 4 follow LH77.
- 2026-12-07 — LH78 card levels and upcast (Lion +1 die, Maiden more control per slot level): stage 4 adds one upcast test per card.
- 2026-12-07 — Stage 4 (build kit): status `ready`; 116 level tests and 7 full-run tests (123) written level by level from `SPEC_ARC-0009` and the balance numbers (LH79–LH83), probes P1–P16 marked in their Rule lines; the appendix rows are all covered.
- 2026-12-09 — ARC-0040 built: F1–F5, F7 fixed in the game, Rend 1d8 and Pounce 1d6 (LH87), Tier III *The Twelfth Labour* (LH88). Replay notes on L1.32, L1.33, L1.35–L1.37, L1.39, L2.1, L2.4, L3.2, L3.3, L3.8, L3.9, L3.11 (old result kept as "Before"); dice updated in L1.33, L1.36, L1.37, L3.9, L3.11, L9.4; L3.13 added (probe P17, F6).
- 2026-12-09 — /sync-test-guides: L1.32 and L1.33 pass, L1.35 FAIL (Shelter gives no movement). ARC-0041 created for it and for the Owner's report that *Lion's Pounce* doesn't enter the Lion; L1.44 added (every side enters its form).
- 2026-12-09 — ARC-0041 built: Shelter's movement is the status LIONHEART_SHELTER_STRIDE (probe P18), *Lion's Pounce* enters the Lion (LH92). L1.35 set to replay (old result kept as "Before"); L1.44 tests the forms.
- 2026-12-09 — /sync-test-guides: the Owner's notes (L1.42, L3.2, L3.3, L5.7 FAIL; notes on L2.4, L4.2, L5.4, L5.8, L5.10) became ARC-0042. ARC-0042 built (LH93): the Throw's landing spells restored, Wear the Hide on a hook, Turn the Blow cast by the Lionheart (P19), the Lion vs throws (P20), Grip one entry, Strangle's minimum on the button and Second Edge at once (P21). Replay notes on those nine tests (old result kept as "Before"); steps fixed in L3.2, L4.2, L5.4, L5.7, L5.10.
- 2026-12-09 — ARC-0042 replay round built (LH94): *One Beast* (L1.45–L1.48, L7.8 added), Shelter's text says pull (L1.35), *The Garland II* on sub-statuses (L7.3), Wear the Hide on `Dying` (L3.2, L3.3), Fang 5d8 / 6d8 (L10.1, L11.7), Palm Disarmed 1 turn + *Closed Jaws* (L10.4, L10.5, L10.7, L11.8), Judgement 20 % / 10d8 / button at 5 Courage (L11.2–L11.4; L11.1 answered). Replay notes in the file and on the page (old result kept as "Before"); probe P22.
