---
id: 32.01/Starchild
owner: Lore Writer
source: game loca (51 Mods/…/Localization/English/english.xml) + Stats ids, extracted 2026-12-15 with dossier_texts.pl; 21.04/Starchild/DESIGN.md §5, §11; DECISIONS.md SC5, SC9, SC15, SC32, SC48–SC53
reviewed: 2026-10-16 ARC-0023 — created (propagation, 00.08); names of the build (SC32) at the end; 2026-10-17 ARC-0025 — R1–R4 sizes (SC33–SC36): no change; 2026-10-17 ARC-0025 — stage 1 probes (_wip): no change; 2026-12-09 ARC-0038 — subclass names (DECISIONS reworded by the rename, no new decision) checked, no change; 2026-12-09 ARC-0025 — SC37–SC44: tier names First Star and Starfall added, Light in the Dark at 8; 2026-12-09 ARC-0025 — SC45: Narrative gate passed, texts in 55/_wip/Starchild/arc0025/01_texts.md; 2026-12-09 ARC-0025 — SC46: old entries' strings deleted with them (texts F); 2026-12-09 ARC-0025 — SC47 (build ids) checked, no change; 2026-12-15 ARC-0025 — DoD: regenerated from the built game (the rework texts, round 7); the 3.1 texts and the build notes leave
---

# 32.01 · Player-facing text — The Starchild

