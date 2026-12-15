---
id: QA_ARC-0025
title: Playtest — The Starchild — rework SC0–SC47 (levels 1–12)
type: playtest
subclass: starchild
build: ARC-0025
status: done
owner: QA Lead
sources: [QA-0003, GUIDE_ARC-0025_probes, TC_ARC-0023]
created: 2026-10-17
---

# QA_ARC-0025 · The Starchild — rework SC0–SC47 (levels 1–12)

**Goal:** play every test, level by level, and mark it on Arcana Test Guides (https://claude.ai/artifact/3us5sESX9EbPDksY6H7W1E);
results come back here at `/sync-test-guides`. **Intent:** ARC-0025 is proven in the game, or each failure becomes a fix (bug) or
a decision (design feedback, OR-1). One file per ARC (OR-4): merged on 2026-10-17 from QA-0003, GUIDE_ARC-0025_probes, TC_ARC-0023.
Built from `SPEC_ARC-0025` (probes P1–P13 are marked in the Rule line) and the numbers of `25`.

## Before you start

- The Starchild's Stats, lists, progression, level map and goals are in the game (`[fechado] ARC-0025`), the Toolkit
  project was reloaded before anything was saved there, and the Story compiled with `0 error(s), 0 warning(s)` (Claude
  reads `Story/log.txt`).
- A new character: Arcana, subclass Starchild, the class preset (Intelligence first). Two allies at least, one of them a
  front-liner who takes hits.
- "Dusk" / "Nightfall" are the statuses on an ally's portrait; "the slot" is her Arcana spell slot level (L1 at levels
  1–2, L2 at 3–4, L3 at 5–6, L4 at 7–8, L5 at 9–10, L6 at 11–12). Read heals, damage and rolls in the combat log.
- The reference fight: three or four enemies that hit hard enough to bring an ally below half in a round or two. Lower
  an ally's HP with a fall, a trap or friendly fire when a test needs an exact threshold.

## Level 1 — Sing a Hymn, Dusk, Comet, Outpouring

**Setup:** the Starchild at level 1 with two allies, after a long rest.

### L1.1 · After a long rest she is Unsung and every card's children are greyed out
- **Rule:** SC5, SC23; SPEC §1 (P2)
- **Steps:** Take a long rest; open Comet and Outpouring.
- **Expected:** *Unsung* shows on her; every child inside both containers is greyed out; Sing a Hymn is castable.
- **Fails if:** no *Unsung*, or a child can be cast.
- **Result:** pass

### L1.2 · Singing a Hymn gives its status and ends Unsung
- **Rule:** SC2, SC3; SPEC §1
- **Steps:** Out of combat, cast Sing a Hymn and choose Hymn of the Sun.
- **Expected:** *Hymn of the Sun* shows on her; *Unsung* is gone; it took her bonus action (P3, plan B: singing is only possible while Unsung, so it is always a bonus action).
- **Fails if:** both statuses show, or neither, or it cost nothing.
- **Result:** pass

### L1.3 · The Hymn unlocks only its own child in each card
- **Rule:** SC22; SPEC Global constraints — Hymn lock (P2)
- **Steps:** With Hymn of the Sun, open Comet and Outpouring.
- **Expected:** Sunspark and Noonday Pour are castable; Shooting Star, Crescent Dart, Lodestar Balm and Rising Tide are greyed out.
- **Fails if:** another Hymn's child can be cast, or the Sun's can't.
- **Result:** pass

### L1.4 · In combat, while Unsung, Sing a Hymn takes the bonus action
- **Rule:** SC23; SPEC §1 (P3)
- **Steps:** After a long rest, start a fight without singing; on her turn cast Sing a Hymn.
- **Expected:** it uses the bonus action; her action is still free.
- **Fails if:** it uses the action. *Built as plan B (always a bonus action, 2026-12-09): the long-rest cooldown and Unsung return together, so she can only sing while Unsung and the result is the same.*
- **Result:** pass

### L1.5 · Sing a Hymn is once per long rest
- **Rule:** SC2; SPEC §1
- **Steps:** After singing, try to cast it again; take a short rest and try again.
- **Expected:** greyed out until the next long rest.
- **Fails if:** she can sing twice in a day.
- **Result:** pass

### L1.6 · An ally falling below half gets Dusk
- **Rule:** SC8, SC10; SPEC §2
- **Steps:** In a fight, let an ally drop from above 50% to below 50% HP. Once with a hit that leaves them at exactly 50% (fixed 2026-12-13: exactly half counts).
- **Expected:** *Dusk* appears on the ally the moment they cross; no mark while they stay above half.
- **Fails if:** no mark, or a mark above half.
- **Result:** pass

### L1.7 · Rising above half clears Dusk, and a new fall gives it again
- **Rule:** SC10; SPEC §2
- **Steps:** Heal the marked ally above 50% with a potion; let them fall below 50% again.
- **Expected:** the potion clears the mark (and answers nothing); the second fall gives *Dusk* again.
- **Fails if:** the mark stays above half, or the second fall gives none.
- **Result:** pass

### L1.8 · Before level 4, an ally below a quarter still carries Dusk
- **Rule:** SC37, SC39 (D1); SPEC §2
- **Steps:** Let an ally drop below 25% HP.
- **Expected:** they carry *Dusk*, never *Nightfall*.
- **Fails if:** *Nightfall* appears before level 4.
- **Result:** pass

### L1.9 · A Downed ally carries no mark
- **Rule:** SC11; SPEC §2
- **Steps:** Let a marked ally be Downed; raise them with Help or a potion.
- **Expected:** the mark goes when they are Downed; raised, they carry none.
- **Fails if:** a Downed ally keeps a mark, or one appears on raising.
- **Result:** pass

### L1.10 · Another healer's heal never answers a mark
- **Rule:** DESIGN §4.6; SPEC §2
- **Steps:** An ally in *Dusk* drinks a potion that leaves them still below half.
- **Expected:** *Dusk* stays; the Awakening countdown (from level 3) doesn't move.
- **Fails if:** the potion consumes the mark.
- **Result:** pass

### L1.11 · Outpouring on Dusk heals more and the mark stays below the line
- **Rule:** SC8, SC33; SPEC §2 and §4 (P4); Owner 2026-12-13 (round 4): the marks persist, every heal answers
- **Steps:** With Hymn of the Stars, cast Lodestar Balm on an unmarked ally, later on an ally in *Dusk* deep enough that the heal leaves them below ½; heal them again; then heal them above ½.
- **Expected:** unmarked: 1d10 + her modifier; on Dusk: 1d10 + modifier + 1d4 each time, and *Dusk* stays on without flickering off and on; each heal counts for the Awakening from level 3; the heal that lifts them above ½ answers too and *Dusk* goes.
- **Fails if:** no bonus on Dusk, the bonus on an unmarked ally, *Dusk* vanishes (or vanishes and comes back) while the ally is still below ½, or it stays above ½.
- **Result:** pass

### L1.12 · Outpouring costs 10% of her maximum HP
- **Rule:** SC33; SPEC §4 (P6)
- **Steps:** Without Afterglow, cast Outpouring; read her HP before and after.
- **Expected:** she loses 10% of her maximum HP (rounded as the game shows).
- **Fails if:** no cost, or another amount. *Plan B (a fixed amount per level) is a pass if the Owner accepts it.*
- **Result:** pass

### L1.13 · Outpouring can't be cast at 11% HP or less, and costs at least 1
- **Rule:** SC33; SPEC §4 (Owner 2026-12-13: below 10 maximum HP the cost is at least 1 and 1 HP locks it)
- **Steps:** Bring her to 11% HP or below; open Outpouring. Then, with a maximum HP below 10 (level 1, e.g. 7): cast Outpouring without Afterglow at full HP; bring her to 1 HP and open it again.
- **Expected:** at 11% or below: greyed out. Below 10 maximum HP: the cast costs 1 HP, and at 1 HP Outpouring is greyed out. The tooltip says "at least 1" and "or at 1 hit point".
- **Fails if:** castable at 11% or below, a cost of 0, or castable at 1 HP.
- **Result:** pass

