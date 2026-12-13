# ARC-0025 — the build's texts (approved, Narrative gate 32.04 passed 2026-12-09, SC45)

Source: names SC32, SC38; rules `21.04/Starchild/DESIGN.md` §4–§8 (SC0–SC44); values `25` (`*_Starchild_*`). Style:
`31.03` and the measured Larian corpus — British spelling, no em dash, single quotes, `[n]` as a noun phrase, the first
mention tagged. A spell `Description` is one imperative line; the fine print goes to `ExtraDescription`. Each child's
tooltip speaks for its own light only (SC22). Ids from DESIGN §12.5 (approved with the Design gate); old entries
are deleted (SC46). `[n]` values come from `25` through `DescriptionParams`, never typed by hand.

**Vanilla name check** (`english.xml` and the Stats of Shared, Gustav and GustavX, read 2026-12-09; 4,982 display
names): no Starchild spell, passive or status name matches a vanilla one except **Comet** (vanilla weapon action
`Throw_MAG_WeaponAction_CometThrow`, "Comet") and **Lantern** (63 items, no spell). No proposed status or passive id
exists in vanilla. Verdict asked in the gate: keep both (a weapon action and an item, never in her spellbook), or rename.

## A · The subclass

| # | String | Draft |
|---|---|---|
| A1 | Name | The Starchild *(unchanged)* |
| A2 | Class description | Mystra wove the Starchild from the light that remains after disaster, a thread of hope that never stops shining. Each dawn they sing to one light, the stars, the sun or the moon, and answer allies in their darkest hour. |
| A3 | Panel line | The Starchild sings one light a day and heals hardest when hope is thinnest. |
| A4 | Tag line | We sing to the sky each dawn, and no one we love falls into the dark alone. |

## B · The Hymns (SC2–SC5, SC23)

| # | Entry | Field | Draft |
|---|---|---|---|
| B1 | `Target_Arcana_Util_Gen_SingAHymn` | Name · Description | Sing a Hymn · Sing to one light until your next Long Rest. It shapes every card you cast. |
| B2 | 〃 | ExtraDescription | Once per Long Rest. In combat, while `<LSTag Type="Status" Tooltip="STARCHILD_UNSUNG">`Unsung`</LSTag>`, singing takes a bonus action. |
| B3 | `Shout_Arcana_Created_Spell_SingAHymn_Stars` · `STARCHILD_HYMN_STARS` | Name · Description | Hymn of the Stars · Your light gathers on one ally: your heals are focused and strongest on a single target. |
| B4 | `…_SingAHymn_Sun` · `STARCHILD_HYMN_SUN` | Name · Description | Hymn of the Sun · Your light radiates: your heals spill onto nearby allies and burn the enemies beside them. |
| B5 | `…_SingAHymn_Moon` · `STARCHILD_HYMN_MOON` | Name · Description | Hymn of the Moon · Your light comes in a tide: part of each heal now, the rest over the next turns, and those who strike the healed are chilled. |
| B6 | `STARCHILD_UNSUNG` | Name · Description | Unsung · Your light flickers, dim and waiting. Sing a Hymn to choose your light. *(SC5, approved)* |

## C · Dusk, Nightfall and Dawn (SC8–SC12)

| # | Entry | Field | Draft |
|---|---|---|---|
| C1 | `Arcana_Passive_Dusk` | Name · Description | Dusk · When an ally falls below half their hit points, `<LSTag Type="Status" Tooltip="STARCHILD_DUSK">`Dusk`</LSTag>` falls on them. Your next heal on them answers it and heals more. |
| C2 | 〃 | ExtraDescription | A mark appears each time an ally drops past the threshold. Healing them back above it, from any source, lifts it. A Downed ally carries no mark. |
| C3 | `STARCHILD_DUSK` | Name · Description | Dusk · Dusk falls on this ally. The Starchild's next heal answers it. *(SC9, approved draft)* |
| C4 | `Arcana_Passive_Nightfall` | Name · Description | Nightfall · Below a quarter of their hit points, an ally falls into `<LSTag Type="Status" Tooltip="STARCHILD_NIGHTFALL">`Nightfall`</LSTag>` instead. Your heal answers it with Dawn: your strongest heal, your Hymn at its peak. |
| C5 | `STARCHILD_NIGHTFALL` | Name · Description | Nightfall · Night has fallen on this ally. The Starchild's next heal brings the Dawn. |
| C6 | `Arcana_Passive_LightInTheDark` | Name · Description | Light in the Dark · You can fall into Dusk and Nightfall yourself. While you do, your heals restore an additional [1]. |
| C7 | 〃 | ExtraDescription | Your own mark isn't answered by heals. The bonus doesn't add to a Dawn. |

