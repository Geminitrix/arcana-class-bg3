---
id: 32.01/Veilwalker
owner: Lore Writer
source: game loca (51 Mods/…/Localization/English/english.xml) + Stats ids, extracted 2026-12-09 with dossier_texts.pl; 21.04/Veilwalker/DESIGN.md §11; DECISIONS.md DV29
reviewed: 2026-10-16 ARC-0019 — created (propagation, 00.08); names of the build (DV29) at the end; 2026-10-16 ARC-0019 — DV32 checked, no change; 2026-10-16 ARC-0020 — the build's texts drafted in `55/_wip/Deceiver/arc0020/10_names.patch`, Narrative gate passed (32.04/ARC-0020_Deceiver.md); 2026-10-16 ARC-0021 — display name *Veilwalker* (DV33); 2026-10-16 ARC-0020 — Task 0.5 prepared (Splinter on Command), no change; 2026-10-16 ARC-0020 — Tasks 0.6–0.7 prepared, no change; 2026-10-16 ARC-0020 — stage 1 applied (names in game), no change; 2026-11-25 ARC-0020 — level map v2 (DV35) checked, no change; 2026-11-25 ARC-0020 — build kit checked, no change (game unchanged); 2026-11-25 ARC-0020 — DV36 (Osiris goals) checked, no change; 2026-12-09 ARC-0020 — tables regenerated from the built game (dossier_texts.pl): The Veil: Doubt and The Veil: Double, Telepathy, Twice-Told: Eidolon and Whispers, Pomegranates; Narrative gate in 32.04; 2026-12-10 ARC-0045 — DV47 (another Arcana's spells never burst her Seed): no change
---

# 32.01 · Player-facing text — The Veilwalker