### L1.14 · Comet hits, slows and gives Afterglow
- **Rule:** SC35; SPEC §3
- **Steps:** Cast Comet (any child) on an enemy and hit.
- **Expected:** 1d8 Radiant (+ the child's part); the target's movement is reduced by 30% for 1 turn; she gains *Afterglow* for 2 turns and regains her modifier in HP at the end of each turn.
- **Fails if:** any part is missing.
- **Result:** pass

### L1.15 · Outpouring is free of HP while Afterglow lasts
- **Rule:** SC33; SPEC §3–§4 (Owner 2026-12-09: free while it lasts, not only the next)
- **Steps:** With *Afterglow*, cast Outpouring; next turn, still in *Afterglow*, cast it again.
- **Expected:** she loses no HP either time, and *Afterglow* stays (it still heals her at the end of the turn).
- **Fails if:** the 10% is paid, or *Afterglow* is removed by the cast.
- **Result:** pass

### L1.16 · Afterglow always lasts 2 turns
- **Rule:** SC35; SPEC §3 (Owner 2026-12-13: the extra turn near a marked ally is cut)
- **Steps:** Hit an enemy with each Comet; once with the target next to an ally in *Dusk*, once with no marked ally near.
- **Expected:** *Afterglow* for 2 turns every time.
- **Fails if:** 3 turns, or no Afterglow on a hit.
- **Result:** pass

### L1.17 · The three Comets
- **Rule:** SC35; SPEC §3
- **Steps:** One day each Hymn: Shooting Star, Sunspark (enemies within 2 m of the target), Crescent Dart.
- **Expected:** Shooting Star 2d8; Sunspark 1d8 on the target and 1d4 Radiant to each other enemy within 2 m (L1.25); Crescent Dart halves the target's movement for 2 turns.
- **Fails if:** a child does another child's effect, or nothing.
- **Result:** pass

### L1.18 · Noonday Pour spills on allies and burns enemies, and the spill answers no mark
- **Rule:** SC6, SC33, SC42; SPEC §4
- **Steps:** Hymn of the Sun; an ally in *Dusk* within 3 m of the target, an enemy next to the target; cast Noonday Pour.
- **Expected:** target 1d6 + modifier; the nearby ally 1d4 and keeps *Dusk*; the enemy next to the target takes 1d4 Fire. The target is not healed a second time by the spill; she is not in the spill; an enemy 2–3 m from the target takes no fire (the burn is 2 m). From character level 7 the fire is 2d4.
- **Fails if:** the spill answers the mark, misses the ally, heals the target twice, or no fire. *Built with `STARCHILD_SPILL_TECH` and `Projectile_Arcana_Inner_Spell_Outpouring_Sunburn` (Owner 2026-12-09).*
- **Result:** pass

### L1.19 · Rising Tide heals now and over two turns, and chills attackers
- **Rule:** SC6, SC33; SPEC §4
- **Steps:** Hymn of the Moon; cast Rising Tide on an ally; let an enemy attack them.
- **Expected:** 1d4 + modifier now, 1d4 at the start of each of the next 2 turns; the attacker loses 3 m of movement for 1 turn; the pulses never answer a mark. The attacker shows *Ray of Frost* (vanilla) and has 3 m less on its next turn.
- **Fails if:** no tide, a pulse consumes a mark, or the attacker isn't slowed on its next turn. *If the slow ends before the attacker's next turn, plan B: apply it for 2 turns.*
- **Result:** pass

### L1.20 · She carries no mark herself before level 8
- **Rule:** SC12; SPEC §2
- **Steps:** Let the Starchild drop below half.
- **Expected:** no *Dusk* on her.
- **Fails if:** she gets a mark.
- **Result:** pass

### L1.21 · Nothing of the 3.1 kit is left
- **Rule:** SC46, OR-62; SPEC §0
- **Steps:** Open her spellbook, passives and the level-up screens 1–12 (`dump_progression.pl` for the levels not played).
- **Expected:** no Starcall, Astral Infusion, Rejuvenation, Lunar Wisp, Lunar Aegis, Solar Purge, Stellar Anchor, Equinox, Star Radiance, Wish, Final Spark, Lucent Singularity, Moon Gravity, Starbreath, Stellar Grace, Astral Fortitude, Moonlit / Sunlit.
- **Fails if:** any of them appears.
- **Result:** pass

### L1.22 · Marks out of combat, and a mark outlives the fight
- **Rule:** SC8, SC10; SPEC §2 (Owner 2026-12-13)
- **Steps:** Out of combat, let an ally lose HP to below half (a fall, a trap, a hostile surface). Then mark an ally in a fight and end the fight with them still below half. Then heal one of them above half out of combat.
- **Expected:** *Dusk* appears out of combat on the downward crossing; the in-combat mark stays after the fight ends; healing above half lifts it, from any source; a long rest (back to full HP) leaves no mark. An ally far from her in the party is marked too.
- **Fails if:** no mark out of combat, the mark vanishes when the fight ends, or a mark survives a rise above half.
- **Result:** pass

### L1.23 · Every Outpouring heals one ally and costs once
- **Rule:** SC33; SPEC §4 (QA notes 2026-12-13: two allies healed, 10% taken twice)
- **Steps:** Two allies side by side, both hurt. Without Afterglow, cast each Outpouring (one Hymn a day: Lodestar Balm, Noonday Pour, Rising Tide) on one of them, five times each; read the combat log.
- **Expected:** each cast heals the chosen ally once (Noonday Pour also spills on the other, L1.18); her HP drops by 10% once per cast; Rising Tide's tide is only on the chosen ally.
- **Fails if:** the other ally gets the main heal or the tide, or the cost is paid twice.
- **Result:** pass

### L1.24 · Noonday Pour burns each enemy once
- **Rule:** SC6, SC42; SPEC §4 (QA notes 2026-12-13: the fire hit twice)
- **Steps:** Hymn of the Sun; two allies within 3 m of each other and an enemy next to the target; cast Noonday Pour on one ally.
- **Expected:** the enemy takes 1d4 Fire once (2d4 from level 7); the other ally gets the spill once.
- **Fails if:** two fire hits on the same enemy, or two spills on the same ally.
- **Result:** pass

### L1.25 · Sunspark: 1d8 on the target, sparks only on the enemies beside it
- **Rule:** SC35; SPEC §3 (Owner 2026-12-13: never the target again, never allies)
- **Steps:** Hymn of the Sun; an enemy with another enemy and an ally within 2 m of it; hit it with Sunspark. Then miss once.
- **Expected:** the target takes 1d8 Radiant once and is slowed; the other enemy takes 1d4 Radiant; the ally takes nothing. A miss gives no sparks.
- **Fails if:** the target is hit two or three times, the ally takes damage, or the enemy beside gets nothing.
- **Result:** pass

## Level 2 — Lantern, Hesperus

**Setup:** level 2, Hymn sung.

### L2.1 · Lantern gives its light and +1 to two skills
- **Rule:** SC27, SC36; SPEC §5
- **Steps:** Out of combat, one day each Hymn: cast Wayfinder, Noonlight, Moonshadow; check the skills of her and an ally within 6 m.
- **Expected:** Wayfinder medium light, +1 Perception and Investigation; Noonlight the largest light, +1 Insight and Persuasion; Moonshadow a dim small light, +1 Deception and Sleight of Hand; until a long rest. Light radius 7.5 m / 15 m / 3 m (Owner 2026-12-10). The ally shows the light's name (`STARCHILD_LANTERN_<X>_ALLY`) only within 6 m, and loses it on walking away. Each light is greyed out without its Hymn; a second Lantern replaces the first.
- **Fails if:** wrong skills, no light, the ally doesn't get it (or keeps it far away), or the ally becomes a light too. *Watch the overhead text on the ally when walking in and out of the 6 m: if it repeats too often, drop `ForceOverhead` from the ally status.*
- **Result:** pass

### L2.2 · Lantern goes out in combat and comes back after
- **Rule:** SC27; SPEC §5 (P8)
- **Steps:** With Lantern on, start a fight; end it.
- **Expected:** the light and the bonus are gone during the fight and back when it ends. Built with `ARCANA_Starchild_Lantern`: removed on her `EnteredCombat`, back on her `LeftCombat`, the same light. Also: let her fall in the fight (Downed or dead) and end it; the light comes back only if she is alive and left the fight standing or revived. Long rest after: the light is gone.
- **Fails if:** the bonus works in combat, or doesn't come back.
- **Result:** pass

### L2.3 · Lantern can't be cast in combat
- **Rule:** SC27; SPEC §5
- **Steps:** In a fight, open Lantern.
- **Expected:** greyed out.
- **Fails if:** castable.
- **Result:** pass

### L2.4 · Hesperus lights the evening star with 2 charges
- **Rule:** SC35; SPEC §6 (P1)
- **Steps:** In a fight, cast Hesperus (the child of the day).
- **Expected:** the card casts (a `Shout` child of a container); *Hesperus* shows on her until combat ends (2 uses, no more than 1 a round; the count is the hidden `STARCHILD_HESPERUS_SPENT`, so no number shows). The card is greyed out while *Hesperus* is on. Cast out of combat, it stays until a fight ends or a long rest.
- **Fails if:** the child can't be cast, or no status.
- **Result:** pass

### L2.5 · An ally falling into Dusk offers the reaction, and it answers the mark
- **Rule:** SC35; SPEC §6 (P9)
- **Steps:** With *Hesperus*, let an ally within 18 m fall below half on an enemy's turn; accept the reaction.
- **Expected:** 1d6 + modifier on the ally; *Dusk* consumed; one charge left. The reaction is offered when the mark lands; not when she herself is marked. Since 2026-12-13 the condition reads the mark with `HasStatus` (it never fired with `StatusId`): note whether it is also offered when another status lands on an ally already marked (a known trade-off, not a fail). **Check the modifier:** the heal is cast by `UseSpell` from the reaction; if it comes without the modifier, plan B is `IntelligenceModifier`. The reaction does not take her first heal of the turn (Starfall / Eclipse, L7).
- **Fails if:** no reaction offered, or the mark stays.
- **Result:** pass

### L2.6 · After two answers Hesperus has no more charges
- **Rule:** SC35; SPEC §6
- **Steps:** Two allies fall into Dusk in the same round, then a third in a later round, then a fourth.
- **Expected:** one reaction in the first round (1 a round); the third fall is answered (second use) and *Hesperus* leaves her; the fourth gets no reaction. Casting the card again gives 2 new uses.
- **Fails if:** a third reaction.
- **Result:** pass

### L2.7 · Evening Star, Last Ray and Moonrise
- **Rule:** SC35; SPEC §6
- **Steps:** One day each Hymn, trigger the reaction.
- **Expected:** the three children read Evening Star, Last Ray and Moonrise (the container stays Hesperus); Evening Star 2d6 + modifier; Last Ray also heals allies within 3 m 1d4; Moonrise heals 1d6 + modifier now and 1d4 at the ally's next turn start (a 1-turn tide, `STARCHILD_TIDE_1`; 2 / 3 from levels 5 / 9; Owner 2026-12-10), and a hit on the ally chills the attacker meanwhile. From level 5 / 9 the base is 2d6 / 3d6.
- **Also:** only the current Hymn's reaction is offered when the mark lands; in the reaction panel the other two are greyed out (since 2026-12-13 each interrupt checks its Hymn).
- **Fails if:** a child does another's effect, or a reaction of another Hymn is offered.
- **Result:** pass

### L2.8 · Last Ray heals the chosen ally once and spills once
- **Rule:** SC35; SPEC §6 (2026-12-13: `AreaRadius` removed, the spill moves to the Story)
- **Steps:** Hymn of the Sun; two allies within 3 m of each other, both hurt; the first falls into Dusk and Hesperus answers with Last Ray. Read the combat log.
- **Expected:** the marked ally gets the main heal (1d6 + modifier) once and loses the mark; the other ally gets 1d4 once and keeps any mark of their own; one Hesperus charge spent.
- **Fails if:** the other ally gets the main heal, loses their mark, or either heal comes twice; or no spill at all.
- **Result:** pass

## Level 3 — The Awakening, First Star, The Great Star, Cleansing Rain

**Setup:** level 3 (slot L2), Hymn sung, the reference fight.

### L3.1 · The Awakening passive names the tiers and the countdown starts at 3
- **Rule:** SC17, SC38 (D8); SPEC §19
- **Steps:** Read *17 - The Star: Awakening*; start a fight.
- **Expected:** the passive reads like the other Awakening passives (the rule, "Each goal you reach awakens one more tier", then Level 3: 3 answers — First Star and The Great Star; Level 7: 5 — Starfall; Level 12: 8 — Eclipse; the Awakening Progress line); *Awakening Progress* shows 3 to go.
- **Fails if:** old names, or no countdown.
- **Result:** pass

### L3.2 · Answering Dusk counts 1
- **Rule:** SC17; SPEC §2, §19
- **Steps:** Answer one ally's *Dusk* with Outpouring, with a heal that lifts them above half (the usual case), and once with one that does not.
- **Expected:** the countdown drops by 1 each time. (Before 2026-12-13 a heal that lifted the ally above half lost the answer: the mark came off before the goal read it.)
- **Fails if:** no change, or 2.
- **Result:** pass

### L3.3 · Three answered marks wake First Star and create The Great Star
- **Rule:** SC16, SC38; SPEC §19
- **Steps:** Answer marks until the count reaches 3.
- **Expected:** *Awakened I* shows; The Great Star appears among her spells for this fight.
- **Fails if:** nothing at 3, or it wakes earlier.
- **Result:** pass

### L3.4 · Undying Hope keeps the first falling ally at 1 HP in Dusk
- **Rule:** SC18, SC39 (D2); SPEC §19 (P12)
- **Steps:** At Tier I, let an ally take a blow that would drop them to 0.
- **Expected:** they stay at 1 HP carrying *Dusk*; a second ally falling later in the fight is Downed normally. As built (19a): the hope goes to every ally in her fight when Tier I wakes (not her); **P12**: check the mark is still there once the ally stands (if the game reports the catch as Downed, the goal marks again when the ally rises).
- **Fails if:** Downed, no mark, or it happens twice.
- **Result:** pass

### L3.5 · The Great Star heals the lowest marked ally on the cast and on her next turn
- **Rule:** SC41 (D4); SPEC §19 (P13; 2026-12-13: the goal picks the answer by level, `_Answer` … `_Answer_11`)
- **Steps:** Two allies marked at different HP; cast The Great Star; pass to her next turn.
- **Expected:** on the cast, the ally with fewer HP is healed with Lodestar Balm at slot 2 (2d10 + modifier) and answered (the mark stays while that ally is still below ½); at her next turn start, the lowest marked ally again; no slot spent; the countdown counts each; her action and bonus action stay free. As built (19a): casting the card takes her **action** (SC44: set-up cards on the action) — **Owner: confirm, or make the cast free**; the answers take nothing. **P13**: the answer is cast by the goal with `UseSpell` at her turn start; check it lands, heals with her modifier and counts. "Fewest hit points" is absolute HP.
- **Fails if:** the wrong ally, a slot spent, no second heal, or it uses another Hymn's heal.
- **Result:** pass

### L3.6 · The Great Star does nothing when no ally is marked
- **Rule:** SC41; SPEC §19
- **Steps:** Cast it with no ally marked.
- **Expected:** no heal; the star still shines for its 2 turns and heals if someone falls into a mark before her next turn.
- **Fails if:** an unmarked ally is healed.
- **Result:** pass

### L3.7 · Cleansing Rain on an unmarked ally removes the short list only
- **Rule:** SC35; SPEC §7 (Owner 2026-12-10: "one condition" = the vanilla Lesser Restoration list)
- **Steps:** An unmarked ally Poisoned, Blinded and Frightened; cast Cleansing Rain.
- **Expected:** Poisoned and Blinded removed (the short list: poison, disease, paralysis, blindness, Astarion's weakness); Frightened stays; no heal.
- **Fails if:** Frightened removed, a short-list condition stays, or a heal.
- **Result:** pass

### L3.8 · On a marked ally, Cleansing Rain removes every condition, heals and answers
- **Rule:** SC35; SPEC §7
- **Steps:** The same with the ally in *Dusk*.
- **Expected:** every listed condition removed, 2d4 + modifier healed, *Dusk* consumed, the countdown counts 1. An ally in Wild Shape or disguised keeps the form (SG_Polymorph is off the list, Owner 2026-12-10).
- **Fails if:** any part is missing.
- **Result:** pass

### L3.9 · Cleansing Rain: short-rest cooldown and its three children
- **Rule:** SC35; SPEC §7
- **Steps:** Cast it twice in a day; one day each Hymn.
- **Expected:** greyed out until a short rest; Starwater heals 2d8 + modifier; Sunshower takes the short list off the other allies within 3 m (never their mark); Moondew stops the removed conditions returning for 2 turns (`STARCHILD_MOONDEW` for the short list unmarked, `STARCHILD_MOONDEW_FULL` for the whole list marked: try to re-apply Poisoned and, on the marked one, Frightened).
- **Fails if:** castable twice, or a child does another's effect.
- **Result:** pass

### L3.10 · Outpouring at slot 2 heals with two dice
- **Rule:** SC33; SPEC §4
- **Steps:** Cast Lodestar Balm at slot 2 on an ally in *Dusk*.
- **Expected:** 2d10 + modifier + 2d4.
- **Fails if:** one die each.
- **Result:** pass

### L3.11 · Sunshower cleanses the neighbours like the target and answers once
- **Rule:** SC35; SPEC §7 (2026-12-13: `AreaRadius` removed, the spill moves to the Story); Owner 2026-12-13 (round 4): "Igual ao alvo"
- **Steps:** Hymn of the Sun; (a) two allies within 3 m, both Poisoned, neither marked: cast Sunshower on one. (b) Two allies within 3 m, both Petrified (debug spell), one in Dusk: cast Sunshower on the marked one.
- **Expected:** (a) both lose Poisoned (the short list). (b) the marked ally is cleansed of every condition, healed once and answered; the other also loses Petrified (the Solar Purge list) but keeps any mark and gets no main heal; the Star count rises by one (one answer).
- **Fails if:** (b) the other ally stays Petrified; (a) the other ally loses a condition outside the short list; the other ally is healed or answered, or the count rises by two.
- **Result:** pass

## Level 4 — Nightfall and Dawn (Outpouring rank II)

**Setup:** level 4; the level-up shows the feat and *Nightfall*.

### L4.1 · Below a quarter, Nightfall replaces Dusk
- **Rule:** SC10, SC37 (D1); SPEC §2, §8
- **Steps:** Let an ally drop below 25%.
- **Expected:** *Nightfall* replaces *Dusk*; never both. Needs `Arcana_Passive_Nightfall` (built 2026-12-10, highlighted in her passives; the progression grants it at level 4 from feature 20, until then add it by hand).
- **Fails if:** both, or still Dusk.
- **Result:** pass

### L4.2 · Her heal on Nightfall brings Dawn and counts 2
- **Rule:** SC8, SC33; SPEC §2
- **Steps:** Lodestar Balm on an ally in *Nightfall* at slot 2.
- **Expected:** 2d10 + modifier + 2d8; the mark gone; the countdown drops by 2.
- **Fails if:** the Dusk bonus, or counts 1.
- **Result:** pass

### L4.3 · Rising from Nightfall steps back to Dusk
- **Rule:** SC10; SPEC §2
- **Steps:** A potion brings an ally in *Nightfall* to 30%.
- **Expected:** *Dusk*.
- **Fails if:** Nightfall stays, or no mark.
- **Result:** pass

### L4.4 · Dawn doubles the Sun's spill and the Moon's pulses
- **Rule:** SC33; SPEC §4
- **Steps:** Noonday Pour, then (another day) Rising Tide on an ally in *Nightfall*.
- **Expected:** the spill is N×2d4; each tide pulse is N×2d4.
- **Fails if:** not doubled.
- **Result:** pass

### L4.5 · Undying Hope now leaves the ally in Nightfall
- **Rule:** SC39 (D2); SPEC §19
- **Steps:** As L3.4 at level 4.
- **Expected:** 1 HP and *Nightfall*.
- **Fails if:** Dusk.
- **Result:** pass

### L4.6 · The Dawn shows on an ally in Nightfall
- **Rule:** SC8; SPEC §8 (2026-12-13, QA round 5: the `STARCHILD_DAWN` status)
- **Steps:** Let an ally drop below 25%; heal them with Outpouring but keep them below 25%; then heal them above 25%, then above 50%. Read the Nightfall passive's text.
- **Expected:** *Dawn* appears over the ally with *Nightfall* and stays while they stay in Nightfall; it leaves when Nightfall steps back to Dusk, and does not come back on Dusk. The passive's *hit points* and *Dawn* open tooltips (Dawn's: "The Starchild's heal on this ally is a Dawn…").
- **Fails if:** no Dawn status, a Dawn on Dusk outside Dawnbringer, a Dawn left after Nightfall ends, or a tag without a tooltip.
- **Result:** pass

## Level 5 — Rekindle

**Setup:** level 5 (slot L3).

### L5.1 · Rekindle revives a dead ally at 10% in Nightfall
- **Rule:** SC35; SPEC §9
- **Steps:** Let an ally die (fail the death saves); cast Rekindle at slot 3 with the Sun or Moon Hymn (Nova is 15%).
- **Expected:** the card can target the corpse within 9 m (a `Target` spell, as vanilla `Target_RiseUndead_DeathShepherd`; if it can't, plan B is the 3.1 Starbreath form, a `Teleportation` spell with `OriginSpellProperties`); alive with 10% of maximum HP, carrying *Nightfall* (applied after `Resurrect` in the same functors: if the mark is missing, the order is the suspect), with no actions left this turn (Revivify's).
- **Fails if:** another amount, or no mark.
- **Result:** pass

### L5.2 · The next heal on the revived ally is a Dawn
- **Rule:** DESIGN §4.6; SPEC §9
- **Steps:** Outpouring on them.
- **Expected:** the Dawn bonus; counts 2.
- **Fails if:** plain heal.
- **Result:** pass

### L5.3 · Rekindle: long-rest cooldown and its three children
- **Rule:** SC35; SPEC §9
- **Steps:** Try a second cast; one day each Hymn.
- **Expected:** once per long rest; Nova revives at 15%; Phoenix Light also heals the other allies within 3 m 3d4 (answers no mark); New Moon gives a 3d4 tide (`STARCHILD_TIDE_3`) for 2 turns. At slot 4 / 6: 15% / 24% (Nova 20% / 24%), Phoenix Light 4d4 / 6d4, New Moon `_TIDE_4` / `_TIDE_6`.
- **Fails if:** castable twice, or a child does another's effect.
- **Result:** pass

### L5.4 · Comet at slot 3 deals 3d8
- **Rule:** SC35; SPEC §3
- **Steps:** Cast Comet at slot 3.
- **Expected:** 3d8 Radiant (+ the child's part).
- **Fails if:** fewer dice.
- **Result:** pass

### L5.5 · Phoenix Light revives one ally and spills once
- **Rule:** SC35; SPEC §9 (2026-12-13: `AreaRadius` removed, the spill moves to the Story)
- **Steps:** Hymn of the Sun; a dead ally with a living, hurt ally within 3 m (and a second dead ally nearby); cast Phoenix Light on the first dead ally.
- **Expected:** only the chosen ally revives (in Nightfall); the living ally gets 3d4 once; the second dead ally stays dead.
- **Fails if:** a second ally revives, or the living ally is healed twice or not at all.
- **Result:** pass

### L5.6 · Rekindle's texts: Nightfall tagged, the children give the percentage
- **Rule:** SPEC §9 (2026-12-13, QA round 5)
- **Steps:** Read Rekindle and its three children at slot 3, then at slot 6.
- **Expected:** Rekindle's *Nightfall* opens its tooltip; Nova says 15% (24% at slot 6), Phoenix Light and New Moon 10% (24%); *hit points* opens its tooltip in all three; the revived ally comes back with that share of their maximum and shows *Dawn* with *Nightfall*.
- **Fails if:** a number missing or different from the HP they come back with, or a tag without a tooltip.
- **Result:** pass

## Level 6 — Halo, Guiding Light

**Setup:** level 6 (slot L3).

### L6.1 · Halo gives +3 AC only while the ally is marked
- **Rule:** SC35; SPEC §10 (P10)
- **Steps:** Cast Halo (bonus action) on an ally above half; let them fall into *Dusk*; heal them above half.
- **Expected:** no AC bonus above half; +3 AC while in Dusk; gone again above half; lasts 3 turns; no Concentration. **P10:** the bonus sits behind `IF(HasStatus('STARCHILD_DUSK',context.Source) or ...)` in the status's Boosts; if it never shows (or shows above half), the context is the suspect.
- **Fails if:** the bonus ignores the mark, or Concentration is used.
- **Result:** pass — Mudou e funcionou.

### L6.2 · Starshield, Corona, Moon Ring
- **Rule:** SC35; SPEC §10
- **Steps:** One day each Hymn.
- **Expected:** Starshield +4 AC; Corona sets an enemy that hits the ally Burning for 2 turns; Moon Ring lasts 5 turns. Corona burns whether the ally is marked or not (Owner 2026-12-11), and the attacker burns, not the ally (`ApplyStatus(SWAP,BURNING,100,2)` from the hidden `Arcana_Passive_HaloCorona`). A second Halo replaces the first (one StackId).
- **Fails if:** a child does another's effect.
- **Result:** pass — Mudou e funcionou.

### L6.3 · Guiding Light heals a marked ally who hits the target
- **Rule:** SC35, SC42; SPEC §11
- **Steps:** Cast Guiding Light (action) on an enemy; a marked ally and an unmarked ally hit it.
- **Expected:** the marked ally regains 1d6 + modifier per hit; the unmarked ally nothing; 3 turns; no Concentration. No roll to mark. The heal goes to the ally who hit, not the enemy (`RegainHitPoints(SELF,...)` in the hidden `Arcana_Passive_GuidingLight`). **Check the modifier:** whose spellcasting modifier is added (hers, the ally's, or the enemy's); Owner 2026-12-11: test, then decide.
- **Fails if:** both heal, or neither.
- **Result:** pass — Mudou e funcionou.

### L6.4 · Polaris, Sun Dog, Moonpath
- **Rule:** SC35; SPEC §11 (P11)
- **Steps:** One day each Hymn; for Sun Dog, kill the marked enemy.
- **Expected:** Polaris 2d6 + modifier; Sun Dog's mark moves to the nearest living enemy with the turns left, and only once (the moved star is the plain *Guiding Light*; goal `ARCANA_Starchild_GuidingLight`, P11 plan B); Moonpath lasts 5 turns and the enemy loses 3 m.
- **Fails if:** a child does another's effect, or the mark doesn't move.
- **Result:** pass — Mudou e funcionou.

## Level 7 — Starfall, Elpis' Jar

**Setup:** level 7 (slot L4); reach Tier II (5 answered) in the fight.

### L7.1 · Starfall: the first heal of the turn passes the Hymn's condition to the ally's next hit
- **Rule:** SC18, SC34; SPEC §19
- **Steps:** At Tier II, Hymn of the Stars: Outpouring on an ally; the ally hits an enemy within 2 turns.
- **Expected:** the enemy is *Dazzled* (−1d4 to attack rolls) for 1 turn; no extra damage.
- **Fails if:** no condition, or damage.
- **Result:** pass

### L7.2 · The Moon slows and the Sun burns
- **Rule:** SC34; SPEC §19
- **Steps:** As L7.1 with the Moon, then the Sun.
- **Expected:** Moon: half movement for 2 turns; Sun: Burning for 2 turns.
- **Fails if:** another condition.
- **Result:** pass

### L7.3 · Only the first single-ally heal of the turn passes a condition
- **Rule:** SC19; SPEC §4, §19 (P7)
- **Steps:** Two heals on single allies in one turn (Outpouring, then Cleansing Rain); next turn heal again.
- **Expected:** only the first heal passes; the next turn's first heal passes again. As built (19b): Outpouring, Hesperus, Cleansing Rain and Rekindle carry it (Owner 2026-12-13); a Hesperus that answers on an enemy's turn spends the gate until her turn starts. Starfall needs the Tier II status (Awakened II), not only level 7: below the goal nothing passes.
- **Fails if:** both pass, or the next turn's doesn't.
- **Result:** pass

### L7.4 · Area heals never pass a condition
- **Rule:** SC19, SC42; SPEC §19
- **Steps:** As the first heal of a turn, cast Elpis' Jar.
- **Expected:** no ally carries a Starfall condition.
- **Fails if:** one does.
- **Result:** skipped

### L7.5 · Elpis' Jar heals every ally within 18 m and answers every mark
- **Rule:** SC35; SPEC §12
- **Steps:** One ally in *Nightfall*, one in *Dusk*, one unmarked; cast the jar at slot 4 (bonus action).
- **Expected:** each 4d4 + modifier; the Nightfall ally + 4d8, the Dusk ally + 4d4; both marks consumed; the countdown counts 3. She is healed too (4d4 + modifier) and, if marked herself (level 8), keeps her mark (Owner 2026-12-11). An area heal: it passes no Hymn condition (L7.4). The card is cast on herself (a container of `Shout` children, as Hesperus).
- **Fails if:** a mark stays, or the bonuses are wrong.
- **Result:** pass

### L7.6 · Elpis' Jar: once per combat and its three children
- **Rule:** SC35; SPEC §12
- **Steps:** Try a second cast; one day each Hymn.
- **Expected:** once per combat; Wishing Star +4d4 on marked allies; Midsummer reaches 30 m and its base heal is 4d6 + modifier for everyone, marked allies adding their answer on top (Owner 2026-12-11); Harvest Moon leaves a 1d6 tide (`STARCHILD_TIDE_HARVEST`, the tide's chill included) for 2 turns on every ally healed. At slot 6 each N is 6.
- **Fails if:** castable twice, or a child does another's effect.
- **Result:** pass

### L7.7 · Starfall from Hesperus, Cleansing Rain and Rekindle (riders in the Story)
- **Rule:** SC18, SC34; SPEC §19 (2026-12-13: the riders and the first-heal gate moved from the spells to `ARCANA_Starchild_Outpouring`)
- **Steps:** At Tier II: on one turn make the first heal Cleansing Rain (any child) on an ally, then cast Outpouring on another; on another turn Rekindle; off her turn, a Hesperus answer as the first heal since her last turn. After each, the healed ally hits an enemy.
- **Expected:** the first heal of the turn passes the Hymn's condition (Stars *Dazzled*, Sun burn, Moon slow); the second heal passes nothing; Cleansing Rain still removes the short list (and, on a marked ally, every condition); heals unchanged.
- **Fails if:** no condition from the first heal, a condition from the second, or a heal or cleanse missing.
- **Result:** pass

## Level 8 — Light in the Dark (Outpouring rank III)

**Setup:** level 8; the level-up shows the feat and *Light in the Dark*.

### L8.1 · She falls into Dusk herself
- **Rule:** SC12, SC37 (D3); SPEC §13
- **Steps:** Let the Starchild drop below half, then below a quarter.
- **Expected:** *Dusk*, then *Nightfall* on her.
- **Fails if:** no mark on her.
- **Result:** pass

### L8.2 · While she is marked her heals add her modifier, and her own mark stays
- **Rule:** SC12, SC36; SPEC §13
- **Steps:** Marked, she heals an unmarked ally (Outpouring), then herself (Elpis' Jar or Cleansing Rain; Outpouring can't target her).
- **Expected:** the ally's heal is + her modifier (a second number, `RegainHitPoints(SpellCastingAbilityModifier)`; on Outpouring, Hesperus, Cleansing Rain on a Dusk ally and Elpis' Jar, not on the Sun's spill, the tides or Phoenix Light, Owner 2026-12-11); healing herself never consumes her mark (only rising above the threshold clears it).
- **Fails if:** no bonus, or her mark is consumed by her heal.
- **Result:** pass

### L8.3 · The bonus never adds to a Dawn
- **Rule:** SC12, SC36; SPEC §13
- **Steps:** Marked, she heals an ally in *Nightfall*.
- **Expected:** the Dawn heal only, without + modifier.
- **Fails if:** both bonuses.
- **Result:** pass

## Level 9 — Tether, Stillness

**Setup:** level 9 (slot L5).

### L9.1 · Tether pulls an ally 9 m toward her without opportunity attacks
- **Rule:** SC35, SC44; SPEC §14
- **Steps:** An ally 15 m away next to an enemy; cast Tether (action).
- **Expected:** the ally slides 9 m toward her; the enemy gets no opportunity attack. The pull is the Shelter's form (`Force(-9,OriginToEntity,Friendly)`, proven in game for 5 m); a Large ally may move less.
- **Fails if:** no pull, or an opportunity attack.
- **Result:** pass

### L9.2 · A marked ally is freed from Stunned, Restrained and Paralysed
- **Rule:** SC35; SPEC §14
- **Steps:** Tether a marked, Restrained ally; another day a Stunned one.
- **Expected:** the condition ends; an unmarked ally keeps it.
- **Fails if:** the condition stays on a marked ally.
- **Result:** pass

### L9.3 · Tether and Outpouring the same turn
- **Rule:** SC44 (D5); SPEC §14
- **Steps:** Tether a marked ally (action), then Outpouring on them (bonus action).
- **Expected:** both cast in one turn; the heal answers the mark.
- **Fails if:** Tether takes the bonus action.
- **Result:** pass

### L9.4 · Starline, Solar Wake, Undertow
- **Rule:** SC35; SPEC §14
- **Steps:** One day each Hymn.
- **Expected:** Starline +2 AC until the ally's turn; Solar Wake sets enemies next to the start Burning for 2 turns; Undertow halves their movement for 2 turns. "Next to the start" is 2 m around the ally before the pull; the ally and other allies are never burnt or slowed.
- **Fails if:** a child does another's effect.
- **Result:** pass — Mudei para 3 m.

### L9.5 · Stillness silences, then restrains, and shields marked allies
- **Rule:** SC35; SPEC §15
- **Steps:** Cast Stillness on a group of enemies, one of them next to a marked ally.
- **Expected:** enemies inside are Silenced; those still inside at the end are Restrained for 1 turn unless they save; attacks from inside at a marked ally have Disadvantage. Owner 2026-12-11: an enemy who walks out early also makes the save (the 3.1 Equinox form). **Check the save DC:** it comes from the summoned zone (`SourceSpellDC()`); if it is not hers, decide a plan B. The zone lasts 1 turn without Concentration.
- **Fails if:** any part is missing.
- **Result:** pass

### L9.6 · Fixed Stars, High Noon, Midnight
- **Rule:** SC35; SPEC §15
- **Steps:** One day each Hymn.
- **Expected:** Fixed Stars gives Disadvantage on the Restrain save; High Noon's zone is 9 m; Midnight's Silence lasts 1 turn longer.
- **Fails if:** a child does another's effect.
- **Result:** skipped

## Level 10 — Long Twilight, Flare

**Setup:** level 10 (slot L5).

### L10.1 · Long Twilight brings Dusk at two thirds
- **Rule:** SC35; SPEC §2, §16
- **Steps:** Cast Long Twilight; an ally within 6 m drops from 70% to 60%.
- **Expected:** *Dusk* at 60%; an ally outside the area at 60% has none; 3 turns. She is in the area too (`Ally()`); the goal reads the status at each HP change (66.7%).
- **Fails if:** no mark, or the area is ignored.
- **Result:** pass

### L10.2 · Blue Hour, Golden Hour, Long Night
- **Rule:** SC35; SPEC §16
- **Steps:** One day each Hymn.
- **Expected:** Blue Hour: Nightfall below a third; Golden Hour: 9 m; Long Night: 4 turns.
- **Fails if:** a child does another's effect.
- **Result:** pass

### L10.3 · Flare burns enemies and answers marked allies in the area
- **Rule:** SC35, SC43 (D7); SPEC §17
- **Steps:** At slot 5, cast Flare on enemies with a marked ally inside the 3 m radius.
- **Expected:** enemies 5d6 Fire (half on a DEX save) and Burning for 2 turns; the marked ally 5d4 + modifier, mark answered and counted; the ally takes no fire. As built (Flame Strike's form): Burning only on a failed save ("possibly", D24); the marked ally rolls the save too (the area rolls for everyone) but is healed either way; Light in the Dark adds nothing here (an area answer). At level 11 the `_6`: 6d6 / 6d4 + modifier.
- **Fails if:** the ally is burned, or not answered.
- **Result:** pass

### L10.4 · Supernova, Solar Flare, Moonburn
- **Rule:** SC35; SPEC §17
- **Steps:** One day each Hymn.
- **Expected:** Supernova +3d6 on the centre target; Solar Flare radius 5 m; Moonburn Burning 3 turns and half movement 1 turn. Supernova's +3d6 is an inner explosion of 1 m at the point (its own DEX save): aim it at a creature. Moonburn's slow is `STARCHILD_UNDERTOW`, on the burnt only.
- **Fails if:** a child does another's effect.
- **Result:** pass

## Level 11 — Dawnbringer

**Setup:** level 11 (slot L6).

### L11.1 · Dawnbringer: the same turn, Outpouring on Dusk is a Dawn
- **Rule:** SC40, SC44 (D6); SPEC §18
- **Steps:** Cast Dawnbringer (action); Outpouring (bonus action) on an ally in *Dusk*.
- **Expected:** the Dawn bonus (6d8 at slot 6); the mark consumed; the countdown counts 2 (Owner 2026-12-13). The Hymn's peak comes too (Noonday Pour's Dawn spill, Rising Tide's TIDE_2N). Also check Hesperus, Cleansing Rain, Elpis' Jar and Flare on a Dusk ally: answered as Nightfall (counted 2); Light in the Dark adds nothing to a Dawn.
- **Fails if:** the Dusk bonus.
- **Result:** pass

### L11.2 · Dawnbringer lasts 3 turns, no Concentration, once per long rest
- **Rule:** SC40; SPEC §18
- **Steps:** Count its turns; cast a Concentration spell meanwhile; try a second cast.
- **Expected:** 3 turns; no Concentration; once per long rest.
- **Fails if:** any differs.
- **Result:** pass

### L11.3 · Daystar, Sunrise, Moonset
- **Rule:** SC35; SPEC §18
- **Steps:** One day each Hymn.
- **Expected:** Daystar Dawn +6d4 (Hesperus +4d4); Sunrise (Owner 2026-12-13): the Sun's spill heals +N×1d4 (Noonday Pour, Sunshower, Last Ray; same radius); Moonset: 4 turns.
- **Fails if:** a child does another's effect.
- **Result:** pass

### L11.4 · Flare at slot 6
- **Rule:** SC43 (D7); SPEC §17
- **Steps:** Cast Flare at slot 6 with a marked ally inside.
- **Expected:** 6d6 Fire; the ally 6d4 + modifier.
- **Fails if:** 5 dice.
- **Result:** pass

### L11.5 · Dawnbringer shows the Dawn on allies in Dusk
- **Rule:** SC40; SPEC §8, §18 (2026-12-13, QA round 5)
- **Steps:** An ally in *Dusk*; cast Dawnbringer; wait for it to end.
- **Expected:** *Dawn* appears over the Dusk ally when Dawnbringer starts and leaves when it ends; an ally in Nightfall keeps theirs.
- **Fails if:** no Dawn during Dawnbringer, or one left after it ends.
- **Result:** pass

## Level 12 — Eclipse

**Setup:** level 12 (slot L6); reach Tier III (8 answered).

### L12.1 · Eclipse: the first heal is focused, radiant and tidal, and passes all three conditions
- **Rule:** SC16, SC19; SPEC §19
- **Steps:** At Tier III, the first single-ally heal of the turn; the ally hits an enemy.
- **Expected:** the heal also spills (Sun) and leaves a tide (Moon); the enemy hit is Dazzled, half movement and Burning. As built (19b): the heal gains the shapes of the two Hymns she is not singing, at the card's slot level N (Hesperus 4): Stars +N x 1d4 on the target; Sun N x 1d4 to the allies within 3 m (not the target, not her) and 2d4 Fire to enemies there; Moon the tide (STARCHILD_TIDE_N, 2 turns). **P14:** check the spill skips the target (the explosion may land after the tech status is gone) and that Cleansing Rain still lifts every condition on a marked ally (STARCHILD_RAIN_CLEANSE, a status that cleanses on apply).
- **Fails if:** a shape or a condition is missing, or it happens on the second heal.
- **Result:** pass

### L12.2 · At level 12 each condition lasts one turn longer
- **Rule:** SC34; SPEC §19
- **Steps:** As L7.1 and L7.2.
- **Expected:** Dazzled 2 turns; half movement and Burning 3 turns.
- **Fails if:** the level-7 durations.
- **Result:** pass

### L12.3 · The Great Star stays the Stars' heal
- **Rule:** SC16, SC41; SPEC §19
- **Steps:** At Tier III with the Hymn of the Sun, cast The Great Star.
- **Expected:** Lodestar Balm at slot 6, no spill, no tide.
- **Fails if:** another Hymn's shape.
- **Result:** pass

### L12.4 · Eclipse from Hesperus, Cleansing Rain and Rekindle spills once
- **Rule:** SC16, SC19; SPEC §19 (2026-12-13: the Eclipse spill moves to the Story; later the same day every first-heal rider of these cards)
- **Steps:** At Tier III, Hymn of the Stars or the Moon; two allies within 3 m. Make the first heal of a turn a Hesperus answer (Moonrise or Hesperus); on another turn Cleansing Rain Starwater / Moondew; on another Rekindle Nova / New Moon (slot 6).
- **Expected:** each first heal spills N x 1d4 on the other ally once (Hesperus 4, Cleansing Rain and Rekindle at their slot) and 2d4 Fire on enemies there; the chosen ally is not hit by their own spill; the second heal of the turn spills nothing.
- **Fails if:** no spill, two spills, the chosen ally gets the spill, or the second heal spills.
- **Result:** pass

## Any level — full run

| Test | Level | Expected | Result |
|---|---|---|---|
| Level map | 1–12 | The level-up screens match DESIGN §9; feats at 4 and 8 | pending |
| The Hymns are equal (V3) | 7 | Sun day vs Stars day in the same fight: each wins its own fight | pending |
| Waiting for Nightfall (V1) | 5 | Both answering Dusk and waiting happen; waiting sometimes costs an ally | pending |
| The Awakening wakes in danger (V2) | 3–7 | It wakes in hard fights, not in easy ones | pending |
| Dawnbringer (V5) | 11 | A strong close, not "every Dusk a Dawn" all fight | pending |
| The Great Star (V6) | 3–6 | Saves a fight once; not the strongest heal of the day | pending |
| Eclipse (V4) | 12 | Feels like the peak; doesn't decide the fight alone | pending |
| Texts | all | Every name and tooltip matches `01_texts.md`; no 3.1 name | pending |
| Console edition | all | Every rule above without Script Extender | pending |
| PC deck | all | The 13 containers enter the deck as one card each (Cleansing Rain, Rekindle, Elpis' Jar and Dawnbringer one copy, the others three); a container in hand lights the child of the Hymn she sings; The Great Star comes to the hand at Tier I; Sing a Hymn is never locked in combat (bonus action while Unsung), Lantern is; the Lua suite passes (offline 2026-12-13: 139 / 0) | pending |

**Qualitative questions** after each session (`27.06`): *Which Hymn did you sing, and why that day? When did you wait
for Nightfall instead of answering Dusk? Did a fallen ally ever cost you the mark? What would you call its signature?*

## Appendix — earlier drafts (superseded by the level tests above)

Kept as history; the level tests win where they differ.

### Probes — stage 1 (prepared, never applied)

Before (this section): Stage 1 of ARC-0025 is applied (a [fechado] ARC-0025 message), the Story is compiled and log.txt shows 0 error(s), 0 warning(s). · Load a save with the party; the probe spells ("Probe: …") are added to every player character on load. · Any class and level. Probes are throwaway: stage 2 removes them. · Write down what you see for each probe, even when it fails: every probe has a plan B.

**Setup:** The party out of combat, then a small fight for P2, P3, P5 and P6.

#### P1 · A container child locked by a status

- **Rule:** SPEC_ARC-0025 P1 (containers locked by the Hymn, SC22)
- **Steps:** Cast Probe: Sing A, open Probe: Container; cast Probe: Sing B, open it again
- **Expected:** With Probe Hymn A on, Child A is castable and Child B is greyed out; with Hymn B the opposite. Casting Sing B replaces Hymn A (one icon only)
- **Fails if:** Both children are castable, or both greyed, or the container does not open, or both Hymn icons show.
- **Result:** —

#### P2 · Marks on a downward crossing

- **Rule:** SPEC_ARC-0025 P2 (Dusk and Nightfall, SC10, SC11)
- **Steps:** In a fight, let an ally take damage past 50% and 25%, then heal them up step by step; also let one be Downed
- **Expected:** Below 50% HP the character shows Probe Dusk; below 25% Probe Nightfall replaces it; healed to 25-49% it is Probe Dusk again; above 50% the mark is gone; when Downed the mark is gone
- **Fails if:** No mark, both marks at once, a mark that stays above 50%, or a mark on a Downed character.
- **Result:** —

#### P3 · A one-turn gate with TickType StartTurn

- **Rule:** SPEC_ARC-0025 P3 (the first-heal gate, SC19)
- **Steps:** In a fight, cast Probe: Gated on your turn, try again, end the turn, watch it through the round
- **Expected:** After one cast Probe Gate shows and Probe: Gated is greyed out for the rest of your turn and through the enemies' turns; at the start of your next turn the gate is gone and the spell works again
- **Fails if:** The gate disappears at the end of your own turn, or never disappears.
- **Result:** —

#### P4 · Pull an ally

- **Rule:** SPEC_ARC-0025 P4 (Tether, SC20)
- **Steps:** Cast Probe: Pull on an ally standing next to an enemy, 10-15 m from you
- **Expected:** The ally slides about 9 m toward you and takes no opportunity attack
- **Fails if:** The ally doesn't move, is pushed away, or is hit by an opportunity attack.
- **Result:** —

#### P5 · A light that switches its bonus off in combat

- **Rule:** SPEC_ARC-0025 P5 (Lantern, SC27)
- **Steps:** Cast Probe: Lantern, check the sheet, then start a fight and check again
- **Expected:** You give off light about 12 m around you; out of combat the character sheet shows Perception +1; in combat the +1 is gone and the light stays
- **Fails if:** No light, the +1 stays in combat, or the light goes out in combat.
- **Result:** —

#### P6 · Undying Hope leaves Nightfall

- **Rule:** SPEC_ARC-0025 P6 (Undying Hope into Nightfall, SC18)
- **Steps:** Cast Probe: Undying on an ally, then let an enemy bring them to 0
- **Expected:** When the ally would be Downed they stay up at 1 HP with Probe Nightfall on, and the mark stays
- **Fails if:** The ally goes Downed, gets more than 1 HP, or ends without Probe Nightfall.
- **Result:** —

### Appendix — TC_ARC-0023 (design-stage draft, verbatim)

Header of the original file:

```
id: 61.02/Starchild/TC_ARC-0023
owner: QA Lead
source: 21.04/Starchild/DECISIONS.md SC0–SC32 · REFINE_Starchild.md · DESIGN.md §4, §13, §15 · 05.02/Starchild.md · 22.05/Starchild.md
reviewed: 2026-10-17 ARC-0023 — created (propagation, 00.08); 2026-10-17 ARC-0025 — R1–R4 sizes (SC33–SC36): no change; 2026-12-15 ARC-0025 — DoD: played whole (89 of 89; SC48–SC53 were the rounds inside the playtest), no change
status: planned — part A probes run first in the build ticket (they decide the spec); parts B and C after the ARC-0023 build ships
```

#### TC_ARC-0023 · The Starchild — the Hymns, Dusk and Nightfall (SC0–SC32)

**Decision it informs:** close the Starchild build, or send a failing rule back to the Lead Class Designer; part A
decides the technical pattern of DESIGN §13 before the build writes the cards.
**Scenario:** console edition (no SE), a Starchild built through the real progression, the standard saves of `83.02`;
the PC (SE) edition where marked. Compile the Story after any apply. Values: `25` (`*_Starchild_*`). One rule per
test (DESIGN §15).

#### A · Probes (one rule each — run first, they decide the spec)

| # | Rule | Expected | Plan B if not |
|---|---|---|---|
| A1 | A container child locked by the Hymn (SC22) | With Hymn of the Sun only the Sun child is usable; the other two greyed out by `HasStatus('<HYMN>', context.Source)`; cost on the children | One spell per Hymn in three lists, swapped on Sing a Hymn |
| A2 | Unsung locks every child (SC23) | After a long rest, every child greyed out; Sing a Hymn usable in combat as a bonus action, once per long rest | — |
| A3 | Dusk on a downward crossing (SC10) | Ally from 60% to 40% → Dusk on the portrait; healed to 45% (still below half) → no new mark; dropped again after an answer → Dusk again only on a new crossing | Osiris reads the previous HP on HitpointsChanged |
| A4 | Nightfall replaces Dusk, one StackId (SC10) | 40% → 20%: Nightfall, no Dusk; healed to 30% by a potion → Dusk; to 55% → no mark | — |
| A5 | Downed clears the mark (SC11) | An ally in Nightfall drops to 0 → no mark; raised by her heal → a plain heal, no Dawn | — |
| A6 | The first-heal gate (SC19) | Two single-ally heals in one turn at Tier II: only the first passes the condition; the gate lasts until her next turn starts (`TickType StartTurn`) | A turn counter in Osiris |
| A7 | Undying Hope into Nightfall (SC18) | A blow that would drop an ally to 0 leaves them at 1 HP in Nightfall; once per fight | Death Ward then apply Nightfall from Osiris |
| A8 | Tether on an ally (DESIGN §13) | `Force(-3, OriginToEntity, …)` pulls the ally toward her; no opportunity attacks | A short teleport of the ally toward her |
| A9 | Lantern off in combat (SC27) | The Lantern status leaves when combat starts, or its bonus is inert in combat | An out-of-combat condition on the boosts |
| A10 | `gen_upcast_variants.pl` on containers | Upcast variants of each child generated, cost on the children, CardDB maps child → parent | Hand-written variants |

#### B · Rules after the build

| # | Rule | Expected | Plan B if not |
|---|---|---|---|
| B1 | Her heal answers the mark | Outpouring on Dusk: stronger than unmarked; the mark stays while the ally is below ½ and the next heal answers again; rank II on Nightfall: Dawn | — |
| B2 | Another healer never answers (DESIGN §4.8) | A potion or another caster's heal on a marked ally moves the thresholds only | — |
| B3 | The Sun's spill answers no mark (DESIGN §14 call) | Noonday Pour on the Fighter in Nightfall, the Rogue in Dusk nearby gets the spill and keeps Dusk | — |
| B4 | The Moon's tide pulses (DESIGN §4.3) | Pulses never answer a mark and never count as the first heal | — |
| B5 | Elpis' Jar answers every mark at once | Every Nightfall → Dawn, Dusk → strong, unmarked → plain; the Awakening counts each | — |
| B6 | Hesperus on the enemy's turn | An ally falls into Dusk → reaction heal answers it; the Awakening counts it | — |
| B7 | The Awakening count (SC17) | Answering Dusk counts 1, Nightfall 2; goals ‹3 / 5 / 8› count down on the COUNT status | — |
| B8 | Tier II condition by Hymn (SC18) | Stars: the enemy hit by the ally is Dazzled (−1d4 attack); Moon: half movement; Sun: Burning; no damage | — |
| B9 | Eclipse (SC19) | Tier III first heal joins all three shapes and passes all three conditions | — |
| B10 | Light in the Dark (SC12) | At level 10 she gets Dusk below half; her heals are stronger; her own mark is not consumed by heals; bonus + mark ≤ Dawn | — |
| B11 | Rekindle into Nightfall | The revived ally stands in Nightfall; the next heal brings Dawn | — |
| B12 | Long Twilight moves Dusk to ‹⅔› (Blue Hour: Nightfall to ‹⅓›) | An ally inside at 60% has Dusk | — |
| B13 | The level map (SC29) | `dump_progression.pl`: the rows of DESIGN §9.1; levels 4 and 8 empty; no Cosmic Omen, Stellar Anchor, Final Spark, Lucent Singularity | — |
| B14 | Names (SC32) | Every name in `32.01/Starchild.md` "after the build"; no Starcall, Astral Infusion, Rejuvenation, Equinox, Wish, Lucent Singularity, Final Spark in a tooltip | — |

#### C · Verification rows (`22.05/Starchild.md`)

| # | Fight | Metric | Right if | Wrong if | Decision |
|---|---|---|---|---|---|
| V1 | Level 5, any | Turns she waits for Nightfall vs answers Dusk | Both happen; waiting sometimes costs an ally | Always one or the other | SC10, SC11 |
| V2 | Level 3–7 | Turn the Awakening tiers wake | Wakes in a fight with real danger | Wakes in easy fights, or never | SC17 |
| V3 | Level 7, Sun day vs Stars day | Total healing in the same fight | Each Hymn wins its own fight | One Hymn always wins | SC4, SC6 |
| V4 | Level 12, Tier III | Eclipse first heal per round | Feels like the peak | Decides the fight alone | SC19 |

**Qualitative questions** after each session (`27.06`): *Which Hymn did you sing, and why that day? When did you wait
for Nightfall instead of answering Dusk? Did a fallen ally ever cost you the mark? What would you call its signature?*

### Draft additions — standards pass SC37–SC44 (2026-12-09)

The appendix above is verbatim; where it differs from these rows, these win. All go into the level-by-level tests at
the build kit.

| # | Rule | Expected |
|---|---|---|
| D1 | Nightfall at level 4 (SC37) | At level 3 an ally below 25% carries Dusk; from level 4, Nightfall replaces it (replaces B13's "levels 4 and 8 empty": 4 and 8 carry Outpouring ranks II and III) |
| D2 | Undying Hope, deepest mark (SC39; replaces A7) | At level 3 the caught ally stays at 1 HP in Dusk; from level 4, in Nightfall; once per fight |
| D3 | Light in the Dark at 8 (SC37; replaces B10's level 10) | At level 8 she can carry Dusk; her heals are + her modifier while she does; not added to a Dawn |
| D4 | The Great Star answers by itself (SC41) | For 2 turns, on each of her turns, the marked ally with the lowest HP is healed with Lodestar Balm at her slot level, no slot spent, whatever the Hymn; her action and bonus action stay free; it counts for the Awakening |
| D5 | Tether an Action (SC44) | Tether (action) pulls a marked ally out and Outpouring (bonus action) heals them the same turn |
| D6 | Dawnbringer the capstone at 11, an Action (SC40, SC44) | Cast at 11; the same turn Outpouring on a Dusk ally is a Dawn; once per long rest; no Concentration |
| D7 | Flare a level-5 card at 10 (SC43) | Castable at level 10 with the L5 slot (5d6); at 11 it casts at slot 6 (6d6) |
| D8 | Tier names (SC38) | The Awakening passive and the tier statuses read First Star, Starfall, Eclipse (`_SUBCLASS_STANDARD` §7.1) |
| V5 | Level 11 | Dawnbringer's 3 turns: a strong close, not "every Dusk a Dawn" all fight (`22.05`) |
| V6 | Level 3–6 | The Great Star saves a fight once; Tier I is not the strongest heal of the day (`22.05`) |

## Gates

- [ ] DoD (`00.03`) — every test pass or skipped; each fail fixed or decided (OR-1)

## Log

- 2026-10-17 — QA_ARC created (ARC-0027, Owner: one QA file per playtest): sources QA-0003, GUIDE_ARC-0025_probes, TC_ARC-0023 merged; nothing removed.
- 2026-12-09 — ARC-0025 standards pass: draft additions D1–D8, V5, V6 for SC37–SC44.
- 2026-12-09 — SC45: Design and Narrative gates passed; the level-by-level tests come with the build kit.
- 2026-12-09 — SC46: old 3.1 entries deleted; the build kit tests that none of them is left in the spellbook or lists.
- 2026-12-09 — Stage 4 (build kit): status `ready`; 77 level tests (L1.1–L12.3) and 10 full-run tests written level by level from `SPEC_ARC-0025` (probes P1–P13 in the Rule lines), SC0–SC47 and the numbers of `25`; the stage-1 probes, TC_ARC-0023 and the draft additions D1–D8 move to the appendix (folded into the level tests).
- 2026-12-13 — L2.8, L3.11, L5.5, L12.4 added: Last Ray, Sunshower and Phoenix Light hit one ally; the Eclipse spill of Hesperus, Cleansing Rain and Rekindle moves to the Story.
- 2026-12-13 — L2.5 and L2.7 updated: the Hesperus interrupt reads the mark with HasStatus; the Stars child is Evening Star.
- 2026-12-13 — L2.7 and L3.1 updated: each Hesperus reaction checks its Hymn; the Star Awakening passive takes the common mould.
- 2026-12-13 — L3.2 updated: an Outpouring heal that lifts the ally above half answers too (the mark is read before the heal).
