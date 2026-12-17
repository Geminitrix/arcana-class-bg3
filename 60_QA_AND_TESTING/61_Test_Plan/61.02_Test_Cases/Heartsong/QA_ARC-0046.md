---
id: QA_ARC-0046
title: Playtest — The Heartsong — standards pass R49–R84 (levels 1–12)
type: playtest
subclass: resonant
build: ARC-0046
status: ready
owner: QA Lead
sources: [QA_ARC-0017]
created: 2026-12-15
---

# QA_ARC-0046 · The Heartsong — standards pass R49–R84 (levels 1–12)

**Goal:** play every test, level by level, and mark it on Arcana Test Guides (https://claude.ai/artifact/3us5sESX9EbPDksY6H7W1E);
results come back here at `/sync-test-guides`. **Intent:** the Heartsong of `21.04/Heartsong/DESIGN.md` (R1–R84) is
proven in the game, or each failure becomes a fix (bug) or a decision (design feedback, OR-1). Built from
`SPEC_ARC-0046` and the numbers of `25`; the never-played tests of `QA_ARC-0017` (R49–R68) are carried here, moved to the
levels of R83.

## Before you start

- The ARC-0046 build is in the game (`[fechado] ARC-0046`, stages 1–3), the Toolkit project was reloaded before
  anything was saved there, and the Story compiled with `0 error(s), 0 warning(s)` (Claude reads `Story/log.txt`).
- A NEW character: Arcana, subclass Heartsong, the class preset. One ally at least; two or three enemies per fight.
- "The slot" is the Arcana spell slot level: L1 at levels 1–2, L2 at 3–4, L3 at 5–6, L4 at 7–8, L5 at 9–10, L6 at 11–12.
- Console edition unless a test says PC. Read damage, dice and saves in the combat log; texts on the tooltips.
- A **reaction** is a feeling braided, an emotion intensified, or a Catharsis; a **peak** is an emotion that just landed
  (1 turn), a **mood** what it fades into (5 turns).
- Not tested here: Releases per day and feelings at release on a boss are balance metrics (ARC-0010).

## Level 1 — Weave Surge, Heartstring, Emotional Overload

**Setup:** A new Heartsong at level 1, one ally, a normal fight against two or three enemies. Tests marked PC: the PC
edition with the deck on.

### L1.1 · Weave Surge opens with the emotions you know

- **Rule:** R54
- **Steps:** Open the Weave Surge button on the hotbar.
- **Expected:** One button. Joy, Trust and Fear can be cast; the other five are greyed out or missing.
- **Fails if:** Eight separate buttons, all eight castable, or the container opens empty.
- **Result:** pass

### L1.2 · A reaction refunds the slot, once per turn

- **Rule:** R16, R76
- **Steps:** Land Joy on an ally and let it fade into Serene. On one turn, pour Trust into the Serene ally (Love), then pour another Surge that reacts.
- **Expected:** The first reaction gives the slot back; the second does not. The next turn the refund works again.
- **Fails if:** No slot back, or a slot back on both reactions.
- **Result:** pass

### L1.3 · Emotional Overload is free

- **Rule:** R66, R82
- **Steps:** Cast Surges until the Overload meter reaches 100%. Open Emotional Overload.
- **Expected:** Castable as a Bonus Action while Overloaded, with no spell slot spent. Only one version of it shows.
- **Fails if:** It asks for a slot, cannot be cast while Overloaded, or several level versions show.
- **Result:** FAIL — Owner, 2026-12-17 (reported in chat): Overloaded, but Emotional Overload could not be clicked on the wolf. Cause: at level 1 Overloaded ended at the start of the next turn (R29); fix R86 (level + 1 turns), waiting for the apply; replay with L1.13.

### L1.4 · Overloaded is a trade, not a silence

- **Rule:** R51, R52
- **Steps:** With the meter full, check the Overloaded status, then cast spells and wait for your next turn.
- **Expected:** You can still cast spells. 1d4 Psychic at the start of your turn. -1 to Intelligence, Wisdom and Charisma saves. The tooltip says both grow at levels 4 and 8.
- **Fails if:** You are silenced, take no damage, the save penalty is missing, or the text says 5 and 9.
- **Result:** —

### L1.5 · The Surge rider, once per turn

- **Rule:** R51
- **Steps:** While Overloaded, land a Surge on an enemy (it fails its save), then land a second Surge the same turn.
- **Expected:** The first deals an extra 1d4 Psychic; the second deals none. The next turn it works again.
- **Fails if:** No extra damage, or extra damage on both Surges.
- **Result:** pass

### L1.6 · Emotional Overload, rank I

- **Rule:** R51, R68
- **Steps:** Braid a feeling on an enemy, then release Emotional Overload on it. Repeat on an enemy that makes the save.
- **Expected:** Failed save: Psychic damage per feeling, the enemy dances for 1 turn, Mental Fatigue shows. Made save: half damage, no dance, Mental Fatigue shows. Either way the feelings are gone, Overloaded ends and the meter empties.
- **Fails if:** Paralysis, no Mental Fatigue, or the meter stays full.
- **Result:** —

### L1.7 · Charm-immune creatures don't dance

- **Rule:** R68
- **Steps:** Release Emotional Overload on an enemy immune to Charmed that fails the save.
- **Expected:** No dance. The feelings' damage and Mental Fatigue still land.
- **Fails if:** It dances.
- **Result:** pass

### L1.8 · When a fight ends, the meter settles to half

- **Rule:** R53
- **Steps:** End one fight with the meter partly full (note the %). End another fight while Overloaded.
- **Expected:** After the first: about half the %. After the second: Overloaded is gone and the meter shows about 50%.
- **Fails if:** The meter keeps its value, empties, or Overloaded keeps going after the fight.
- **Result:** —

### L1.9 · Heartstring reads feelings

- **Rule:** R61
- **Steps:** Cast Heartstring on an enemy carrying one or two feelings.
- **Expected:** The cantrip damage plus 1d4 Psychic per feeling (combat log).
- **Fails if:** No extra damage per feeling.
- **Result:** pass

### L1.10 · Moods say what they react with

- **Rule:** R64
- **Steps:** Hover a mood on any creature (for example Serene).
- **Expected:** The tooltip lists what each emotion would make of it, with the level that unlocks it.
- **Fails if:** No list.
- **Result:** pass

### L1.11 · Weave Surge in the deck

- **Rule:** R55
- **Steps:** Check the deck list (!arcanapool). Play a few fights.
- **Expected:** One Weave Surge card; no separate emotion cards; it is often in hand.
- **Fails if:** Eight emotion cards, or rarely in hand.
- **Edition:** PC
- **Result:** skipped

### L1.12 · Emotional Overload costs no Threads

- **Rule:** R66
- **Steps:** While Overloaded in combat, look at Emotional Overload's cost and cast it.
- **Expected:** 0 Threads.
- **Fails if:** It costs Threads.
- **Plan B:** Exclude it from the ARCANA_WEAVING check.
- **Edition:** PC
- **Result:** skipped

### L1.13 · Overloaded leaves you a turn to pour it out

- **Rule:** R86
- **Steps:** At level 1, fill the meter to 100% during your turn and end the turn. On your next turn, look at the Overloaded status and cast Emotional Overload on an enemy.
- **Expected:** Overloaded is still on at the start of your next turn and its tooltip says it lasts a number of turns equal to your level. Emotional Overload can be clicked on the enemy and cast.
- **Fails if:** Overloaded is gone at the start of your next turn, the tooltip says nothing about how long it lasts, or the spell cannot target the enemy.
- **Result:** —

### L1.14 · Joy's creature gets the Advantage too

- **Rule:** R28, R87
- **Steps:** Pour Joy into an ally standing near another ally. Attack with the Joyful ally, then with the other ally.
- **Expected:** Both attacks have Advantage: the Joyful ally's and the nearby ally's.
- **Fails if:** The Joyful ally attacks without Advantage, or the nearby ally does.
- **Result:** —

### L1.15 · The Heartsong's terms open their tooltips

- **Rule:** R89
- **Steps:** Hover over the tags in the descriptions of Emotional Alchemy, Weave Surge, Emotional Overload and Overloaded. Open the Emotion, Mood, Reaction and Feeling tooltips.
- **Expected:** Weave Surge, mood, emotion, feeling, reaction, Overloaded, Mental Fatigue and Catharsis are tagged the first time each appears in a text, and each opens its tooltip. The four term tooltips say what the term is and list the emotions, moods or feelings. Names are not tagged, and "its reaction" (BG3's reaction) stays plain.
- **Fails if:** A term is untagged where it first appears, a tag opens nothing, a term tooltip lists the wrong members, or a name or BG3's reaction is tagged.
- **Result:** —

### L1.16 · The Toolkit edits are kept

- **Rule:** R88
- **Steps:** Look at Heartstring's cost and Emotional Overload's tooltip.
- **Expected:** Heartstring costs a bonus action. Emotional Overload still costs a bonus action and no slot (L1.3).
- **Fails if:** Heartstring costs an action.
- **Result:** —

## Level 2 — Temper, Anticipation

**Setup:** The same Heartsong, levelled up to 2.

### L2.1 · Temper and Anticipation arrive

- **Rule:** R59, R83
- **Steps:** Level up to 2. Open the hotbar and Weave Surge.
- **Expected:** Temper is granted, and Anticipation opens inside Weave Surge.
- **Fails if:** Either is missing.
- **Result:** —

### L2.2 · The level-up names Anticipation

- **Rule:** R81
- **Steps:** On the level-up screen and then on the character sheet, look at the passives.
- **Expected:** *Weave Surge: Anticipation* shows, saying it braids with Joy and Anger and snaps against Surprise.
- **Fails if:** No passive, or it shows on level 1.
- **Result:** —

## Level 3 — Surprise and Sadness, Opposites, Tier I Resonance

**Setup:** The Heartsong at level 3, one ally, fights long enough to cause 3 reactions.

### L3.1 · The level-up names Surprise and Sadness

- **Rule:** R81
- **Steps:** Level up to 3. Look at the passives on the level-up screen and the sheet.
- **Expected:** *Weave Surge: Surprise and Sadness* and *Opposites* show; both emotions open inside Weave Surge.
- **Fails if:** Either passive is missing, or the emotions stay closed.
- **Result:** —

### L3.2 · Opposites snap into Catharsis

- **Rule:** R60
- **Steps:** Pour Joy into a Pensive enemy (Sadness's mood).
- **Expected:** Catharsis: the enemy takes 2d8 Psychic and loses the mood.
- **Fails if:** A plain Joy peak.
- **Result:** —

### L3.3 · The Awakening passive reads like the other subclasses'

- **Rule:** R75, R79, R80
- **Steps:** Hover *14 - Temperance: Awakening* on the sheet; hover each name inside it.
- **Expected:** Goals 3, 5 and 8. Resonance, Harmony and The Golden Ewer open status tooltips; The Two Cups opens the card; the last line names Awakening Progress. The icon is the spell-slot restoration icon.
- **Fails if:** Goals 3 / 6 / 15, a name opens a passive tooltip, or the old calm-emotions icon.
- **Result:** —

### L3.4 · Tier I wakes at 3 reactions

- **Rule:** R79, R63
- **Steps:** In a fight, watch Awakening Progress while you cause reactions.
- **Expected:** It counts down from 3. At 0, *14 - Temperance: Awakened I* shows (Resonance: Catharsis +1d8) and The Two Cups can be cast.
- **Fails if:** It needs more than 3, or no Two Cups.
- **Result:** —

### L3.5 · Resonance adds 1d8 to Catharsis, moods keep 5 turns

- **Rule:** R63
- **Steps:** With Tier I awake, cause a Catharsis on an enemy; let a peak fade into a mood.
- **Expected:** Catharsis deals 2d8 + 1d8; the mood lasts 5 turns.
- **Fails if:** No extra 1d8, or the mood lasts 7 turns.
- **Result:** —

### L3.6 · Nothing-to-do turns (levels 1-3)

- **Rule:** R51
- **Steps:** Over your fights at levels 1 to 3, count turns where the Heartsong had nothing useful to do.
- **Expected:** None.
- **Fails if:** One or more per fight.
- **Kind:** observe
- **Result:** —

## Level 4 — Deeper Feelings (first step)

**Setup:** The Heartsong levelled up to 4 (the feat level), one lower-level ally, a normal fight.

### L4.1 · Deeper Feelings arrives at 4

- **Rule:** R62, R83
- **Steps:** Level up to 4. Look at the passives.
- **Expected:** *Deeper Feelings* shows: "Your moods and feelings grow stronger."
- **Fails if:** No passive at 4.
- **Result:** —

### L4.2 · Apprehensive grows to 1d6

- **Rule:** R62, R83
- **Steps:** Land Fear on an enemy and let it fade into Apprehensive; have it make a Wisdom save.
- **Expected:** Apprehensive subtracts 1d6 (combat log).
- **Fails if:** Still 1d4.
- **Result:** —

### L4.3 · Overloaded grows at 4

- **Rule:** R52, R83
- **Steps:** Get Overloaded; wait for your turn start; land a Surge on an enemy.
- **Expected:** 2d4 Psychic per turn, -2 to Intelligence, Wisdom and Charisma saves, and the rider deals 2d4.
- **Fails if:** Still 1d4 or -1.
- **Result:** —

### L4.4 · Catharsis grows to 3d8

- **Rule:** R67, R83
- **Steps:** Cause a Catharsis on an enemy (no Tier I).
- **Expected:** 3d8 Psychic.
- **Fails if:** 2d8.
- **Result:** —

### L4.5 · Growing dice read the Heartsong's level

- **Rule:** R62
- **Steps:** Let Fear fade into Apprehensive on a low-level enemy (a goblin, level 1–3) and have it make a Wisdom save.
- **Expected:** It subtracts 1d6: the die follows the Heartsong's level, not the enemy's.
- **Fails if:** It subtracts 1d4 (the map reads the enemy's level).
- **Plan B:** One status version per level band, chosen in the Surge.
- **Result:** —

## Level 5 — the whole wheel, Emotional Overload II

**Setup:** The Heartsong at level 5, a fight with several enemies and one ally.

### L5.1 · Disgust and Anger, named at level-up

- **Rule:** R81
- **Steps:** Level up to 5. Look at the passives and open Weave Surge.
- **Expected:** *Weave Surge: Disgust and Anger* shows; all eight emotions open; *Deeper Feelings* is not granted again here.
- **Fails if:** No passive, an emotion stays closed, or a second Deeper Feelings at 5.
- **Result:** —

### L5.2 · The level-up names Emotional Overload II

- **Rule:** R81, R83
- **Steps:** Look at the passives on the level-up screen and the sheet.
- **Expected:** *Emotional Overload II*: "Emotional Overload now reaches 2 creatures."
- **Fails if:** No passive.
- **Result:** —

### L5.3 · Emotional Overload, rank II

- **Rule:** R51, R82
- **Steps:** Fill the meter and release Emotional Overload.
- **Expected:** One button, and it takes two enemies.
- **Fails if:** Still one target, or two buttons.
- **Result:** —

### L5.4 · Temper's replay leaves no mood

- **Rule:** R49
- **Steps:** Land Disgust on an enemy and let it fade into Bored. Cast Temper on it (it fails the save). Wait until the replayed Disgust ends. Later, land a normal Disgust again and let it fade.
- **Expected:** After the Temper replay: no Bored. After the normal Disgust: Bored appears.
- **Fails if:** Bored comes back after the replay, or a normal Disgust stops leaving Bored.
- **Plan B:** The replay marker clears at the start of the Heartsong's next turn instead.
- **Result:** —

### L5.5 · No Temper lock

- **Rule:** R49
- **Steps:** Right after L5.4, try to Temper the same enemy again on your next turn.
- **Expected:** Not possible: it has no mood until a new Disgust lands.
- **Fails if:** Temper locks it again with no new Surge.
- **Result:** —

### L5.6 · Does the dance's save discharge Mental Fatigue?

- **Rule:** R68
- **Steps:** Release Emotional Overload on an enemy that fails: it dances and has Mental Fatigue (5+ turns). At its turn start it rolls a Wisdom save to stop dancing.
- **Expected:** Record what happens: if it fails that save, does it take 1d4 Psychic ('Psychic Discharge') and lose Mental Fatigue?
- **Fails if:** Nothing fails here: write down what you saw. The Owner decides.
- **Kind:** observe
- **Result:** —

### L5.7 · Weave Surge targets by slot

- **Rule:** R88
- **Steps:** At level 5 (slot 3), cast a Weave Surge and count how many creatures it can target.
- **Expected:** 2 creatures (2 / 2 / 3 / 3 / 4 with slots 2–6).
- **Fails if:** 3 creatures (the old one more per slot level).
- **Result:** —

## Level 6 — Complex Feelings

**Setup:** The Heartsong at level 6, a normal fight.

### L6.1 · Complex Feelings at 6, not 5

- **Rule:** R59
- **Steps:** At level 5, pour Joy into an Apprehensive enemy. Level up to 6 and repeat.
- **Expected:** Level 5: a plain Joy peak. Level 6: Guilt.
- **Fails if:** Guilt at level 5.
- **Result:** —

## Level 7 — Overwhelm, Tier II Harmony

**Setup:** The Heartsong at level 7, one ally, a fight long enough to cause 5 reactions.

### L7.1 · Excess once per fight

- **Rule:** R49, R50
- **Steps:** Joy on an ally, let it fade into Serene, Joy again: Ecstasy. Give it Serene again and pour Joy a third time. Do the same with Surprise on an enemy (Amazement).
- **Expected:** The second Ecstasy / Amazement on the same creature lands as a plain peak. When Ecstasy ends it leaves no mood.
- **Fails if:** The same creature gets Ecstasy or Amazement twice in one fight.
- **Result:** —

### L7.2 · Tier II wakes at 5 reactions

- **Rule:** R79
- **Steps:** Watch Awakening Progress after Tier I.
- **Expected:** It counts 5 reactions to Harmony; *Awakened II* lists Resonance and Harmony, with the spell-slot restoration icon 2.
- **Fails if:** It needs 6, or the old icon.
- **Result:** —

### L7.3 · Tier II's free Surge through the container

- **Rule:** R40, R54
- **Steps:** With Tier II awake, cast an emotion through the Weave Surge container, then another one.
- **Expected:** The first costs no action and its mood shows at once; the second costs your action and can react with it.
- **Fails if:** The first Surge through the container costs an action.
- **Result:** —

### L7.4 · Ride or release (levels 3 to 7)

- **Rule:** R51
- **Steps:** Over a few fights, note whether you held Overloaded for a turn or two or released it at once.
- **Expected:** Sometimes held, sometimes released.
- **Fails if:** Always released at once, or never released.
- **Kind:** observe
- **Result:** —

## Level 8 — Deeper Feelings (second step)

**Setup:** The Heartsong levelled up to 8 (the feat level), one ally, a normal fight.

### L8.1 · Deeper Feelings again at 8

- **Rule:** R62, R83
- **Steps:** Level up to 8. Look at the passives.
- **Expected:** *Deeper Feelings* shows again.
- **Fails if:** Nothing at 8.
- **Result:** —

### L8.2 · The second growth step

- **Rule:** R62, R67, R83
- **Steps:** Check Apprehensive on an enemy, Overloaded on yourself, and a Catharsis on an enemy (no Tier I).
- **Expected:** Apprehensive 1d8; Overloaded 3d4 and -3; Catharsis 4d8.
- **Fails if:** The level-4 values.
- **Result:** —

## Level 9 — Mixed Feelings, Emotional Overload III

**Setup:** The Heartsong at level 9, a fight with a group of enemies close together.

### L9.1 · Mixed Feelings and Emotional Overload III at level-up

- **Rule:** R81, R83
- **Steps:** Level up to 9. Look at the passives and the hotbar.
- **Expected:** *Mixed Feelings* and *Emotional Overload III* show; Emotional Contagion is **not** granted yet; no Deeper Feelings at 9.
- **Fails if:** Contagion at 9, or a Deeper Feelings at 9.
- **Result:** —

### L9.2 · Emotional Overload, rank III (the area)

- **Rule:** R51, R67, R82, R88
- **Steps:** Release Emotional Overload on a point in a group of enemies. Read *Emotional Overload III* in the passives.
- **Expected:** Every enemy within 3 m of the point (the slot 5 version) rolls the save and takes its effect. *Emotional Overload III* says 3 m.
- **Fails if:** Only one or two targets, or the area or the text is 9 m.
- **Result:** —

## Level 10 — Emotional Contagion, Ready: Compassion

**Setup:** The Heartsong at level 10, two allies, a fight with a group of enemies.

### L10.1 · Emotional Contagion arrives at 10 and reaches only allies of the target

- **Rule:** R35, R83
- **Steps:** Level up to 10. Cast Emotional Contagion on an enemy with a mood, standing near its allies and yours.
- **Expected:** The card is granted at 10; its text says "every ally of it"; the mood spreads to the target's allies within 6 m, not to yours.
- **Fails if:** Your allies catch the mood, or the text says "every creature".
- **Result:** —

### L10.2 · Compassion casts Trust

- **Rule:** R57, R77
- **Steps:** Ready Compassion. Let an ally with no mood take damage from an enemy.
- **Expected:** Trust lands on the ally (once per round).
- **Fails if:** No Trust.
- **Result:** —

### L10.3 · Compassion is kind

- **Rule:** R57
- **Steps:** Ready Compassion. Let an Apprehensive ally take damage from an enemy.
- **Expected:** Compassion casts Trust as a plain peak: no Submission, no Prone.
- **Fails if:** The ally is knocked Prone.
- **Result:** —

### L10.4 · Contagion + Tier II: no mass action loop

- **Rule:** R50
- **Steps:** Emotional Contagion on a Serene ally, wake Tier II, then pour Joy into the Serene allies each turn.
- **Expected:** Each ally gets at most one extra action (Ecstasy) per fight.
- **Fails if:** An ally gets Ecstasy on two turns.
- **Result:** —

## Level 11 — Shared Heart

**Setup:** The Heartsong at level 11, a long fight with the whole party.

### L11.1 · Shared Heart acts on cast

- **Rule:** R58
- **Steps:** Cast Shared Heart with the party within 18 m.
- **Expected:** Every linked creature feels Joy now and is Serene when it fades. The meter does not rise from it.
- **Fails if:** Nothing on cast, or the Overload fills from the Joy.
- **Result:** —

### L11.2 · Shared Heart shares only helpful feelings

- **Rule:** R57
- **Steps:** With the link up, braid Love on one ally, then braid a hindering feeling on another ally by hand.
- **Expected:** Love reaches every linked ally; the hindering feeling stays on the one you targeted.
- **Fails if:** The hindering feeling spreads.
- **Result:** —

## Level 12 — Tier III The Golden Ewer

**Setup:** The Heartsong at level 12, the whole party, a typical fight of four or more turns.

### L12.1 · Tier III wakes at 8 reactions: the dam breaks

- **Rule:** R56, R68, R79, R80
- **Steps:** Wake Tier III with the meter not full. Release Emotional Overload on an enemy that fails.
- **Expected:** *Awakened III* names The Golden Ewer; the meter fills at once and you are Overloaded; the enemy dances for 2 turns.
- **Fails if:** It needs 15 reactions, the old name, the meter stays as it was, or the dance lasts 1 turn.
- **Result:** —

### L12.2 · One tier a turn

- **Rule:** R79
- **Steps:** Over three typical fights, note the turn each tier wakes.
- **Expected:** Tier I around turn 2, Tier II around turn 3, Tier III by turn 4 in most fights.
- **Fails if:** Tier III wakes after turn 4 in most fights, or before turn 3 in most.
- **Kind:** observe
- **Result:** —

## Any level — full run

**Setup:** Across the whole run: a new Heartsong levelled from 1 to 12 in your usual fights.

### A.1 · Every level-up has something

- **Rule:** R72, R83
- **Steps:** Level a Heartsong from 1 to 12 and name what changed at each level from the level-up screen.
- **Expected:** Every level 1-12 brings something you can name, 4 and 8 included.
- **Fails if:** A level you can't name.
- **Kind:** observe
- **Result:** —

## Gates

- [ ] DoD (`00.03`) — every test pass or skipped; each fail fixed or decided (OR-1)

## Log

- 2026-12-15 — written with the build kit (`SPEC_ARC-0046`), before the build: the never-played tests of `QA_ARC-0017` (all but the
  old R59 level map), moved to the levels of R83, plus the ARC-0046 tests: 49 in all (UI passives, growth at 4 and 8, Awakening 3 / 5 / 8
  and its §7.1 texts, Contagion at 10, the refund after the goal split, Compassion after the rename).
- 2026-12-15 — stage 0 (generator outputs in `55/_wip`): no test changes.
- 2026-12-15 — stage 1 applied (Stats, level maps): no test changes.
- 2026-12-15 — R85 (Awe does not stack): no test reads feeling stacking; no change.
- 2026-12-17 — the Owner's playtest (reported in chat): L1.3 FAIL (Emotional Overload not clickable — R86); Joy gave no Advantage to the Joyful ally (R87, no test covered it); tags and a status for the terms asked (R89); the Owner's Toolkit edits kept (R88). New tests L1.13–L1.16 and L5.7; L9.2 expects 3 m (R88). 49 → 54 tests.
- 2026-12-17 — R86–R89 applied to the game (`[fechado] ARC-0046`); after a Story compile, replay L1.3 and the new tests.