Every name and description the player reads, **as it is in the game today** (the ARC-0020 build, played 2026-12-09; English;
`[n]` are the game's parameters, numbers come from `25`). The 15 other languages do not have these strings yet
(Localization). Polishing the English waits for the end of the rework (ARC-0006); voice and style: `31.03`.

## Review notes (Lore Writer, 2026-10-16) — resolved by the ARC-0020 build, kept for the record (Mirrored Self stays as it is: DV25 deferred)

| Text | Issue | Fix (with the ARC-0019 build — game text) |
|---|---|---|
| Five LeBlanc names and the Doubles' Shatter | Replaced by DV29 | Rename as in the table at the end; every description that names them follows |
| *Doubt* passive | Folded into The Veil (DV19) | The Veil's description carries the core rule in one sentence: *every lie an enemy believes plants Doubt; at the third, it is Deluded* |
| *Aspect of Doubt* (Tier III) and `ASPECT_AWAKENED_HIGHPRIESTESS_III` | Say +Charisma and Charisma to damage; DV21 replaces both | "A Double destroyed by an enemy splinters by itself, and every Splinter reaches farther. You can use Ready: Which One? until combat ends." |
| *Grand Deception* | Says "possibly fill the mind… with Doubt"; DV22 reads the Doubles near each enemy | Name the rule: each enemy that fails gains Doubt for each of your Doubles near it |
| *Mirrored Self* (passive) | Says two creatures; DV25 casts the second from a Double | Rewrite after V4 decides the engine path |
| *Double of the Veil* status | No description | One line: an illusion of the Veilwalker, 1 hit point, gone when struck |
| Two Pillars (`Arcana_Passive_Aspect_HighPriestess_II`) | "unmarked enemy … gains your Sigil" | "…an enemy without a Seed … gains your Seed" |
| Narrative gate | No approval recorded in `32.04` for these texts | Record it when the build's texts are written |

## Spells and cards

| Internal id | Name | Description |
|---|---|---|
| `Projectile_Arcana_Drawn_Spell_SeedOfDoubt` | Seed of Doubt | Hurl a surge of arcane force that never misses at a creature, planting a Seed in its mind. |
| `Projectile_Arcana_Created_Spell_TwiceTold_SeedOfDoubt` | Twice-Told: Seed of Doubt | Recast Seed of Doubt at a creature, planting a Seed in its mind. |
| `Projectile_Arcana_Inner_Spell_Double_ReflectedSeed` | Reflected Seed | Hurl a reflection of Seed of Doubt that never misses at a creature, planting a Seed in its mind. |
| `Shout_Arcana_Util_Group_Faceless` | Faceless | Assume the identity of another person, altering your appearance. |
| `Shout_Arcana_Util_Spell_Faceless_Dragonborn_Female` | Faceless: Femme Dragonborn |  |
| `Shout_Arcana_Util_Spell_Faceless_Dragonborn_Male` | Faceless: Masc Dragonborn |  |
| `Shout_Arcana_Util_Spell_Faceless_Drow_Female` | Faceless: Femme Drow |  |
| `Shout_Arcana_Util_Spell_Faceless_Drow_Male` | Faceless: Masc Drow |  |
| `Shout_Arcana_Util_Spell_Faceless_Drow_Strong_Female` | Faceless: Femme Strong Drow |  |
| `Shout_Arcana_Util_Spell_Faceless_Drow_Strong_Male` | Faceless: Masc Strong Drow |  |
| `Shout_Arcana_Util_Spell_Faceless_Dwarf_Female` | Faceless: Femme Dwarf |  |
| `Shout_Arcana_Util_Spell_Faceless_Dwarf_Male` | Faceless: Masc Dwarf |  |
| `Shout_Arcana_Util_Spell_Faceless_Elf_Female` | Faceless: Femme Elf |  |
| `Shout_Arcana_Util_Spell_Faceless_Elf_Male` | Faceless: Masc Elf |  |
| `Shout_Arcana_Util_Spell_Faceless_Elf_Strong_Female` | Faceless: Femme Strong Elf |  |
| `Shout_Arcana_Util_Spell_Faceless_Elf_Strong_Male` | Faceless: Masc Strong Elf |  |
| `Shout_Arcana_Util_Spell_Faceless_Githyanki_Female` | Faceless: Femme Githyanki |  |
| `Shout_Arcana_Util_Spell_Faceless_Githyanki_Male` | Faceless: Masc Githyanki |  |
| `Shout_Arcana_Util_Spell_Faceless_Gnome_Female` | Faceless: Femme Gnome |  |
| `Shout_Arcana_Util_Spell_Faceless_Gnome_Male` | Faceless: Masc Gnome |  |
| `Shout_Arcana_Util_Spell_Faceless_HalfElf_Female` | Faceless: Femme Half-Elf |  |
| `Shout_Arcana_Util_Spell_Faceless_HalfElf_Male` | Faceless: Masc Half-Elf |  |
| `Shout_Arcana_Util_Spell_Faceless_HalfElf_Strong_Female` | Faceless: Femme Strong Half-Elf |  |
| `Shout_Arcana_Util_Spell_Faceless_HalfElf_Strong_Male` | Faceless: Masc Strong Half-Elf |  |
| `Shout_Arcana_Util_Spell_Faceless_HalfOrc_Female` | Faceless: Femme Half-Orc |  |
| `Shout_Arcana_Util_Spell_Faceless_HalfOrc_Male` | Faceless: Masc Half-Orc |  |
| `Shout_Arcana_Util_Spell_Faceless_Halfling_Female` | Faceless: Femme Halfling |  |
| `Shout_Arcana_Util_Spell_Faceless_Halfling_Male` | Faceless: Masc Halfling |  |
| `Shout_Arcana_Util_Spell_Faceless_Human_Female` | Faceless: Femme Human |  |
| `Shout_Arcana_Util_Spell_Faceless_Human_Male` | Faceless: Masc Human |  |
| `Shout_Arcana_Util_Spell_Faceless_Human_Strong_Female` | Faceless: Femme Strong Human |  |
| `Shout_Arcana_Util_Spell_Faceless_Human_Strong_Male` | Faceless: Masc Strong Human |  |
| `Shout_Arcana_Util_Spell_Faceless_Tiefling_Female` | Faceless: Femme Tiefling |  |
| `Shout_Arcana_Util_Spell_Faceless_Tiefling_Male` | Faceless: Masc Tiefling |  |
| `Shout_Arcana_Util_Spell_Faceless_Tiefling_Strong_Female` | Faceless: Femme Strong Tiefling |  |
| `Shout_Arcana_Util_Spell_Faceless_Tiefling_Strong_Male` | Faceless: Masc Strong Tiefling |  |
| `Shout_Arcana_Util_Spell_Faceless_Cancel` | Faceless: Revert |  |
| `Shout_Arcana_Drawn_Passive_MirroredSelf` | Mirrored Self | Split your reflection across the Weave. Your Arcane spells that normally target only one creature can instead target two creatures. |
| `Shout_Arcana_Created_Spell_Withdraw` | Withdraw | Swap places with the Double you left behind. |
| `Shout_Arcana_Drawn_Passive_MirroredSpell` | Mirrored Spell | Every spell woven near you leaves its reflection on Mystra's Weave. Until your next Long Rest or until combat ends, whenever someone casts a spell within [1], its reflection joins your own spells for [2] turns. Cast it once and the reflection fades. |
| `Shout_Arcana_Drawn_Spell_GrandDeception` | Grand Deception | Surround yourself with Doubles until you reach your limit. Every nearby enemy that fails to see through the lie gains Doubt for each of your Doubles already standing beside it. |
| `Shout_Arcana_Created_Spell_TwiceTold_Withdraw` | Twice-Told: Withdraw |  |
| `Shout_Arcana_Created_Spell_Aspect_VeilLifts` | The Veil Lifts | Lift the veil all at once: every one of your Doubles splinters and every Seed you planted bursts. Surviving enemies with Doubt become Deluded. |
| `Shout_Arcana_Inner_Spell_Double_Splinter` | Splinter | Splinter into shards of illusion, dealing [1] to enemies within [2] and sowing Doubt in their minds. The Double is destroyed. |
| `Shout_Arcana_Drawn_Reaction_WhichOne` | Ready: Which One? | Until combat ends, once per round, when an attack is about to hit you, you can use your reaction to swap places with your nearest Double. The attack misses, the Double is destroyed in your place and the attacker gains Doubt. |
| `Target_Arcana_Drawn_Spell_MaliciousWhispers` | Malicious Whispers | Invade a creature's mind with malicious whispers, imposing Disadvantage on its next Attack Roll. A creature carrying your Seed also suffers Paranoia and gains Doubt. |
| `Target_Arcana_Util_Spell_Faceless_Copy` | Faceless: Copy | Assume the identity of another person. |
| `Target_Arcana_Drawn_Spell_SplinterOnCommand` | Splinter on Command | Command one of your Doubles to Splinter at once. |
| `Target_Arcana_Drawn_Spell_Eidolon` | Eidolon | Summon a Double of the Veil: an illusion of you with 1 hit point that acts on its own turn and can Splinter. |
| `Target_Arcana_Util_Spell_Friends` | Friends | Gain Advantage on Charisma Checks against a non-hostile creature. |
| `Target_Arcana_Drawn_Spell_VeiledPrison` | Veiled Prison | Trap a creature behind a veil in its own mind, preventing movement, actions and reactions. Attacks from within [1] are always Critical Hits. |
| `Target_Arcana_Drawn_Spell_BindingFalsehood` | Binding Falsehood | Bind a creature with a woven lie. At the end of its turn, it becomes Restrained. |
| `Target_Arcana_Created_Spell_TwiceTold_BindingFalsehood` | Twice-Told: Binding Falsehood | Recast Binding Falsehood on a creature. At the end of its turn, it becomes Restrained. |
| `Target_Arcana_Drawn_Spell_Veilstep` | Veilstep | Step behind the veil and out again, dealing damage where you arrive and leaving a Double standing where you were. For 2 turns, you can cast Withdraw to swap places with it. |
| `Target_Arcana_Created_Spell_TwiceTold_Veilstep` | Twice-Told: Veilstep | Recast Veilstep, dealing damage where you arrive and leaving a Double standing where you were. For 2 turns, you can cast Twice-Told: Withdraw to swap places with it. |
| `Target_Arcana_Drawn_Spell_Marionette` | Marionette | Manipulate a creature's reality, forcing it to fight alongside you. Each time it takes damage, it must succeed a Wisdom Saving Throw or break free. |
| `Target_Arcana_Created_Gen_TwiceTold` | Twice-Told | Tell the lie twice: recast your last damaging Arcane spell as a bonus action, once per turn. |
| `Target_Arcana_Inner_Spell_Double_ReflectedFalsehood` | Reflected Falsehood | Bind a creature with a reflection of Binding Falsehood. If it fails the Saving Throw, it takes [1] and becomes Restrained for [2]. |
| `Target_Arcana_Inner_Spell_Double_Unveil` | Unveil | Swap places with the Veilwalker. |

## Passives

| Internal id | Name | Description |
|---|---|---|
| `Arcana_Passive_Telepathy` | Telepathy | You can read minds and Detect Thoughts. |
| `Arcana_Passive_TheVeil` | The Veil: Doubt | Every lie an enemy believes plants Doubt in it. At the third, it becomes Deluded. |
| `Arcana_Passive_TheVeil_Double` | The Veil: Double | Eidolon and Veilstep summon Doubles: illusions of you with 1 hit point that act on their own turn and can Splinter. You gain +1 Armour Class for each one. |
| `Arcana_Passive_TwoTruths` | Two Truths | Your Doubles can also cast Reflected Seed and Reflected Falsehood. |
| `Arcana_Passive_TwiceTold_Eidolon` | Twice-Told: Eidolon | Your first Eidolon each turn doesn't cost an action. From level 12, neither does your second. |
| `Arcana_Passive_TwiceTold_Whispers` | Twice-Told: Whispers | Your first Malicious Whispers each turn doesn't cost an action. |
| `Arcana_Passive_VeilCap4` | The Veil: Four Doubles |  |
| `Arcana_Passive_Unveil` | Unveil | Your Doubles can also cast Unveil to swap places with you. Only one Double can do so each round. |
| `Arcana_Passive_VeilCap5` | The Veil: Five Doubles |  |
| `Arcana_Passive_DoubleOfTheVeil` | Double of the Veil | An illusion of the Veilwalker. It has 1 hit point, can't be healed and acts only through its own spells, Dash and Disengage.Cannot be Charmed, Possessed or Dominated, driven mad or made to flee. An enemy that destroys it gains Doubt. |
| `Arcana_Passive_MirroredSelf` | Mirrored Self | You have mastered the art of mirrors. Arcane spells that normally target only one creature can instead target two creatures. |
| `Arcana_Passive_Aspect_HighPriestess_Awakening` | 2 - The High Priestess: Awakening | Sow Doubt in your enemies during a fight to awaken the Aspect of Doubt until combat ends. Every stack of Doubt you or your Doubles apply counts. Each goal you reach awakens one more tier.Level 3: apply 4 stacks of Doubt to awaken Veiled and The Veil Lifts.Level 7: apply 7 stacks of Doubt to also awaken Two Pillars.Level 12: apply 10 stacks of Doubt to also awaken Pomegranates.The Awakening Progress status shows how much is left to the next tier. |
| `Arcana_Passive_Aspect_HighPriestess_I` | Veiled | Enemies with Doubt have Disadvantage on Attack Rolls against you and Advantage on Attack Rolls against your Doubles. |
| `Arcana_Passive_Aspect_HighPriestess_II` | Two Pillars | Once per turn, when an enemy becomes Deluded, the nearest enemy within [1] of it that carries no Seed gains yours. |
| `Arcana_Passive_Aspect_HighPriestess_III` | Pomegranates | When an enemy destroys one of your Doubles, it bursts in a Splinter where it was struck. You can use Ready: Which One? until combat ends. |
| `Arcana_Passive_WhichOne` | Which One? | Once per round, when an attack is about to hit you, you can use your reaction to swap places with your nearest Double. The attack misses and the Double is destroyed in your place. |
| `Arcana_Passive_Aspect_HighPriestess_Awakened_III` | Pomegranates |  |
| `Arcana_Passive_Aspect_HighPriestess_Awakened_III_Damage` | Pomegranates |  |

## Statuses

| Internal id | Name | Description |
|---|---|---|
| `DOUBT_ADD_TECH` | Doubt |  |
| `SEED` | Seed | A seed of doubt planted by the Veilwalker. Their next Arcane spell damage makes it burst for an additional [1] and sow Doubt. |
| `WHISPERED_PARANOIA` | Paranoia | Whispers have found the seed of doubt in its mind. Can't take reactions. |
| `BINDING_FALSEHOOD` | Binding Falsehood | Bound by a woven lie that deals [1] twice and leaves it Restrained at the end of its turn. |
| `TWICE_TOLD_BINDING_FALSEHOOD` | Twice-Told: Binding Falsehood | Bound by a woven lie that deals [1] twice and leaves it Restrained at the end of its turn. |
| `DOUBLE_OF_THE_VEIL` | Double of the Veil | An illusion of the Veilwalker with 1 hit point. A single blow dispels it. |
| `VEILED` | Veiled | Enemies with Doubt have Disadvantage on Attack Rolls against you and Advantage on Attack Rolls against your Doubles. |
| `BINDING_FALSEHOOD_LAST_CASTED` | Last Cast: Binding Falsehood |  |
| `TWICE_TOLD_VEILSTEP_HELPER` | Twice-Told: Veilstep Helper |  |
| `TWICE_TOLD_EIDOLON` | Twice-Told: Eidolon | Your next Eidolon this turn doesn't cost an action. |
| `TWICE_TOLD_EIDOLON_AGAIN_TECH` | Twice-Told: Eidolon Tech |  |
| `TWICE_TOLD_WHISPERS` | Twice-Told: Whispers | Your next Malicious Whispers this turn doesn't cost an action. |
| `DELUDED` | Deluded | Confused by illusions that cannot be told from the real thing. Acts at random and may lose its turn.At the start of each turn, can end the effect with a Wisdom Saving Throw. |
| `POMEGRANATES` | Pomegranates | When an enemy destroys one of your Doubles, it bursts in a Splinter where it was struck. You can also prepare Ready: Which One?. |
| `TWO_PILLARS` | Two Pillars | Once per turn, when an enemy becomes Deluded, the nearest enemy within [1] of it that carries no Seed gains yours. |
| `BINDING_FALSEHOOD_EFFECT` | Binding Falsehood Effect |  |
| `VEILED_PRISON` | Veiled Prison | Lost behind a veil in its own mind. Can't move, act or react. Automatically fails Strength and Dexterity Saving Throws, and attacks from within [1] are always Critical Hits.At the end of each turn, can end the effect with a Wisdom Saving Throw, made with Disadvantage while it has 2 or more stacks of Doubt. |
| `DOUBLE_OF_THE_VEIL_TECH` | Double of the Veil |  |

## Reactions

| Internal id | Name | Description |
|---|---|---|
| `Interrupt_Arcana_Inner_Reaction_WhichOne` | Which One? | Swap places with your nearest Double: the attack misses, the Double is destroyed in your place and the attacker gains Doubt. |

## Names after the ARC-0019 build (DV29, approved 2026-10-16)

Internal ids keep their names until the build decides (DV12's rule).

| Internal id | Name before ARC-0020 | Name in game (stage 1 applied 2026-10-16) |
|---|---|---|
| `Target_Arcana_Drawn_Spell_Eidolon` | Mirror Image | **Eidolon** |
| `Projectile_Arcana_Drawn_Spell_SeedOfDoubt` | Sigil of Malice | **Seed of Doubt** |
| `SEED` | Sigil | **Seed** |
| `Target_Arcana_Drawn_Spell_Veilstep` | Distortion | **Veilstep** |
| `Target_Arcana_Drawn_Spell_BindingFalsehood` · `BINDING_FALSEHOOD` | Ethereal Chains | **Binding Falsehood** |
| `Target_Arcana_Created_Gen_TwiceTold` | Mimic | **Twice-Told** |
| `…_Created_Mimic<Card>` | Mimic: <Card> | **Twice-Told: <new card name>** (e.g. *Twice-Told: Veilstep*) |
| `Shout_Arcana_Inner_Spell_Double_Splinter` | Shatter | **Splinter** |
| `Projectile_Arcana_Inner_Spell_Double_ReflectedSeed` | Mirror: Sigil of Malice | **Reflected Seed** |
| `Target_Arcana_Inner_Spell_Double_ReflectedFalsehood` | Mirror: Ethereal Chains | **Reflected Falsehood** |
| — (new, DV24) | — | **Splinter on Command** (DV31) |
| `Arcana_Passive_Doubt` | Doubt | leaves (DV19) — *Doubt* stays as the status name |
| Telepathy (level 1) | Telepathy | left (DV26), **back** at level 1 (DV40) |