Every name and description the player reads, **as it is in the game** (the rework, built and played in ARC-0025;
English; `[n]` are the game's parameters, numbers come from `25`). Hidden helpers (`_TECH`, `%%% EMPTY`) show nothing
to the player. The 15 other languages still carry the 3.1 kit's strings (Localization). Polishing the English waits
for the end of the rework (ARC-0006); voice and style: `31.03`.

## Notes for the English polish (ARC-0006)

| Text | Note |
|---|---|
| Solar Wake, Undertow (Tether children) | "Enemies they leave behind" — the game now hits enemies within 3 m of the ally's starting point |
| Flare (container) | "possibly setting them Burning" — Burning comes with the failed save |
| Afterglow | Names the regain and the free Outpouring; the 2-turn duration is only in the tooltip |
| Undying Hope | The status text and the passive repeat each other |

## Spells and cards

| Internal id | Name | Description |
|---|---|---|
| `Projectile_Arcana_Created_Spell_Comet_ShootingStar` | Shooting Star | The star strikes harder. |
| `Projectile_Arcana_Created_Spell_Comet_Sunspark` | Sunspark | Radiant sparks scatter onto enemies nearby, dealing [1] to them. |
| `Projectile_Arcana_Created_Spell_Comet_CrescentDart` | Crescent Dart | The target's movement speed is halved for longer. |
| `Projectile_Arcana_Inner_Spell_FlareCore` | Supernova |  |
| `Projectile_Arcana_Inner_Spell_Outpouring_Sunburn` | Noonday Pour |  |
| `Projectile_Arcana_Inner_Spell_Outpouring_Spill` | Noonday Pour |  |
| `Projectile_Arcana_Inner_Spell_Comet_SunsparkSplash` | Sunspark |  |
| `Projectile_Arcana_Inner_Spell_Hesperus_Spill` | Last Ray |  |
| `Projectile_Arcana_Inner_Spell_CleansingRain_Spill` | Sunshower |  |
| `Projectile_Arcana_Inner_Spell_Rekindle_Spill` | Phoenix Light |  |
| `Shout_Arcana_Created_Spell_SingAHymn_Stars` | Hymn of the Stars | Your light gathers on one ally: your heals are focused and strongest on a single target. |
| `Shout_Arcana_Created_Spell_SingAHymn_Sun` | Hymn of the Sun | Your light radiates: your heals spill onto nearby allies and burn the enemies beside them. |
| `Shout_Arcana_Created_Spell_SingAHymn_Moon` | Hymn of the Moon | Your light comes in a tide: part of each heal now, the rest over the next turns, and those who strike the healed are chilled. |
| `Shout_Arcana_Created_Spell_Lantern_Wayfinder` | Wayfinder | A steady light; Perception and Investigation. |
| `Shout_Arcana_Created_Spell_Lantern_Noonlight` | Noonlight | The brightest light; Insight and Persuasion. |
| `Shout_Arcana_Created_Spell_Lantern_Moonshadow` | Moonshadow | A dim, small light; Deception and Sleight of Hand. |
| `Shout_Arcana_Created_Spell_Hesperus_Hesperus` | Evening Star | The heal is larger. |
| `Shout_Arcana_Created_Spell_Hesperus_LastRay` | Last Ray | Allies beside them are healed a little too. |
| `Shout_Arcana_Created_Spell_Hesperus_Moonrise` | Moonrise | The heal comes as a tide. |
| `Shout_Arcana_Created_Spell_ElpisJar_WishingStar` | Wishing Star | Allies in Dusk or Nightfall heal more. |
| `Shout_Arcana_Created_Spell_ElpisJar_Midsummer` | Midsummer | The light reaches farther. |
| `Shout_Arcana_Created_Spell_ElpisJar_HarvestMoon` | Harvest Moon | Every ally healed keeps a tide. |
| `Shout_Arcana_Created_Spell_LongTwilight_BlueHour` | Blue Hour | Nightfall begins below a third. |
| `Shout_Arcana_Created_Spell_LongTwilight_GoldenHour` | Golden Hour | The twilight reaches farther. |
| `Shout_Arcana_Created_Spell_LongTwilight_LongNight` | Long Night | It lasts longer. |
| `Shout_Arcana_Created_Spell_Dawnbringer_Daystar` | Daystar | The Dawn heals more. |
| `Shout_Arcana_Created_Spell_Dawnbringer_Sunrise` | Sunrise | The Sun's spill heals more. |
| `Shout_Arcana_Created_Spell_Dawnbringer_Moonset` | Moonset | The dawn lasts longer. |
| `Target_Arcana_Util_Gen_SingAHymn` | Sing a Hymn | Sing to one light until your next Long Rest. It shapes every card you cast. |
| `Target_Arcana_Drawn_Gen_Comet` | Comet | Hurl a falling star at a target, slowing it. A hit fills you with Afterglow. |
| `Target_Arcana_Drawn_Gen_Outpouring` | Outpouring | Pour starlight into an ally to heal them, at the cost of some of your own hit points. |
| `Target_Arcana_Created_Spell_Outpouring_LodestarBalm` | Lodestar Balm | A focused heal, all of it on one ally. |
| `Target_Arcana_Created_Spell_Outpouring_NoondayPour` | Noonday Pour | Heal an ally; the light spills onto allies nearby healing them [1] and burns enemies beside them for [2]. |
| `Target_Arcana_Created_Spell_Outpouring_RisingTide` | Rising Tide | Heal an ally now and again at the start of the next 2 turns; those who strike them are chilled. |
| `Target_Arcana_Util_Gen_Lantern` | Lantern | Become the light until your next Long Rest. You and allies nearby gain a bonus to two skills outside combat. |
| `Target_Arcana_Drawn_Gen_Hesperus` | Hesperus | Light the evening star. Until your next Long Rest or combat ends, when an ally falls into Dusk or Nightfall, you can use your reaction to heal them a little and answer it. |
| `Target_Arcana_Inner_Spell_Hesperus_Hesperus` | Evening Star | Heal an ally who has just fallen into Dusk or Nightfall and answer it. The heal is larger. |
| `Target_Arcana_Inner_Spell_Hesperus_LastRay` | Last Ray | Heal an ally who has just fallen into Dusk or Nightfall and answer it. Allies beside them are healed a little too. |
| `Target_Arcana_Inner_Spell_Hesperus_Moonrise` | Moonrise | Heal an ally who has just fallen into Dusk or Nightfall and answer it. More healing comes at the start of their next turn. |
| `Target_Arcana_Drawn_Gen_CleansingRain` | Cleansing Rain | Wash a condition from an ally. On an ally in Dusk or Nightfall, the rain answers it, washes every condition away and heals them a little. |
| `Target_Arcana_Created_Spell_CleansingRain_Starwater` | Starwater | The heal is larger. |
| `Target_Arcana_Created_Spell_CleansingRain_Sunshower` | Sunshower | Allies nearby lose a condition too. |
| `Target_Arcana_Created_Spell_CleansingRain_Moondew` | Moondew | Washed conditions can't return for 2 turns. |
| `Target_Arcana_Drawn_Gen_Rekindle` | Rekindle | Relight the spark of a fallen ally. They return to life in Nightfall. |
| `Target_Arcana_Created_Spell_Rekindle_Nova` | Nova | They return with more hit points: [1] of their maximum. |
| `Target_Arcana_Created_Spell_Rekindle_PhoenixLight` | Phoenix Light | They return with [1] of their hit points. A burst heals allies nearby. |
| `Target_Arcana_Created_Spell_Rekindle_NewMoon` | New Moon | They return with [1] of their hit points and keep a tide of healing for 2 turns. |
| `Target_Arcana_Drawn_Gen_Halo` | Halo | Crown an ally with light: their Armour Class increases by 2. |
| `Target_Arcana_Created_Spell_Halo_Starshield` | Starshield | Their Armour Class increases by 3. |
| `Target_Arcana_Created_Spell_Halo_Corona` | Corona | Their Armour Class increases by 2, and enemies that end their turn within 3m of them are set Burning. |
| `Target_Arcana_Created_Spell_Halo_MoonRing` | Moon Ring | Their Armour Class increases by 2, for 2 turns longer. |
| `Target_Arcana_Drawn_Gen_GuidingLight` | Guiding Light | Mark an enemy with a guiding star. Allies who hit it regain 2 hit points. |
| `Target_Arcana_Created_Spell_GuidingLight_Polaris` | Polaris | Allies who hit it regain 4 hit points instead. |
| `Target_Arcana_Created_Spell_GuidingLight_SunDog` | Sun Dog | When the target dies, the star moves to the nearest enemy. |
| `Target_Arcana_Created_Spell_GuidingLight_Moonpath` | Moonpath | Lasts 2 turns longer, and the target is slowed. |
| `Target_Arcana_Drawn_Gen_ElpisJar` | Elpis' Jar | Open the jar where Hope remained. Heal every ally nearby and answer every Dusk and Nightfall at once. |
| `Target_Arcana_Drawn_Gen_Tether` | Tether | Pull an ally to you along a thread of the Weave, without provoking Opportunity Attacks. An ally in Dusk or Nightfall is freed from being Stunned, Restrained and Paralysed. |
| `Target_Arcana_Created_Spell_Tether_Starline` | Starline | The ally's Armour Class increases until their turn. |
| `Target_Arcana_Created_Spell_Tether_SolarWake` | Solar Wake | Enemies they leave behind are set Burning. |
| `Target_Arcana_Created_Spell_Tether_Undertow` | Undertow | Enemies they leave behind have their movement speed halved. |
| `Target_Arcana_Drawn_Gen_Stillness` | Stillness | Hush the field. Enemies inside are Silenced, and those still inside at the end are Restrained. Enemies inside have Disadvantage on attacks against allies in Dusk or Nightfall. |
| `Target_Arcana_Created_Spell_Stillness_FixedStars` | Fixed Stars | The Restraint is harder to resist. |
| `Target_Arcana_Created_Spell_Stillness_HighNoon` | High Noon | Enemies still inside at the end are also set Burning for 2 turns. |
| `Target_Arcana_Created_Spell_Stillness_Midnight` | Midnight | The Silence lasts a turn longer. |
| `Target_Arcana_Drawn_Gen_LongTwilight` | Long Twilight | Hold the hour at dusk. Allies nearby fall into Dusk below two thirds of their hit points. |
| `Target_Arcana_Drawn_Gen_Flare` | Flare | Call down stellar fire on the area, damaging enemies and possibly setting them Burning. Allies in the area in Dusk or Nightfall are answered. |
| `Target_Arcana_Created_Spell_Flare_Supernova` | Supernova | Enemies within 1m of the centre take an additional [1], halved on a successful Dexterity saving throw. |
| `Target_Arcana_Created_Spell_Flare_SolarFlare` | Solar Flare | The area is larger. |
| `Target_Arcana_Created_Spell_Flare_Moonburn` | Moonburn | Burning lasts longer, and the burnt are caught in the Undertow. |
| `Target_Arcana_Drawn_Gen_Dawnbringer` | Dawnbringer | Bring the dawn early. For 3 turns, your heals answer Dusk as they answer Nightfall, with Dawn. |


## Passives

| Internal id | Name | Description |
|---|---|---|
| `Arcana_Passive_Aspect_Star_Awakening` | 17 - The Star: Awakening | Answer your allies' Dusk and Nightfall during a fight to awaken the Aspect of Hope until combat ends. Each Dusk you answer counts as 1 answer, each Nightfall as 2. Each goal you reach awakens one more tier.Level 3: reach 3 answers to awaken First Star and The Great Star.Level 7: reach 5 answers to also awaken Starfall.Level 12: reach 8 answers to also awaken Eclipse.The Awakening Progress status shows how much is left to the next tier. |
| `Arcana_Passive_Aspect_Star_I` | First Star | The first star of the evening. Once per fight, the first ally who would fall stays standing at 1 hit point, marked by Dusk or Nightfall. Creates The Great Star. |
| `Arcana_Passive_Aspect_Star_II` | Starfall | The first heal of your turn on one ally passes your Hymn to their next hit: the enemy is Dazzled (Stars), caught in the Undertow (Moon) or set Burning (Sun). It deals no damage. |
| `Arcana_Passive_Aspect_Star_III` | Eclipse | In an eclipse the stars come out by day. The first heal of your turn on one ally is focused, radiant and tidal at once, and passes all three conditions. |
| `Arcana_Passive_Dusk` | Dusk | When an ally falls below half their hit points, Dusk falls on them. Your next heal on them answers it and heals more. |
| `Arcana_Passive_Nightfall` | Nightfall | Below a quarter of their hit points, an ally falls into Nightfall instead. Your heal answers it with Dawn: your strongest heal, your Hymn at its peak. |
| `Arcana_Passive_GuidingLight` | Guiding Light | A guiding star marks this creature. Allies who hit it regain 2 hit points. |
| `Arcana_Passive_GuidingLight_Polaris` | Polaris | A guiding star marks this creature. Allies who hit it regain 4 hit points. |
| `Arcana_Passive_LightInTheDark` | Light in the Dark | You can fall into Dusk and Nightfall yourself. While you do, your heals restore an additional [1]. |


## Statuses

| Internal id | Name | Description |
|---|---|---|
| `ASPECT_PROGRESS_STAR` | Awakening Progress | Dusk and Nightfall answered towards your next Awakening tier. |
| `ASPECT_PROGRESS_STAR_I` | Awakening Progress | Answers left to awaken First Star and The Great Star. Each Dusk answered counts 1, each Nightfall 2. |
| `ASPECT_PROGRESS_STAR_II` | Awakening Progress | Answers left to awaken Starfall. Each Dusk answered counts 1, each Nightfall 2. |
| `ASPECT_PROGRESS_STAR_III` | Awakening Progress | Answers left to awaken Eclipse. Each Dusk answered counts 1, each Nightfall 2. |
| `STARCHILD_HYMN_STARS` | Hymn of the Stars | Your light gathers on one ally: your heals are focused and strongest on a single target. |
| `STARCHILD_HYMN_SUN` | Hymn of the Sun | Your light radiates: your heals spill onto nearby allies and burn the enemies beside them. |
| `STARCHILD_HYMN_MOON` | Hymn of the Moon | Your light comes in a tide: part of each heal now, the rest over the next turns, and those who strike the healed are chilled. |
| `STARCHILD_UNSUNG` | Unsung | Your light flickers, dim and waiting. Sing a Hymn to choose your light. |
| `STARCHILD_DUSK` | Dusk | Dusk falls on this ally. The Starchild's next heal answers it. |
| `STARCHILD_NIGHTFALL` | Nightfall | Night has fallen on this ally. The Starchild's next heal brings the Dawn. |
| `STARCHILD_ANSWERED_DUSK_TECH` | Dusk |  |
| `STARCHILD_ANSWERED_NIGHTFALL_TECH` | Nightfall |  |
| `STARCHILD_AFTERGLOW` | Afterglow | Regains hit points at the end of each turn. While it lasts, Outpouring costs no hit points. |
| `STARCHILD_SPILL_TECH` | %%% EMPTY |  |
| `STARCHILD_FIRST_HEAL_TECH` | %%% EMPTY |  |
| `STARCHILD_LANTERN_STARS` | Wayfinder | Sheds a steady light. This character and allies within [1] have a +1 bonus to Perception and Investigation checks. No effect in combat. |
| `STARCHILD_LANTERN_SUN` | Noonlight | Sheds the brightest light. This character and allies within [1] have a +1 bonus to Insight and Persuasion checks. No effect in combat. |
| `STARCHILD_LANTERN_MOON` | Moonshadow | Sheds a dim, small light. This character and allies within [1] have a +1 bonus to Deception and Sleight of Hand checks. No effect in combat. |
| `STARCHILD_LANTERN_STARS_ALLY` | Wayfinder | Has a +1 bonus to Perception and Investigation checks while near the Wayfinder's light. |
| `STARCHILD_LANTERN_SUN_ALLY` | Noonlight | Has a +1 bonus to Insight and Persuasion checks while near the Noonlight. |
| `STARCHILD_LANTERN_MOON_ALLY` | Moonshadow | Has a +1 bonus to Deception and Sleight of Hand checks while near the Moonshadow. |
| `STARCHILD_HESPERUS` | Hesperus | When an ally within [1] falls into Dusk or Nightfall, you can use your reaction to heal them and answer it. |
| `STARCHILD_HESPERUS_SPENT` | %%% EMPTY |  |
| `STARCHILD_MOONDEW` | Moondew | Can't be poisoned, diseased, paralysed or blinded. |
| `STARCHILD_MOONDEW_FULL` | Moondew | Immune to every condition Cleansing Rain washed away. |
| `STARCHILD_HALO` | Halo | Crowned with light. Armour Class increased by 2. |
| `STARCHILD_HALO_STARSHIELD` | Starshield | Crowned with light. Armour Class increased by 3. |
| `STARCHILD_HALO_CORONA` | Corona | Crowned with light. Armour Class increased by 2. Enemies that end their turn within 3m are set Burning. |
| `STARCHILD_GUIDING_LIGHT` | Guiding Light | A guiding star marks this creature. Allies who hit it regain 2 hit points. |
| `STARCHILD_GUIDING_LIGHT_POLARIS` | Polaris | A guiding star marks this creature. Allies who hit it regain 4 hit points. |
| `STARCHILD_GUIDING_LIGHT_SUNDOG` | Sun Dog | A guiding star marks this creature. Allies who hit it regain 2 hit points. When it dies, the star moves to the nearest enemy. |
| `STARCHILD_GUIDING_LIGHT_MOONPATH` | Moonpath | A guiding star marks this creature. Allies who hit it regain 2 hit points. Its movement speed is reduced by 3m. |
| `STARCHILD_STARLINE` | Starline | Drawn along a starline. Armour Class increased by 2 until the start of this creature's turn. |
| `STARCHILD_UNDERTOW` | Undertow | Caught in the undertow. Movement speed halved. |
| `STARCHILD_STILLNESS` | Stillness | The field is still. This creature is Silenced and has Disadvantage on attacks against allies in Dusk or Nightfall. When the stillness leaves it, it must succeed a Strength saving throw or be Restrained. |
| `STARCHILD_STILLNESS_AURA` | Stillness | Hush the field. Enemies inside are Silenced, and those still inside at the end are Restrained. Enemies inside have Disadvantage on attacks against allies in Dusk or Nightfall. |
| `STARCHILD_LONG_TWILIGHT` | Long Twilight | The hour is held at dusk. This creature falls into Dusk below two thirds of its hit points. |
| `STARCHILD_DAWNBRINGER` | Dawnbringer | The dawn comes early. Your heals answer Dusk as they answer Nightfall, with Dawn. |
| `STARCHILD_DAWNBRINGER_DAYSTAR` | Daystar | The Dawn heals more. |
| `STARCHILD_DAWNBRINGER_SUNRISE` | Sunrise | The Sun's spill heals more. |
| `STARCHILD_UNDYING_HOPE` | Undying Hope | If this creature would fall, it stays standing at 1 hit point instead, marked by Dusk or Nightfall. Once per fight: the first ally to fall spends it for everyone. |
| `STARCHILD_GREAT_STAR` | The Great Star | A great star shines over the field. On each of your turns, it heals the ally in Dusk or Nightfall with the fewest hit points and answers the mark. |
| `STARCHILD_RAIN_CLEANSE` | %%% EMPTY |  |
| `STARCHILD_STARFALL_STARS` | Starfall: Stars | Your next hit on an enemy within 2 turns leaves it Dazzled for 1 turn. |
| `STARCHILD_STARFALL_SUN` | Starfall: Sun | Your next hit on an enemy within 2 turns sets it Burning for 2 turns. |
| `STARCHILD_STARFALL_MOON` | Starfall: Moon | Your next hit on an enemy within 2 turns halves its movement speed for 2 turns. |
| `STARCHILD_DAZZLED` | Dazzled | Blinded by starlight. Attack rolls are reduced by [1]. |
| `STARCHILD_DAWN` | Dawn | The Starchild's heal on this ally is a Dawn: it heals more, and her Hymn is at its peak. |
| `STARCHILD_CORONA_HEAT` | Corona Heat |  |
| `STARCHILD_UNDYING_HOPE_DOWNED` | Undying Hope |  |


## Reactions

| Internal id | Name | Description |
|---|---|---|
| `Interrupt_Arcana_Inner_Reaction_Hesperus_Hesperus` | Evening Star | Heal an ally who has just fallen into Dusk or Nightfall and answer it. The heal is larger. |
| `Interrupt_Arcana_Inner_Reaction_Hesperus_LastRay` | Last Ray | Heal an ally who has just fallen into Dusk or Nightfall and answer it. Allies beside them are healed a little too. |
| `Interrupt_Arcana_Inner_Reaction_Hesperus_Moonrise` | Moonrise | Heal an ally who has just fallen into Dusk or Nightfall and answer it. More healing comes at the start of their next turn. |

## Names: the 3.1 kit → the rework (history)

Internal ids of the 3.1 kit left the game with the build; the rework's ids are in the tables above.

| Internal id today | Name today | Container after the build | Stars · Sun · Moon children |
|---|---|---|---|
| `Projectile_Arcana_Drawn_Spell_Starcall` | Starcall | **Comet** | Shooting Star · Sunspark · Crescent Dart |
| `REJUVENATION` | Rejuvenation | **Afterglow** (status) | — |
| `Target_Arcana_Drawn_Spell_AstralInfusion` | Astral Infusion | **Outpouring** | Lodestar Balm · Noonday Pour · Rising Tide |
| `Shout_Arcana_Drawn_Passive_LunarWisp` | Lunar Wisp | **Hesperus** | Evening Star · Last Ray · Moonrise |
| `Target_Arcana_Drawn_Spell_SolarPurge` | Solar Purge | **Cleansing Rain** | Starwater · Sunshower · Moondew |
| `Teleportation_Arcana_Drawn_Spell_Starbreath` | Starbreath | **Rekindle** | Nova · Phoenix Light · New Moon |
| `Target_Arcana_Drawn_Spell_LunarAegis` | Lunar Aegis | **Halo** | Starshield · Corona · Moon Ring |
| `Shout_Arcana_Drawn_Spell_StarRadiance` | Star Radiance | **Guiding Light** | Polaris · Sun Dog · Moonpath |
| `Shout_Arcana_Drawn_Spell_Wish` | Wish | **Elpis' Jar** | Wishing Star · Midsummer · Harvest Moon |
| `Target_Arcana_Drawn_Spell_MoonGravity` | Moon Gravity | **Tether** | Starline · Solar Wake · Undertow |
| `Target_Arcana_Drawn_Spell_Equinox` | Equinox | **Stillness** | Fixed Stars · High Noon · Midnight |
| `Shout_Arcana_Drawn_Spell_AstralFortitude` | Astral Fortitude | **Long Twilight** | Blue Hour · Golden Hour · Long Night |
| `Target_Arcana_Drawn_Spell_SolarFlare` | Solar Flare | **Flare** | Supernova · Solar Flare · Moonburn |
| `Shout_Arcana_Drawn_Spell_StellarGrace` | Stellar Grace | **Dawnbringer** | Daystar · Sunrise · Moonset |
| `Target_Arcana_Drawn_Spell_LucentSingularity` (+ vanilla Light) | Lucent Singularity | **Lantern** (cantrip) | Wayfinder · Noonlight · Moonshadow |
| `Shout_Arcana_Created_Spell_Aspect_WishUponAStar` | Wish Upon a Star | **The Great Star** (Aspect card, no children) | — |
| `Arcana_Passive_StellarAnchor` | Stellar Anchor | **Light in the Dark** (passive, level 8) | — |
| — (new) | — | **Sing a Hymn** | Hymn of the Stars · Hymn of the Sun · Hymn of the Moon |
| — (new) | — | **Unsung**, **Dusk**, **Nightfall**, **Dawn**, **Dazzled**, **Tide**, **First Star** (Tier I), **Starfall** (Tier II), **Eclipse** (Tier III), **Undying Hope** (Tier I) | — |
| `Zone_Arcana_Drawn_Spell_FinalSpark` · `…_FinalSpark_Recreate` | Final Spark · Recast Final Spark | leave (SC26) | — |
| Cosmic Omen (vanilla) | Cosmic Omen | leaves; Sing a Hymn takes level 1 (SC26) | — |
| Beacon · Sunrise · Aspect of Hope · Moonlit · Sunlit | — | leave (SC16–SC19) | — |
