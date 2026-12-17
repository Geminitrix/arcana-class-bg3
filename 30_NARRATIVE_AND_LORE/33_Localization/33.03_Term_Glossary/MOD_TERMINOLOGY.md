---
title: Mod Terminology
reviewed: 2026-12-07 ARC-0009 — LH77 (Lionheart level map v2) checked, no change; 2026-12-07 ARC-0009 — LH78 (card levels, upcast) checked, no change; 2026-12-09 ARC-0040 — LH88 (Tier III The Twelfth Labour): the tier names row; 2026-12-09 ARC-0041 — LH92 (every side enters its form; Shelter's movement is a status) checked, no change; 2026-12-09 ARC-0042 — LH93 (Strangle grants Second Edge at once, the Lion reduces throws, Turn the Blow cast by the Lionheart, Grip one entry, Wear the Hide on a hook) checked, no change; 2026-12-09 ARC-0042 — LH94 (One Beast, Palm holds the jaws shut, Fang 5d8, Judgement 10d8) and LH95 (Palm single-target, Wear the Hide to the next turn; QA_ARC-0009 passed, done): One Beast added to the passives row; 2026-12-09 ARC-0020 — Veilwalker as built (DV40–DV45): The Veil: Doubt / Double, Telepathy, Twice-Told: Eidolon / Whispers, Pomegranates; ★ marks removed (in game); 2026-12-09 ARC-0013 — rewritten for the rework (English only): the class section, subclass names, Palerider; the pre-rework rows retired; Windborn ★ removed (in game); Lionheart built; 2026-12-09 ARC-0043 — LH96 (Shelter's movement goes to the pulled ally; the Owner's icons and VFX) checked, no change; 2026-12-09 ARC-0044 — the Shelter text script in _wip (LH96, no new decision) checked, no change; 2026-12-09 ARC-0025 — Starchild SC37–SC44: tier names First Star · Starfall · Eclipse, Light in the Dark at 8; 2026-12-09 ARC-0025 — SC45 (Design and Narrative gates passed) checked, no change; 2026-12-09 ARC-0025 — SC46 (old entries deleted, stats order) checked, no change; 2026-12-09 ARC-0025 — SC47 (build ids) checked, no change; 2026-12-10 ARC-0045 — DV47 (another Arcana's spells never burst her Seed): no change; 2026-12-15 ARC-0046 — the Heartsong's Tier III *The Golden Ewer* (R80); 2026-12-15 ARC-0046 — R83 note (the Owner confirmed the UI passives for the ranks), no change; 2026-12-15 ARC-0046 — R84 (Design and Narrative gates passed, ids of DESIGN §13.3 approved), no change; 2026-12-15 ARC-0046 — stage 0 outputs in 55/_wip (the generator, no design change); 2026-12-15 ARC-0046 — stage 1 applied (the generator keeps four Toolkit edits; no design change); 2026-12-15 ARC-0046 — R85 (Awe does not stack), nothing here to change; 2026-12-17 ARC-0046 — R89 the term tooltips row
tags:
  - arcana/localization
---

# Mod Terminology and Naming Conventions

This file lists the mod's own proper nouns: names with no official Larian translation, so **consistency across the mod's own files** is what matters. Reuse the same rendering every time an English term comes back. English is the canon; each subclass section says whether its terms are in the game. Vanilla D&D/BG3 terms are in [[Vanilla Terms Glossary]]; code names and id prefixes are in `Glossary_Game_and_Code_Names.md`. Debug and technical labels (`DEBUG`, `_TECH`, `_HELPER`) are left out because players never see them.

**Translations.** This file is English only (Owner, 2026-12-09, ARC-0013). The words each language uses today are in that language's loca file (`Mods/…/Localization/<Language>/*.xml`). Each subclass's localization ticket adds its own per-language columns (ARC-0031 for the Windborn), after the subclass is built and its English is final.

## Internal ids vs. display names

Internal ids (`Target_Arcana_Drawn_Spell_Veilstep`, `ArcanaThread`, `SEED`, `ARCANA_Kingmaker_Wheel`) are **never translated or shown to players**. Only the text behind the `DisplayName` handle is. When you add a term, translate the display string, never the id. Ids follow OR-59 (`<Type>_Arcana_<Origin>_<Kind>_<Name>[_N]`); the prefix table is in `Glossary_Game_and_Code_Names.md` § Id prefixes. A subclass id uses its display word since ARC-0038 (`Veilwalker`, not `Deceiver`).

## The class (base class, every subclass)