## D · Cards — the container and one line per child

Container `Description` = the shared rule; each child = its name and its light's line. `[1]` the heal / damage, `[2]` the
answer bonus, from `25`.

| # | Container → child | Draft |
|---|---|---|
| D1 | **Comet** | Hurl a falling star at a target, slowing it. A hit fills you with `<LSTag Type="Status" Tooltip="STARCHILD_AFTERGLOW">`Afterglow`</LSTag>`. |
| D2 | Shooting Star · Sunspark · Crescent Dart | Shooting Star: the star strikes harder. · Sunspark: radiant sparks scatter onto enemies nearby. · Crescent Dart: the target's movement speed is halved for longer. |
| D3 | `STARCHILD_AFTERGLOW` | Afterglow · Regains hit points at the end of each turn. While it lasts, Outpouring costs no hit points. *(Owner 2026-12-09: free while it lasts; was "The next Outpouring costs no hit points.")* |
| D4 | **Outpouring** | Pour starlight into an ally to heal them, at the cost of some of your own hit points. ExtraDescription: Costs [1] of your maximum hit points unless you have Afterglow. Can't be cast at [2] hit points or fewer. |
| D5 | Lodestar Balm · Noonday Pour · Rising Tide | Lodestar Balm: a focused heal, all of it on one ally. · Noonday Pour: heal an ally; the light spills onto allies nearby and burns enemies beside them. · Rising Tide: heal an ally now and again at the start of the next 2 turns; those who strike them are chilled. |
| D6 | **Hesperus** | Light the evening star. Until your next Long Rest or combat ends, when an ally falls into Dusk or Nightfall, you can use your reaction to heal them a little and answer it. |
| D7 | Hesperus · Last Ray · Moonrise | Hesperus: the heal is larger. · Last Ray: allies beside them are healed a little too. · Moonrise: the heal comes as a tide. |
| D8 | **Cleansing Rain** | Wash a condition from an ally. On an ally in Dusk or Nightfall, the rain answers it, washes every condition away and heals them a little. |
| D9 | Starwater · Sunshower · Moondew | Starwater: the heal is larger. · Sunshower: allies nearby lose a condition too. · Moondew: washed conditions can't return for 2 turns. |
| D10 | **Rekindle** | Relight the spark of a fallen ally. They return to life in Nightfall. |
| D11 | Nova · Phoenix Light · New Moon | Nova: they return with more hit points. · Phoenix Light: a burst heals allies nearby. · New Moon: they keep a tide of healing for 2 turns. |
| D12 | **Halo** | Crown an ally with light. While they are in Dusk or Nightfall, their Armour Class increases. |
| D13 | Starshield · Corona · Moon Ring | Starshield: the bonus is larger. · Corona: enemies that hit them are set Burning. · Moon Ring: lasts 2 turns longer. |
| D14 | **Guiding Light** | Mark an enemy with a guiding star. Allies in Dusk or Nightfall who hit it regain hit points. |
| D15 | Polaris · Sun Dog · Moonpath | Polaris: they regain more. · Sun Dog: when the target dies, the star moves to the nearest enemy. · Moonpath: lasts 2 turns longer, and the target is slowed. |
| D16 | **Elpis' Jar** | Open the jar where Hope remained. Heal every ally nearby and answer every Dusk and Nightfall at once. |
| D17 | Wishing Star · Midsummer · Harvest Moon | Wishing Star: allies in Dusk or Nightfall heal more. · Midsummer: the light reaches farther. · Harvest Moon: every ally healed keeps a tide. |
| D18 | **Tether** | Pull an ally to you along a thread of the Weave, without provoking Opportunity Attacks. An ally in Dusk or Nightfall is freed from being Stunned, Restrained and Paralysed. |
| D19 | Starline · Solar Wake · Undertow | Starline: the ally's Armour Class increases until their turn. · Solar Wake: enemies they leave behind are set Burning. · Undertow: enemies they leave behind have their movement speed halved. |
| D20 | **Stillness** | Hush the field. Enemies inside are Silenced, and those still inside at the end are Restrained. Enemies inside have Disadvantage on attacks against allies in Dusk or Nightfall. |
| D21 | Fixed Stars · High Noon · Midnight | Fixed Stars: the Restraint is harder to resist. · High Noon: the zone is larger. · Midnight: the Silence lasts a turn longer. |
| D22 | **Long Twilight** | Hold the hour at dusk. Allies nearby fall into Dusk below two thirds of their hit points. |
| D23 | Blue Hour · Golden Hour · Long Night | Blue Hour: Nightfall begins below a third. · Golden Hour: the twilight reaches farther. · Long Night: it lasts longer. |
| D24 | **Flare** | Call down stellar fire on the area, damaging enemies and possibly setting them Burning. Allies in the area in Dusk or Nightfall are answered. |
| D25 | Supernova · Solar Flare · Moonburn | Supernova: the target at the centre takes more damage. · Solar Flare: the area is larger. · Moonburn: Burning lasts longer, and the burnt are slowed. |
| D26 | **Dawnbringer** | Bring the dawn early. For 3 turns, your heals answer Dusk as if it were Nightfall. |
| D27 | Daystar · Sunrise · Moonset | Daystar: the Dawn heals more. · Sunrise: the Sun's spill heals more (Owner 2026-12-13). · Moonset: the dawn lasts longer. |
| D28 | **Lantern** | Become the light until your next Long Rest. You and allies nearby gain a bonus to two skills outside combat. |
| D29 | Wayfinder · Noonlight · Moonshadow | Wayfinder: a steady light; Perception and Investigation. · Noonlight: the brightest light; Insight and Persuasion. · Moonshadow: a dim, small light; Deception and Sleight of Hand. |