| English | Meaning | Never |
|---|---|---|
| Arcana | The class | Aspect Class (the mod's folder name, legacy) |
| Mystra · the Weave | The class's patron · the fabric of magic the texts name | — |
| Aspect · Aspect of <Virtue> | Each subclass is a tarot Arcanum that **awakens its Aspect** in combat; the base class is the Aspect of Mystra | — |
| <N> - <Arcanum>: Awakening · Awakened I / II / III | The Awakening passive and its tier statuses (`0 - The Fool: Awakening`, `13 - Death: Awakened II`) | Aspect Awakening (design word only) |
| Awakening Progress | The status that counts down to the next tier | — |
| Aspect card | The Created card each Awakening unlocks at Tier I | — |
| Woven Spell Slots | The class's slots (Long Rest); pay every card out of combat | Arcane Cards, spell slots (vanilla word, for the class's own) |
| Threads | The per-turn combat energy of the PC edition | Arcane Shards |
| Weaving | The combat status that turns slot costs into Threads | — |
| Cards in Hand | The hand counter | — |
| deck · hand · Reweave | The cards not drawn · the cards you can play · the first-turn mulligan | — |
| Tangle | The unplayable card some strong cards shuffle in | — |
| Unique · Fated · Fleeting | Deck keywords shown in card texts | — |
| Ready: <Card> | A card that arms a reaction or turns on an effect until the fight ends | — |
| Created card | Made during play, never in the deck (Aspect cards, a card's options, tokens) | — |
| Frayed · Unravel | The discard pile · gone for the rest of the fight. Design and Lua words; no player text uses them yet | — |
| Weaver Hand: Summon · Flame · Protect · Transmute · Guide · Command · Chill · Burn · Blind · Electrify | The base-class Hand list: vanilla spells re-themed as the Weave shaped into a hand. Keep the `Weaver Hand:` prefix | Mage Hand, Produce Flame, Blade Ward, Enlarge, Guidance, Chill Touch, Burning Hands, Color Spray, Shocking Grasp (the vanilla names, for these) |
| Arcane Familiar | The level-1 summon (Cat, Dog, Crab, Frog, Rat, Raven, Spider) | Find Familiar (vanilla) |
| Arcane Recovery · Detect Supernatural · Comprehend Languages · Arcane Lock · Arcane Unlock · Third Eye · Third Eye: Projection · Arcane Gate | The base-class utilities (locked in combat) | — |

**Items:** Bastionbreaker Maul, Everheart Armour, Moonstone Amulet, Ring of Communion, Palerider's Plate. The passives and statuses they grant take the item's word (*Bastionbreaker's Vitality*, *Moonstone's Healing*).

**Retired (pre-rework; don't reuse them):** *Arcane Cards* and *Arcane Shards*, the old resources. They are now Woven Spell Slots and Threads; their old strings are still in the loca but no entry uses them, and ARC-0039 removes them. *Arcane Spells: The <Subclass>* and the old card resources *Immortal Card / Immortal Deck* (also unused strings). *Arcane Overflow*, *Arcane Mastery*, *Arcane Veil* and *Arcane Avatar*, the level 14–20 passives that no progression grants (ARC-0039). *3 - The Empress* (the Veilwalker's Arcanum before *2 - The High Priestess*).

## Subclass display names

The game today (ARC-0021, Owner 2026-10-16; the ids use the same words since ARC-0038, ADR-0011):

| Subclass | Arcanum | Aspect | Old names (never) |
|---|---|---|---|
| The Windborn | 0 - The Fool | Curiosity | The Unbound |
| The Veilwalker | 2 - The High Priestess | Doubt | The Deceiver, 3 - The Empress |
| The Lionheart | 8 - Strength | Courage | The Titan |
| The Kingmaker | 10 - Wheel of Fortune | Anticipation | The Spinner |
| The Palerider | 13 - Death | Sorrow | The Eternal |
| The Heartsong | 14 - Temperance | Empathy | The Resonant, Heartweaver |
| The Starchild | 17 - The Star | Hope | — |

## Numbered tarot names

The Arcanum is written `<N> - <Name>`: keep the number, translate the name, and keep each language's dash style
(PT-BR, RU and PL use `—`, most others `-`). The same shape names the Awakening passive and its tiers
(`17 - The Star: Awakening`, `17 - The Star: Awakened I`).

## The Heartsong (reviewed 2026-10-16 ARC-0014 — R49–R68 terms; 2026-12-09 ARC-0013 — an audit to the subclass standard is coming, Owner 2026-12-09)

English is final in game for the unmarked rows. Rows marked ★ were designed in ARC-0014 and are not in the game; the
Heartsong audit decides them (ARC-0017 was closed in its favour).

| English | Meaning | Never |
|---|---|---|
| Weave Surge: <Emotion> | The 8 spells that pour one emotion (Joy, Trust, Fear, Surprise, Sadness, Disgust, Anger, Anticipation) — the game today | — |
| Weave Surge | The container that holds the eight emotions, each named by its emotion alone (R54) | "Weave Surge: <Emotion>" after the build |
| Opposites *(working name)* | The level-3 passive that teaches Catharsis (R60) | — |
| Mental Fatigue · Irresistible Dance | Vanilla conditions that Emotional Overload applies; names kept as in the game (R51, R68) | — |
| Emotion: <Emotion> (peak) | 1-turn state a Surge applies; changes what the creature does | — |
| Mood: <Mood> | 5-turn echo left by a peak (Serene, Accepting, Apprehensive, Distracted, Pensive, Bored, Annoyed, Interested) | — |
| Feeling: <Feeling> | Two emotions braided (24 dyads of Plutchik's wheel) | — |
| Catharsis | Opposite emotions snap: damage to enemies, healing to allies | — |
| Emotion · Mood · Reaction · Feeling (term tooltips) | Heartsong statuses `HEARTSONG_TERM_*` that say what each term is and list its members; every Heartsong text tags a term's first mention (R89, ARC-0046) | — |
| Emotional Alchemy | The core rule (reaction by distance on the wheel) | — |
| Overload / Overloaded | The meter of what the Heartsong feels / its full state (★ a Mental Fatigue variant on the Heartsong, R51) | Overflow (base class: Arcane Overflow) |
| Emotional Overload | The ultimate that spends the full meter | Overflow |
| Temper · Heartstring · Emotional Contagion · Ready: Compassion · Shared Heart · The Two Cups | The Heartsong's other cards | Turn the Wheel (retired, R4) |
| Resonance · Harmony · The Golden Ewer | Awakening tiers I · II · III (R80; the game: Aspect of Empathy until the ARC-0046 build) | Attunement (deck keyword Attuned) |
| The Heartsong | The subclass | Heartweaver (retired working name) |

## The Kingmaker (reviewed 2026-10-15 ARC-0008 — propagation, 00.08)

English is final in game (`32.01/Kingmaker.md`); the other 15 languages have no Kingmaker strings yet (Localization, pending).

| English | Meaning | Never |
|---|---|---|
| the Wheel · on the Wheel | The Kingmaker's mechanic; *Fortune's wheel* (lowercase) only in flavour | — |
| Rising · Reigning · Falling · Fallen | The four positions; tooltips open with *Regnabo · Regno · Regnavi · Sum sine regno* (keep the Latin untranslated) | — |
| King · Regent | The ally wearing the crown · other Reigning allies | — |
| Crossing · Hubris | Damage to an enemy entering Fallen beside a Reigning ally · an enemy that reigned | — |
| The Court · Convene the Court · office · appoint | Offices named before battle | — |
| King's Hand, Lord Commander, Master of Healing, Master of Laws, Master of Secrets, Master of Coin, Master of Ships | The seven offices (SP101) | Hand of the King |
| Spoke of the Wheel, Coronation, Dethrone, Turn the Spoke, Atropos' Cut, Peripeteia, Usurp, Wheel of Ixion, The Wheel Stops, Rota Fortunae, Ready: Foreseen | The cards | Crown, Cast Down, Nudge (renamed SP102) |
| The Rota, The Crossing, Hubris, Succession, Fortune's Reach | The passives | — |
| Tyche · Nemesis · Aspect of Anticipation | Awakening tiers I · II · III | — |
| The Kingmaker | The subclass | Spinner (retired working name) |

## The Veilwalker (reviewed 2026-12-09 ARC-0020 — every term below is in the game, English final)

English is final in game (`32.01/Veilwalker.md`); the other 15 languages have no Veilwalker strings
yet (Localization, pending). Internal ids follow these names since DV37 (ARC-0036: `SeedOfDoubt`, `SEED`, `Eidolon`, `Veilstep`,
`BindingFalsehood`, `TwiceTold`, `HighPriestess`) — never translate or show them.

| English | Meaning | Never |
|---|---|---|
| The Veil: Doubt · The Veil: Double | The core rule on two passives (DV41): every lie an enemy believes plants Doubt, at the third it is Deluded · the Doubles, her AC and the cap | The Veil (alone, as a passive name) |
| Double · Double of the Veil | A 1-HP illusion of the Veilwalker with its own turn | clone, Mirror Image (as a creature) |
| Doubt · Deluded | The stacks on an enemy · the Confused state at the third stack | — |
| Eidolon | The card that summons Doubles (the cloud-Helen) | Mirror Image |
| Seed of Doubt · Seed | The card · the status it lays, which bursts on her next Arcane damage | Sigil of Malice, Sigil, mark |
| Veilstep | The teleport that leaves a Double behind | Distortion |
| Binding Falsehood | The binding card (Restrained) | Ethereal Chains |
| Twice-Told · Twice-Told: <Card> · Twice-Told: Eidolon · Twice-Told: Whispers | The bonus-action recast · its per-card copies · the passives that make the first Eidolon (two from 12) and the first Malicious Whispers each turn cost no action (DV39, DV44) | Mimic, Mimic: <Card> |
| Splinter | A Double's burst (4 m, Doubt; DV43) | Shatter (vanilla spell name) |
| Reflected Seed · Reflected Falsehood | The Doubles' half-strength copies of her cards (Two Truths) | Mirror: Sigil of Malice, Mirror: Ethereal Chains |
| Splinter on Command (DV31) | Her bonus action, a deck card: one Double splinters now (DV24, DV32) | — |
| Withdraw · Unveil · Dismiss | Swap with Veilstep's Double · a Double swaps with her · a Double ends without a burst | — |
| Malicious Whispers · Paranoia | The cantrip · its no-reactions status on a Seeded target | — |
| Faceless · Friends · Telepathy | The three utilities (DV26, DV40: Telepathy is back) | Faux Amis (retired) |
| Veiled Prison · Marionette · Grand Deception · Mirrored Spell · Mirrored Self · Ready: Which One? · The Veil Lifts | Her other cards | Hostile Takeover, Mental Prison, Hypnotic Gaze (retired) |
| Two Truths · Unveil | Passives at 5 and 9 | — |
| 2 - The High Priestess · Veiled · Two Pillars · Pomegranates | Awakening and tiers I · II · III (DV45) | Empress, Aspect of Love, Aspect of Doubt (as the Tier III name) |
| The Veilwalker | The subclass | — |

## The Windborn (reviewed 2026-10-17 ARC-0022 — WB0–WB48 terms; ARC-0026 stage 1 checked (probes castable), no change; WB49 checked, no change; P8 fix applied, no change; 2026-10-17 ARC-0026 — stage 1 complete, WB50 checked, no change; 2026-10-17 ARC-0026 — stage 2 applied, no change; 2026-10-17 ARC-0026 — Toolkit guides per level (the Owner types), no change; retired entries kept (OR-10); 2026-10-18 ARC-0026 — WB51 (rebuild from zero, OR-59 ids) checked, no change; 2026-10-23 ARC-0026 — the Owner's Toolkit build (WB52–WB61): Zephyr's ranks, the Tempests, Unleashed Winds, the West Wind; 2026-10-23 ARC-0026 — WB63 (names kept as in the game; Gale Deflection once a turn) and the WB62 fixes applied (dbc714b); rows marked ★ arrived with that build)

English is final in game (`32.01/Windborn.md`; ARC-0026 done, every row is in the game). Internal ids may use other names (`Fool`,
`TwinkleToes`, `Weightless`, `FlowingStrikeZephyr`) — never translate or show them.

| English | Meaning | Never |
|---|---|---|
| The Windborn | The subclass (WB0) | The Unbound (old display name) |
| The Open Road | The core rule: the wind marks every enemy you touch and carries you to the ones it hasn't touched (WB27) | Flowing Strikes: Zephyr |
| Windswept | The mark on an enemy; it can't make opportunity attacks | marked, swept (as a status name) |
| Zephyr Strike · Zephyr Rush · Zephyr Rush: Storm | The signature bonus-action strike · its carry to an unmarked enemy · Storm's second Rush (WB53) | — |
| Breeze · Gale · Storm · Hurricane | Zephyr's ranks (Beaufort) at 1 / 4 / 8 / 12; in game the passive is **Zephyr** and its ranks **Zephyr: Gale / Storm / Hurricane** (WB61) | Force 1–12 as numbers; Zephyr Strike: Gale (old rank name) |
| the West Wind | Zephyrus, the wind the texts name (WB61) | Weast Wind |
| Aeolus' Bag · Boreas · Notus · Eurus | The ultimate · the North, South and East Winds | Bag of Winds, Aeolus's Bag |
| The Calm | The Aspect card | Dead Calm |
| Unleashed Winds | The capstone (WB56) | Unleash Winds; Where the Winds Meet (retired); Vortex, Tornado |
| Twinkle Toes | The movement passive by rank — a nod to Aang (WB63; designed as Weightless) | Weightless (as its name); Feather Fall (vanilla spell name) |
| The First Step · Fellow Travellers · Into the Storm | Awakening tiers I · II · III | Wanderlust, Restless Wind, Aspect of Curiosity (as a tier) |
| 0 - The Fool | The Arcanum and its Awakening passive | — |
| Gale Burst · Wind Blast · Wind Whispers · Flow State · Ready: Gale Deflection · Zephyr: Tempest · Untethered · Zephyr: Ally Tempest | Her cards (WB54, WB55) | Thunderclap, Evasive Flow, Storm Fists, Leap of Faith (retired); Whind Whispers |
| Be the Leaf · Agility · Precision · Extra Attack (vanilla) · Magic Strikes · Empty State | Her passives (WB63) | Momentum, Eye of the Storm (retired) |

## The Starchild (reviewed 2026-10-16 ARC-0023 — SC0–SC32 terms; 2026-10-17 ARC-0025 — SC33–SC36 sizes, no new term; stage 1 probes, no change; 2026-12-15 ARC-0025 done — built, English final in game, SC48–SC53 terms)

English is final in game (`32.01/Starchild.md`); the other 15 languages carry the 3.1 kit's old
strings. Internal ids keep the old names (`Starcall`, `AstralInfusion`, `LunarWisp`, `SolarPurge`, `Starbreath`,
`LunarAegis`, `StarRadiance`, `Wish`, `MoonGravity`, `Equinox`, `AstralFortitude`, `SolarFlare`, `StellarGrace`,
`LucentSingularity`, `WishUponAStar`, `StellarAnchor`, `REJUVENATION`) — never translate or show them. Each card is a
container with three children (Stars · Sun · Moon): translate the container and every child name.

| English | Meaning | Never |
|---|---|---|
| Hymn · Sing a Hymn · Hymn of the Stars / of the Sun / of the Moon | The daily choice of one light, once per long rest · the utility that makes it · the three lights (SC3) | path, Prayer, Oath, Vow, Invoke |
| Unsung | Her state after a long rest until she sings (SC5) | Dim Light, Silent Sky |
| Dusk · Nightfall · Dawn | The mark on an ally below half · below a quarter of their hit points · her heal that answers Nightfall (SC9, SC10) | Darkest Hour, Falling Star |
| answer (a mark) | Her heal on a marked ally, stronger for it; the mark stays while the ally is below the line (SC48) | cure, cleanse (for a mark) |
| Comet (Shooting Star · Sunspark · Crescent Dart) · Afterglow | The strike · its status | Starcall, Rejuvenation |
| Outpouring (Lodestar Balm · Noonday Pour · Rising Tide) | The signature heal, ranks I–III | Astral Infusion |
| Hesperus (Evening Star · Last Ray · Moonrise) | The reaction card-passive | Lunar Wisp |
| Cleansing Rain (Starwater · Sunshower · Moondew) | The cleanse | Solar Purge |
| Rekindle (Nova · Phoenix Light · New Moon) | The revive (into Nightfall) | Starbreath |
| Halo (Starshield · Corona · Moon Ring) | The defence (+2 AC; Corona burns enemies that end their turn near the ally) | Lunar Aegis |
| Guiding Light (Polaris · Sun Dog · Moonpath) | The enemy mark | Star Radiance |
| Elpis' Jar (Wishing Star · Midsummer · Harvest Moon) | The ultimate: answers every mark at once | Wish |
| Tether (Starline · Solar Wake · Undertow) | The pull of an ally | Moon Gravity |
| Stillness (Fixed Stars · High Noon · Midnight) | The control card (Silenced, then Restrained) | Equinox |
| Long Twilight (Blue Hour · Golden Hour · Long Night) | The zone that moves Dusk to two thirds | Astral Fortitude |
| Flare (Supernova · Solar Flare · Moonburn) | The fire card | Final Spark (leaves) |
| Dawnbringer (Daystar · Sunrise · Moonset) | The capstone card | Stellar Grace |
| Lantern (Wayfinder · Noonlight · Moonshadow) | The exploration cantrip | Lucent Singularity, Point of Light (working name) |
| The Great Star | The Aspect card (Stars only) | Wish Upon a Star |
| Light in the Dark | Passive at 8 (Outpouring rank III): her own Dusk empowers her heals | Stellar Anchor (leaves) |
| First Star · Starfall · Eclipse | Awakening tiers I · II · III, the night sky in order (SC38) | Aspect of Hope (as a tier) |
| Undying Hope · Dazzled · Undertow · Tide | Tier I effect · Stars condition (−1d4 attack) · Moon condition (the pull of Tether's and Moonburn's Moon) · the Moon's heal over time | Moonlit, Sunlit, Beacon, Sunrise, Aspect of Hope (as Awakening words, they leave) |
| 17 - The Star | Awakening | — |
| The Starchild | The subclass (display name unchanged, ARC-0021) | — |

## The Lionheart (reviewed 2026-10-17 ARC-0027 — propagation of ARC-0009, LH1–LH76; 2026-12-09 ARC-0009 done — built, English final in game)

| English | Meaning | Never |
|---|---|---|
| Villain | The enemy with the highest maximum HP, the Lionheart's target | Nemesis (the Kingmaker's Tier II) |
| Courage | The resource gained by standing before the Villain (vanilla has the Paladin's *Aura of Courage*: ids keep the `LIONHEART_` prefix, DESIGN §12.5) | — |
| Lion · Maiden | The two forms; card sides are *Lion's X* / *Maiden's X* | — |
| Claw / Grip, Pounce / Shelter, Rend / Throw, Roar / Seal, Fang / Palm, Strangle the Lion, Lion's Judgement, Infinity | The cards | — |
| Stand Before the Beast, Drawing Steel, The Garland I / II, Second Edge, The Ordeal, Turn the Blow, One Beast | Passives and the reaction (*One Beast*: the level-1 drawback, LH94) | — |
| Wear the Hide · Many Heads · The Twelfth Labour | Awakening tiers I · II · III, each named after its effect (LH88, ARC-0040) | The Nemean Lion · The Hydra · Aspect of Courage (the earlier tier names; *Aspect of Courage* stays the Aspect's name) |
| The Lionheart | The subclass | Titan (internal name until ARC-0038) |

## The Palerider (reviewed 2026-12-09 ARC-0013 — the game today, `05.02/Palerider.md`; an audit to the subclass standard is coming, Owner 2026-12-09)

English is in the game. The audit can rename any row below.

| English | Meaning | Never |
|---|---|---|
| The Palerider | The subclass | The Eternal (old display name) |
| Blood Reaper · Obliterate · Transfusion · Death's Grasp · Indestructible · Death Ward · Blood Offering · Death's Aspect · Hemoplague · Hemorrhage · Realm of Death · Howl of the Dead | The cards | — |
| Hemoplague: <disease> | The six options of Hemoplague (vanilla disease names: Blinding Sickness, Filth Fever, Flesh Rot, Mindfire, Seizure, Slimy Doom) | — |
| Immortal Blood · Inescapable Destruction · Unbroken · Inured to Undeath | The Ready cards (passive cards) | — |
| Dead Whispers | The utility (speak with a corpse) | — |
| Sorrow · Mourning · Aspect of Sorrow | Awakening tiers I · II · III | — |
| Darkness Rise · Harvest | Tier I's aura · Tier III's extra action on a kill | — |
| The Final Toll | The Aspect card | — |
| 13 - Death | The Arcanum and its Awakening | — |

## Known unresolved terminology issue

**`Crippling Pinch`** (the [[Base Class#Arcane Familiar — L1 (pick 1 of 7)|Crab familiar]]'s attack) points at the LSTag of the vanilla Crab familiar's attack, which in vanilla is actually called **`Maiming Pinch`** (`Beliscão Mutilante` in PT-BR). This mismatch reaches every non-English language until it is fixed; check the loca files before assuming it is resolved.

## How to add a new term

1. Check [[Vanilla Terms Glossary]] first — is this actually a vanilla D&D/BG3 concept? If so, use Larian's official translation, not a new one.
2. If mod-original: check whether the term (or a close variant) already exists in this file or in the target language's `.xml` file — grep for the English term's other occurrences before inventing a rendering.
3. Once translated, the term becomes canon — every future occurrence of that English string must use the same translation. Add the English term to this file; its translation goes in the subclass's localization ticket, so it doesn't drift.
4. Check prose conventions against [[English Writing Style]] before finalizing the English source string itself.