## E · The Awakening (SC17, SC38, standard §7.1)

| # | Entry | Field | Draft |
|---|---|---|---|
| E1 | `Arcana_Passive_Aspect_Star_Awakening` | Name · Description | 17 - The Star: Awakening · Answer your allies' Dusk and Nightfall to awaken the Aspect of Hope until combat ends. Each Dusk counts 1, each Nightfall 2. Tiers: `<LSTag Type="Status" Tooltip="FIRST_STAR">`First Star`</LSTag>`, `<LSTag Type="Status" Tooltip="STARFALL">`Starfall`</LSTag>`, `<LSTag Type="Status" Tooltip="ECLIPSE">`Eclipse`</LSTag>`, and the card `<LSTag Type="Spell" Tooltip="Shout_Arcana_Created_Spell_Aspect_TheGreatStar">`The Great Star`</LSTag>`. The `<LSTag Type="Status" Tooltip="ASPECT_PROGRESS_STAR">`Awakening Progress`</LSTag>` status shows how much is left to the next tier. |
| E2 | `FIRST_STAR` | Name · Description | First Star · The first star of the evening. Once per fight, the first ally who would fall stays standing at 1 hit point, marked by Dusk or Nightfall. Creates The Great Star. |
| E3 | `STARFALL` | Name · Description | Starfall · The first heal of your turn on one ally passes your Hymn to their next hit: the enemy is Dazzled (Stars), slowed (Moon) or set Burning (Sun). It deals no damage. |
| E4 | `ECLIPSE` | Name · Description | Eclipse · In an eclipse the stars come out by day. The first heal of your turn on one ally is focused, radiant and tidal at once, and passes all three conditions. |
| E5 | `ASPECT_AWAKENED_STAR_I / _II / _III` | Description | First Star: [as E2] · Starfall: [as E3] · Eclipse: [as E4], cumulative. |
| E6 | `Shout_Arcana_Created_Spell_Aspect_TheGreatStar` | Name · Description | The Great Star · Raise the great star over the field. For 2 turns, on each of your turns it heals the ally in Dusk or Nightfall with the fewest hit points and answers the mark. |
| E7 | 〃 | ExtraDescription | It heals with the stars' light whatever Hymn you sang, as strongly as your highest spell slot, and costs no slot. |
| E8 | `STARCHILD_DAZZLED` | Name · Description | Dazzled · Blinded by starlight. Attack rolls are reduced by [1]. |
| E9 | `STARCHILD_TIDE` | Name · Description | Tide · Healing comes in a tide. Regains hit points at the start of each turn. |

## F · Deleted

Every string of the 3.1 kit's entries that leave (DESIGN §12.5 "Removed from the game") is deleted with its entry
(SC46), unless another entry still uses it.
