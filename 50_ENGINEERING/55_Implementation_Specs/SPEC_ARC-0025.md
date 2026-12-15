---
id: SPEC_ARC-0025
ticket: ARC-0025
status: ready
implementation: claude
author: Mod Engineer
updated: 2026-12-09
---

# SPEC_ARC-0025 · The Starchild, refining build — implementation plan

> Technical source for building the Starchild (XVII · The Star) **from the approved design** (SC0–SC46; Design and
> Narrative gates passed, SC45). The Owner decided (2026-12-09) that **Claude implements the whole build** and there is
> **no `TOOLKIT_ARC-0025`** (OR-3 entry in the ticket log): Claude writes the Stats, lists, progression, level map and
> goals straight into the mod, one `[fechado] ARC-0025` message at a time, in the order below (OR-5), and the Owner
> reloads the project in the Toolkit before saving anything there. The tests, level by level, are
> **`61.02/Starchild/QA_ARC-0025.md`**.

**Intent** (ARC-0025): *the Starchild sings one light a day and answers allies in their darkest hour — Dusk, Nightfall,
and the Dawn her heal brings.*

**Design:** `21.04/Starchild/DESIGN.md` · **Decisions:** `21.04/Starchild/DECISIONS.md` · **Numbers:** `25`
(`25.01/SPL_Starchild_*`, `25.02/FEAT_Starchild_*`, `25.03/STA_Starchild_*`) — **`25` wins** over the stage-0 tables of the
appendix (SC37–SC44 moved levels and Flare's base after them) · **Texts:** `55/_wip/Starchild/arc0025/01_texts.md`
(Narrative gate `32.04/ARC-0025_Starchild.md`) · **Balance:** `22.05/Starchild.md` · **Ids:** DESIGN §12.5.

## Global constraints

- Everything in Stats / LSX / Osiris; **no Script Extender** in the mechanic (console edition, OR-14). The PC deck
  entries (`CardDB.lua`) are the last feature.
- **Stats order (OR-61):** every new entry goes in the Starchild block of the file of its type (`STARCHILD SPELLS`,
  `STARCHILD STATUS`, `STARCHILD PASSIVES`, `STARCHILD INTERRUPTS` — the last is new, opened before `VANILLA
  MODIFICATIONS` in `Interrupt.txt`), in the order of this spec's features (the level the player receives it); each card
  is container → container variants → each child → its variants; a status follows the feature that creates it, the
  Awakening's last; a parent comes before its `using` children. The `.stats` copy keeps the same order.
- **Old entries (OR-62, SC46):** the 3.1 kit is deleted, not kept (feature 0).
- **Two copies and a backup (OR-12)** for every write: `.txt` + `.stats`, `.lsx` + `.tbl`; back up first in
  `94_Safety_Backups/ARC-0025_<date>/`, then `sync_data`. Count entries before and after each write (a repeated field, a
  bad enum or a decimal in an Integer field makes the Toolkit drop every entry after it).
- Ids exactly as DESIGN §12.5 (SC45, OR-59). An id this spec needs beyond that table is listed under **New ids** and is
  not written before the Owner's OK.
- **Card pattern** (mod): `TargetConditions` carries `not HasPassive('ARCANA_IS_CARD', context.Source)`. Every card is a
  **container** on the `Target_Arcana_Drawn_Gen_PounceShelter` pattern: the container holds `Level`, `UseCosts`
  (`<ActionPoint|BonusActionPoint>:1;SpellSlotsGroup:1:1:<level>`), `ContainerSpells "<Stars>;<Sun>;<Moon>"` and
  `SpellFlags "…;IsLinkedSpellContainer"`; each child has `using "<container>"`, `SpellContainerID "<container>"`,
  `ContainerSpells ""` and its own type (a `Shout` or `Projectile` child of a `Target` container, as *Pounce* is —
  **P1** for `Shout`). The cost sits on the container (Hemoplague and Pounce / Shelter both do; DESIGN §12.2 said "on
  the children" — corrected).
- **Hymn lock:** each child carries `RequirementConditions "HasStatus('STARCHILD_HYMN_<X>')"` — greyed out without its
  Hymn (vanilla rage-only spells: `RequirementConditions "HasStatus('SG_Rage')"`, 7×) — **P2**.
- Every value traces to `25`; every vanilla function or field cites its anchor (Stats read from Shared / Gustav /
  GustavX on 2026-12-09 with `Divine.exe`; Osiris signatures `story_header.div`, line numbers `:n`). Where there is none,
  the item is a **probe** (P#) with a plan B and a QA test.
- Generated, never written by hand: upcast variants (`gen_upcast_variants.pl`, containers and children); the Awakening
  countdown (`gen_awakening_progress.pl`).
- Project rules: visible statuses `ForceOverhead`; visible passives `Properties "Highlighted"`; every player-cast spell
  has `SpellAnimation` and `CastTextEvent` (`check_castable.pl` before `--apply`); effect fields take **MultiEffectInfo**
  UUIDs; custom Khonsu functions never in `BoostConditions`; level checks `ClassLevelHigherOrEqualThan(N,'Arcana')`.
- **Osiris: one goal per feature** (OR-16): header with what it runs, its DBs, what it reads and the PROCs it calls;
  goals answer one event in alphabetical order, so a rule that must follow another goal's work runs through a PROC.
  CRLF, ASCII; the Owner compiles (OR-15), Claude reads `Story/log.txt`.

## Osiris goals — one per feature

| Goal | Feature | What it runs | DBs | Hooks |
|---|---|---|---|---|
| `ARCANA_Starchild_Hymns` | *Sing a Hymn* (§1) | Unsung after a long rest; singing removes it | — | `LongRestFinished()` (:1250), `StatusApplied` (:1169) |
| `ARCANA_Starchild_Dusk` | *Dusk* / *Nightfall* (§2, §8) | The marks on downward crossings; rising steps back or clears; Downed clears; the *Dawn* status (§8); hooks for the features that change the marks | `DB_ARCANA_Starchild_HP(Char, Pct)` (last %), `DB_ARCANA_Starchild_Known(SC)`, `_Lines`, `_DawnOn` (transient) | `HitpointsChanged` (:1163), `DownedChanged` (:391); defines `PROC_ARCANA_Starchild_Answered`, `QRY_ARCANA_Starchild_Marks`; calls the hooks `PROC_ARCANA_Starchild_LinesMove`, `PROC_ARCANA_Starchild_DawnWhy` |
| `ARCANA_Starchild_LightInTheDark` | *Light in the Dark* (§13) | She marks herself too | — | answers `QRY_ARCANA_Starchild_Marks` |
| `ARCANA_Starchild_LongTwilight` | *Long Twilight* (§16) | Dusk line ⅔, Blue Hour's Nightfall line ⅓ | changes `DB_ARCANA_Starchild_Lines` | answers `PROC_ARCANA_Starchild_LinesMove` |
| `ARCANA_Starchild_Dawnbringer` | *Dawnbringer* (§18) | Dusk shows *Dawn* while Dawnbringer shines | writes `DB_ARCANA_Starchild_DawnOn` | `StatusApplied`/`StatusRemoved` of `STARCHILD_DAWNBRINGER`; answers `PROC_ARCANA_Starchild_DawnWhy` |
| `ARCANA_Starchild_Lantern` | *Lantern* (§5) | The light off in combat, back after it | `DB_ARCANA_Starchild_Lantern(SC, Status)` | `EnteredCombat` (:1194), `CombatEnded` (:1199) |
| `ARCANA_Starchild_TheGreatStar` | *The Great Star* (§20) | While the star shines: on the cast and at her turn start, the marked ally with the lowest HP gets the hidden heal | `DB_ARCANA_Starchild_Best(SC, Ally, Pct)` (transient) | `StatusApplied`, `TurnStarted` (:1205), `UseSpell` (:1060) |
| `ARCANA_Starchild_Outpouring` | *Outpouring* (§4) | Every Outpouring heals one ally; the marks and the first-heal gate read before the heal; after it: the answer, Noonday Pour's spill and Sunburn, the Awakening's riders on a first heal, the gate spent | `DB_ARCANA_Starchild_Pour`, `_PourSpill` (tables); `_PourTarget`, `_PourCast`, `_PourAnswer`, `_PourFirst` (one cast) | `UsingSpellOnTarget`, `CastSpell`, `CastedSpell`, `CastSpellFailed`, `ObjectTimerFinished`; calls `PROC_ARCANA_Starchild_Answered`, `_FirstHeal`, `_HealSpent` |
| `ARCANA_Starchild_Comet` | *Comet* Sunspark (§3) | The splash around the target hit | `DB_ARCANA_Starchild_Spark` (table), `_Sparking` | `CastSpell`, `StatusApplied`, `ObjectTimerFinished`; `CreateExplosion` |
| `ARCANA_Starchild_Hesperus`, `_CleansingRain`, `_Rekindle` | *Hesperus* (§6), *Cleansing Rain* (§7), *Rekindle* (§9) | Each its Sun child's spill around the ally, set off by a hidden status | `DB_ARCANA_Starchild_HesperusBurst`, `_RainBurst`, `_RekindleBurst` (tables) | `StatusApplied`, `ObjectTimerFinished`; `CreateExplosion` |
| `ARCANA_Aspect_Star` | The Awakening (§19) | **Rewritten**: the COUNT goal (Dusk 1, Nightfall 2), the tiers, *Undying Hope*'s mark by level; Tiers II / III on her first heal (Starfall, Tide, Eclipse spill), the first-heal gate, the `STARCHILD_HEAL_TECH_<N>` answer | the `ARCANA_Aspect_Common` rows; `DB_ARCANA_Starchild_Starfall`, `_EclipseShape`, `_HealTech`, `_HymnStatus` (tables) | answers `PROC_ARCANA_Starchild_Answered`; `PROC_ARCANA_Aspect_OnTier`; defines `PROC_ARCANA_Starchild_FirstHeal`, `_HealSpent` |

**Split 2026-12-13 (OR-16, `[fechado] ARC-0025`; Owner: "Sim, separar tudo"; backup of the game goals in the session scratchpad, `_wip/Starchild/arc0025` goal copies).** Outpouring and Dusk held several features; the table above is the new layout, 10 goals (7 new). Where order matters the core goal calls a hook PROC (`LinesMove` after the default lines, `DawnWhy` inside `DawnCheck`) instead of a second copy of the event. Each spill has its own timer. Rule-by-rule diff against the old goals: nothing lost or duplicated; check_osiris 53 goals, 0 errors.

Whole in Stats, no goal: every card but Outpouring, Sunspark and the Sun children's spills, *Hesperus*'s reactions,
*Afterglow*, the tide.

**How a heal tells Osiris it answered a mark:** the child's functor, under `IF(HasStatus('STARCHILD_DUSK'))` or
`IF(HasStatus('STARCHILD_NIGHTFALL'))`, applies `STARCHILD_ANSWERED_DUSK_TECH` / `_NIGHTFALL_TECH` to the target (duration
0, source the Starchild) **before** `RemoveStatus`; `ARCANA_Starchild_Dusk` answers `StatusApplied(_Ally,
"STARCHILD_ANSWERED_<M>_TECH", _SC, _)` and calls `PROC_ARCANA_Starchild_Answered` (the Lionheart's `_TECH` → ledger
pattern). The same two statuses serve Hesperus, Cleansing Rain, Flare, Elpis' Jar and The Great Star. Outpouring no
longer uses them (2026-12-13): `ARCANA_Starchild_Outpouring` reads the mark on `CastSpell` and calls the PROC itself.

## New ids (extension of DESIGN §12.5) — approved by the Owner 2026-12-09 (SC47)

| Rule | Id | Why |
|---|---|---|
| A heal reports its answer to Osiris | `STARCHILD_ANSWERED_DUSK_TECH`, `STARCHILD_ANSWERED_NIGHTFALL_TECH` | the count and the step back need an event; the `_TECH` pattern of the Lionheart's Courage |
| The Moon's tide, by size | `STARCHILD_TIDE_1`…`_6` (one per slot level) and `STARCHILD_TIDE_GREAT`; **`_7`…`_12`** for the Dawn (pulses doubled, Owner 2026-12-09) | a tide's `TickFunctors` carry fixed dice; one status per slot, like `LIONHEART_POUNCE_N` (DESIGN had one `STARCHILD_TIDE`) |
| Halo's AC and Starshield | `STARCHILD_HALO`, `STARCHILD_HALO_STARSHIELD`, `STARCHILD_HALO_CORONA` | three different boosts on the ally |
| Statuses the design named only by their card | `STARCHILD_COMET_SLOW`, `STARCHILD_MOONDEW`, `STARCHILD_STARLINE`, `STARCHILD_STILLNESS`, `STARCHILD_STILLNESS_AURA`, `STARCHILD_LONG_TWILIGHT_BLUE` | one carrier per effect (Comet's slow, Moondew, Starline, the zone, Blue Hour) |
| The Great Star's level-map table | `Starchild_GreatStar` (`Levelmaps/LevelMapValues.lsx`) | DESIGN §12.3 put it in `Data.txt`; the mod's tables live in `LevelMapValues.lsx` (`Heartsong_Die4`, `Catharsis_Damage`) |
| Outpouring (§4), Owner 2026-12-09 | `Arcana_Passive_RisingTideChill` (hidden, `OnAttacked`, on every tide); `Projectile_Arcana_Inner_Spell_Outpouring_Sunburn` (the burn, 2 m: 1.5 rounded up, Owner 2026-12-13, an Integer field); `STARCHILD_SPILL_TECH` (keeps the target out of its own spill; on her, marks a Dawn spill) | the chill needs an `OnAttacked` passive; a `Target` spell has one area radius; the vanilla Horde Breaker technical-status pattern |
| Lantern (§5), Owner 2026-12-10 | `STARCHILD_LANTERN_STARS_ALLY`, `_SUN_ALLY`, `_MOON_ALLY` | the aura needs its own status for the allies (the same status would make every ally another lantern); the vanilla aura pattern |
| Hesperus (§6), Owner 2026-12-10 | `Target_Arcana_Inner_Spell_Hesperus_Hesperus`, `_LastRay`, `_Moonrise` (the heals the reactions cast); `ArcanaReactHesperus` (resource, `Turn`); `STARCHILD_HESPERUS_SPENT` (hidden, the first use) | a reaction casts its effect through `UseSpell` (Compassion); the card-passive rule's resource; 2 uses a fight with 1 a round |
| Cleansing Rain (§7), Owner 2026-12-10 | `STARCHILD_MOONDEW_FULL` | Moondew is immune to the list the cast removed: `STARCHILD_MOONDEW` the short list, `_FULL` the whole one |
| Halo, Guiding Light (§10, §11), Owner 2026-12-11 | `Arcana_Passive_HaloCorona`; `STARCHILD_GUIDING_LIGHT_POLARIS`, `_SUNDOG`, `_MOONPATH`; `Arcana_Passive_GuidingLight`, `_Polaris`; goal `ARCANA_Starchild_GuidingLight` | "when attacked" exists only on a passive, so a status carries a hidden one; one status per child (the heal and the jump differ); P11 plan B |
| Elpis' Jar (§12), Owner 2026-12-11 | `STARCHILD_TIDE_HARVEST` | Harvest Moon's 1d6 tide (the tides pulse N×1d4) |
| Tether, Stillness (§14, §15), Owner 2026-12-11 | `STARCHILD_UNDERTOW`; `STARCHILD_STILLNESS_FIXED`, `STARCHILD_STILLNESS_AURA_FIXED`, `STARCHILD_STILLNESS_AURA_WIDE` | Undertow's slow (vanilla HAMSTRING ends on a heal and counts as Restrained); Fixed Stars' harder save and High Noon's 9 m zone need their own aura and status |
| Flare (§17), Owner 2026-12-11 | `Projectile_Arcana_Inner_Spell_FlareCore` | Supernova's +3d6 on the centre creature only, with its own save (the approved per-child explosions and the generator change proved unnecessary with Flame Strike's form) |
| Dawnbringer (§18), Owner 2026-12-13 | `STARCHILD_DAWNBRINGER_DAYSTAR`, `STARCHILD_DAWNBRINGER_SUNRISE` | Daystar's and Sunrise's bonuses read their own status on her |

## Implementation order — feature by feature

| # | Feature | Level | Entries (approx.) | Kind |
|---|---|---|---|---|
| 0 | Remove the 3.1 kit — **done 2026-12-09** | — | −91 entries | Stats, goal, lists, progression, Lua |
| 1 | *Sing a Hymn* — the Hymns, Unsung — **done 2026-12-09** | 1 | 4 spells + 4 statuses + goal | Stats + Osiris |
| 2 | *Dusk* — the marks — **done 2026-12-09** | 1 | 1 passive + 4 statuses + goal | Stats + Osiris |
| 3 | Card · *Comet* — **done 2026-12-09** | 1 | 4 + 20 variants + 2 statuses + 1 Khonsu function | Stats + Khonsu |
| 4 | Card · *Outpouring* (rank I) — **done 2026-12-09** | 1 | 4 + 20 variants + 14 statuses + 1 passive + 1 explosion | Stats |
| 5 | *Lantern* — **done 2026-12-10** | 2 | 4 spells + 6 statuses + goal | Stats + Osiris |
| 6 | Card · *Hesperus* — **done 2026-12-10** | 2 | 4 + 20 variants + 3 heals + 3 interrupts + 2 statuses + 1 resource | Stats + LSX |
| 7 | Card · *Cleansing Rain* — **done 2026-12-10** | 3 | 4 + 16 variants + 2 statuses | Stats |
| 8 | *Nightfall* — Outpouring rank II — **done 2026-12-10** | 4 | 1 passive | Stats (the goal reads it) |
| 9 | Card · *Rekindle* — **done 2026-12-10** | 5 | 4 + 12 variants | Stats + generator |
| 10 | Card · *Halo* — **done 2026-12-11** | 6 | 4 + 16 variants + 3 statuses + 1 passive | Stats |
| 11 | Card · *Guiding Light* — **done 2026-12-11** | 6 | 4 + 12 variants + 4 statuses + 2 passives + goal | Stats + Osiris |
| 12 | Card · *Elpis' Jar* (ultimate) — **done 2026-12-11** | 7 | 4 + 8 variants + 1 status | Stats |
| 13 | *Light in the Dark* — Outpouring rank III — **done 2026-12-11** | 8 | 1 passive + 9 heals edited | Stats (the goal of §2 needed no change) |
| 14 | Card · *Tether* — **done 2026-12-11** | 9 | 4 + 8 variants + 2 statuses | Stats |
| 15 | Card · *Stillness* — **done 2026-12-11** | 9 | 4 + 4 variants + 5 statuses | Stats |
| 16 | Card · *Long Twilight* — **done 2026-12-11** | 10 | 4 + 4 variants + 2 statuses | Stats |
| 17 | Card · *Flare* — **done 2026-12-11** | 10 | 4 + 4 variants + 1 inner explosion | Stats |
| 18 | Card · *Dawnbringer* (capstone) — **done 2026-12-13** | 11 | 4 + 3 statuses + 15 heals edited | Stats |
| 19 | The Awakening — 17 · The Star: *First Star* (*Undying Hope*, *The Great Star*), *Starfall*, *Eclipse* — **done 2026-12-13** (19a count, tiers, First Star; 19b Starfall, Eclipse) | 3 · 7 · 12 | ~22 + 2 goals | Stats + Osiris |
| 20 | Lists, progression, level map — **done 2026-12-13** (no level map: 19a sizes by class level) | — | — | LSX |
| 21 | PC edition: `CardDB.lua`, `ARCANA_CardFamilies` — **done 2026-12-13** | — | — | Lua + Osiris |

The engine first (1–2), then each piece in the level it arrives; the Awakening last, as in the Lionheart (it reads
every heal). A level is playable once the lists and the progression (20) are in; until then the QA plays nothing.

---

### 0 · Remove the 3.1 kit (OR-62, SC46)

Delete from both copies, after the backup. Kept: `Arcana_Passive_Aspect_Star_Awakening`, `_I`, `_II`, `_III`,
`ASPECT_AWAKENED_STAR`, `_I`, `_II`, `_III`, `ASPECT_PROGRESS_STAR`, `_I`, `_II`, `_III` (rewritten in §19).

| File | Entries deleted |
|---|---|
| `Passive.txt` | `Arcana_Passive_StellarAnchor`, `Arcana_Passive_LunarWisp`, `Arcana_Passive_Aspect_Star_Awakened_Heal`, `Arcana_Passive_Aspect_Star_Awakened_III`, `Arcana_Passive_Star_Moonlit`, `_Moonlit_II`, `Arcana_Passive_Star_Sunlit`, `_Sunlit_II` |
| `Spell_Projectile.txt` | `Projectile_Arcana_Drawn_Spell_Starcall` + `_2`…`_6`, `Projectile_DEBUG_Starcall` |
| `Spell_Shout.txt` | `Shout_Arcana_Drawn_Passive_LunarWisp` + `_2`…`_6`, `Shout_Arcana_Drawn_Spell_StarRadiance` + `_4`…`_6`, `Shout_Arcana_Drawn_Spell_Wish` + `_5`, `_6`, `Shout_Arcana_Drawn_Spell_AstralFortitude` + `_6`, `Shout_Arcana_Drawn_Spell_StellarGrace`, `Shout_Arcana_Created_Spell_Aspect_WishUponAStar` |
| `Spell_Target.txt` | `Target_Arcana_Drawn_Spell_AstralInfusion` + `_2`…`_6`, `Target_DEBUG_AstralInfusion`, `…_LunarAegis` + `_3`…`_6`, `…_SolarPurge` + `_3`…`_6`, `…_LucentSingularity` + `_4`…`_6`, `…_MoonGravity` + `_5`, `_6`, `…_Equinox` + `_6`, `…_SolarFlare` |
| `Spell_Teleportation.txt` | `Teleportation_Arcana_Drawn_Spell_Starbreath` + `_4`…`_6` |
| `Spell_Zone.txt` | `Zone_Arcana_Drawn_Spell_FinalSpark`, `Zone_Arcana_Created_Spell_FinalSpark_Recreate` |
| `Status_BOOST.txt` | `REJUVENATION`, `REJUVENATION_HELPER`, `STARCALL_SLOW`, `LUNAR_WISP_BLESSING`, `LUNAR_WISP`, `LUNAR_WISP_TECHNICAL`, `LUNAR_AEGIS`, `STAR_RADIANCE`, `STAR_RADIANCE_AURA`, `LUCENT_SINGULARITY_GROUND`, `MOON_GRAVITY`, `ASTRAL_FORTITUDE`, `EQUINOX`, `EQUINOX_AURA`, `FINAL_SPARK`, `FINAL_SPARK_OWNER`, `STELLAR_GRACE`, `BEACON_HEAL_TECH`, `UNDYING_HOPE`, `STAR_ECLIPSE`, `STAR_MOONLIT`, `_II`, `STAR_SUNLIT`, `_II`, `WISH_UPON_A_STAR` |
| `Status_DOWNED.txt` | `UNDYING_HOPE_DOWNED` |
| References | `ARCANA_Aspect_Star.txt` (left as it is until §19 rewrites it: its rows name statuses that no longer exist, inert, the goal compiles), the Lua tests `CardDBTest`, `DestinationTest`, `KeywordsTest` (Starchild cases dropped), `ARCANA_CardFamilies.txt` (Starchild rows), `Lists/SpellLists.lsx` and `Progressions/Progressions.lsx` (Starchild rows; the progression nodes stay, emptied), `CardDB.lua` (Starchild rows, lines 39–170 today) |
| Strings | every handle of a deleted entry that no other entry uses (checked with a grep of the handle over the Stats and the lsx) |

No entry outside the Starchild blocks names a deleted id (grep, 2026-12-09). **Check:** entry counts per file drop by
the list above; `check_cards` and the Story compile with 0 errors.

### 1 · *Sing a Hymn* — the Hymns, Unsung (level 1)

`Target_Arcana_Util_Gen_SingAHymn` → `Shout_Arcana_Created_Spell_SingAHymn_Stars`, `_Sun`, `_Moon`; `STARCHILD_HYMN_STARS`,
`_SUN`, `_MOON`, `STARCHILD_UNSUNG`; goal `ARCANA_Starchild_Hymns`

| Rule | How it is built | Value (25) | Anchor |
|---|---|---|---|
| Container | Utility, no card marker, no slot; `UseCosts "ActionPoint:1"`; `Cooldown "OncePerRest"` (long rest) | once per long rest | vanilla `Cooldown "OncePerRest"` 80× |
| In combat while Unsung: bonus action | A second cost path is not possible on one spell: the children cost `BonusActionPoint:1` when `HasStatus('STARCHILD_UNSUNG')`, through `UseCosts` on the container `BonusActionPoint:1` and `Requirements` none — **P3** (plan B: the container is always a bonus action; it is once per long rest anyway) | — | — |
| A child | `SpellProperties "RemoveStatus(SELF,STARCHILD_HYMN_STARS);RemoveStatus(SELF,STARCHILD_HYMN_SUN);RemoveStatus(SELF,STARCHILD_HYMN_MOON);ApplyStatus(SELF,STARCHILD_HYMN_<X>,100,-1);RemoveStatus(SELF,STARCHILD_UNSUNG)"` | until long rest | `ApplyStatus(…,100,-1)` vanilla `Target_DeathWard` |
| Hymn status | BOOST, `ForceOverhead`, `StackId "STARCHILD_HYMN"` (one Hymn at a time), no boosts; removed by the long rest (no `IgnoreResting`) | — | — |
| Unsung | BOOST, `ForceOverhead`, `StackId "STARCHILD_UNSUNG"`; `ARCANA_Starchild_Hymns` applies it to every Starchild on `LongRestFinished()` and on her first `LearnedSpell` of the container | — | :1250, :317 |

**Built 2026-12-09** (`_wip/Starchild/arc0025/10_hymns.patch`). As built: the container follows `Target_Fiendish_Resilience_Container` (a `Target` container with `Self()`, the cooldown on the container and on each child); the Stars child is written whole and Sun and Moon are `using` it, not the container (a `Shout` child does not inherit a `Target` parent's targeting, as *Pounce* under PounceShelter); animation, sounds and effects from `Shout_HealingWord_Mass`. **P3 → plan B:** the cost is always `BonusActionPoint:1`, because the long-rest cooldown and Unsung come back together, so she can only sing while Unsung — same behaviour. Unsung leaves in the child's `SpellProperties`, so the goal only applies it (long rest, unconditionally; first `LearnedSpell`, when no Hymn is on her). Icons: `Action_Bard_SongOfRest` (container, Unsung), `Action_StarryForm_Archer`, `Spell_Evocation_Daylight`, `Spell_Evocation_Moonbeam`. The Awakening's kept statuses still sit above the new ones in `STARCHILD STATUS`; §19 rewrites them and moves them last.

### 2 · *Dusk* — the marks (level 1)

`Arcana_Passive_Dusk`, `STARCHILD_DUSK`, `STARCHILD_NIGHTFALL`, `STARCHILD_ANSWERED_DUSK_TECH`,
`STARCHILD_ANSWERED_NIGHTFALL_TECH`; goal `ARCANA_Starchild_Dusk`

| Rule | How it is built | Value (25) | Anchor |
|---|---|---|---|
| Who is a Starchild | `HasPassive(_SC,"Arcana_Passive_Dusk",1)`; allies = `IsAlly`, in combat with her (the shared roster `DB_ARCANA_Aspect_InCombat`) | — | :866, the Lionheart goal |
| Downward crossing | `HitpointsChanged(_X,_Pct)` (:1163) with the last value in `DB_ARCANA_Starchild_HP`: last ≥ 50 and now < 50 → Dusk; last ≥ 25 and now < 25 → Nightfall if `HasPassive(_SC,"Arcana_Passive_Nightfall",1)`, else Dusk; `_Pct` > 0 only | ½ and ¼ | the current `ARCANA_Aspect_Star.txt` keeps the last HP per combatant on `HitpointsChanged` (proven in game) |
| Long Twilight's thresholds | while the ally has `STARCHILD_LONG_TWILIGHT`: Dusk at 66.7; with `STARCHILD_LONG_TWILIGHT_BLUE`: Nightfall at 33.3 | ⅔, ⅓ | §16 |
| Rising | now ≥ 50 → remove both; Nightfall and now ≥ 25 → Dusk | — | DESIGN §4.1 |
| Downed clears | `DownedChanged(_X,1)` (:391) → remove both | — | — |
| One mark | Dusk and Nightfall share `StackId "STARCHILD_MARK"`; BOOST, `ForceOverhead`, duration −1, source the Starchild; removed at `CombatEnded` | — | — |
| Answer | `StatusApplied(_A,"STARCHILD_ANSWERED_<M>_TECH",_SC,_)` → `PROC_ARCANA_Starchild_Answered(_SC,_A,<M>)`: progress +1 (Dusk) / +2 (Nightfall) | 1 / 2 | the Lionheart's `_TECH` |
| The answer itself | in each heal child: `IF(HasStatus('STARCHILD_NIGHTFALL')):<Dawn bonus>;IF(HasStatus('STARCHILD_DUSK')):<Dusk bonus>;…ApplyStatus(STARCHILD_ANSWERED_<M>_TECH,100,0);RemoveStatus(STARCHILD_<M>)` — the bonus reads the mark before it is removed (functors run in order) — **P4** | + N×1d4 / + N×1d8 | vanilla `IF(HasStatus(…)):` in `SpellProperties` |
| Passive | `Arcana_Passive_Dusk`: `Properties "Highlighted"`, the rule text | — | — |

**Built 2026-12-09** (`_wip/Starchild/arc0025/20_dusk.patch`, goal `ARCANA_Starchild_Dusk`). As built: who marks whom is `QRY_ARCANA_Starchild_Marks` (an ally with `Arcana_Passive_Dusk`; herself only with `Arcana_Passive_LightInTheDark`, so §13 needs no goal change); the Starchild and the ally must share the fight (`DB_ARCANA_Aspect_InCombat` with the same combat); the lines (½, ¼; Long Twilight ⅔, Blue Hour ⅓) sit in a transient `DB_ARCANA_Starchild_Lines`, so §16 needs no goal change either; the first HP reading is taken on `EnteredCombat` (`GetHitpointsPercentage`, :696), so the first blow of a fight can already mark; `HitpointsChanged` is 0–100 (vanilla compares `< 25.0`). No `DB_ARCANA_Starchild_Owner`: the roster and the passive are enough. The marks end with the fight in Stats (`RemoveEvents "OnCombatEnded"`) and on `PROC_ARCANA_Aspect_Reset`. `PROC_ARCANA_Starchild_Answered` is defined here and only makes sure the mark is gone (never her own); **the count (Dusk 1, Nightfall 2) is left to §19**, which rewrites the Star tier rows — a call to `PROC_ARCANA_Aspect_Progress` now would run against the 3.1 thresholds. `_TECH` statuses follow `LIONHEART_COURAGE_FILL_TECH` (hidden, `StackType "Additive"`).

**Changed 2026-12-13** (QA L1.6; backup `ARC-0025_2026-12-13_dusk_fix`; `_wip/Starchild/arc0025/ARCANA_Starchild_Dusk.txt`):
(1) a line counts as reached: the downward test is `_Old > line` and `_New <= line`, the rising tests `_New > line`
(the osirislog showed an ally hit to exactly 50.0, read as "above half"); (2) in and out of combat (Owner): the
Starchild is any `DB_Players` with the passive, not one in the same fight; `QRY_ARCANA_Starchild_Watched` (a
character, an ally of a party Starchild) gates the readings, which are taken on `EnteredCombat`, `CharacterJoinedParty`,
`SavegameLoaded` or the first change, and kept (no reset); `PROC_ARCANA_Starchild_Cross` lost its combat parameter;
the goal no longer answers `PROC_ARCANA_Aspect_Reset`; `STARCHILD_DUSK` / `_NIGHTFALL` lost `RemoveEvents
"OnCombatEnded"` (`.txt` + `.stats`). The Awakening count still moves only in combat (`PROC_ARCANA_Aspect_Step`
reads `IsInCombat`). Hesperus, an interrupt on the mark, can now fire out of combat too.

**Fixed 2026-12-13, second pass** (backup `ARC-0025_2026-12-13_dusk_fix2`): the Owner's test showed no mark in or out
of combat. Cause (osirislog 15:42, Toolkit test level `Basic_Level_A`): `DB_Players` held only Karlach, not the
created characters, so no Starchild was ever found. The goal now keeps `DB_ARCANA_Starchild_Known(SC)` (type pinned in
its INITSECTION), filled by `PROC_ARCANA_Starchild_Learn` on CharacterJoinedParty, GainedControl, LeveledUp,
EnteredCombat, SavegameLoaded (DB_Players) and any HitpointsChanged of a character with `Arcana_Passive_Dusk`; readings
are also seeded on GainedControl. `ARCANA_Starchild_Hymns` (Unsung after a long rest) reads the same DB, `DB_Players`
only as a fallback. Not ARC-0025: `ARCANA_Heartsong_Overload` also reads `DB_Players` (same Toolkit-only gap).

**Changed 2026-12-13, QA round 4** (`[fechado] ARC-0025`; backup `ARC-0025_2026-12-13_marks_stay`; `_wip/Starchild/arc0025/213_marks_stay.patch` by `213_mk_marks_stay.pl`, goal copy `ARCANA_Starchild_Dusk.txt`). Owner: the marks stay after her heal while the ally is below the line ("tem que ser persistentes"); every heal on a marked ally answers ("Toda cura responde"). Before, each heal removed the mark in its own functors and `PROC_ARCANA_Starchild_Answered` lifted it again; the HP rule then re-applied it, so it flickered and `OnStatusApplied` (Hesperus) could fire again. Removed: the 74 `IF(...):RemoveStatus(STARCHILD_DUSK|STARCHILD_NIGHTFALL)` functors in the `SpellProperties`, `SpellSuccess` and `SpellFail` of Cleansing Rain, Elpis' Jar, Flare, the Hesperus heals and The Great Star's answer (with upcasts), and the `Answered -> Lift` rule. The **answer itself** row above now reads: bonus, then `ApplyStatus(STARCHILD_ANSWERED_<M>_TECH,100,0)`; no `RemoveStatus`. The crossings alone move a mark.

**Changed 2026-12-14** (QA round 6, `[fechado] ARC-0025`; `_wip/Starchild/arc0025/218_round6.patch` by `218_mk_round6.pl`; backup `ARC-0025_2026-12-14_round6`). **Bug, first Dusk:** an ally who joined before the Starchild was known had no HP reading, so the first blow only recorded 33% and marked nothing (osirislog 14:30). Every first reading now runs `PROC_ARCANA_Starchild_FirstReading`, which crosses from 100%: an ally first seen below a line is marked.

### 3 · Card · *Comet* (level 1, Action)

`Target_Arcana_Drawn_Gen_Comet` (+ `_2`…`_6`) → `Projectile_Arcana_Created_Spell_Comet_ShootingStar`, `_Sunspark`,
`_CrescentDart` (+ `_2`…`_6`); `STARCHILD_AFTERGLOW`

| Side | How it is built | Value (25) | Anchor |
|---|---|---|---|
| Container | Level 1, `UseCosts "ActionPoint:1;SpellSlotsGroup:1:1:1"`, 18 m | — | Pounce / Shelter |
| Base (every child) | `SpellRoll "Attack(AttackType.RangedSpellAttack)"`, `SpellSuccess "DealDamage(<N>d8,Radiant,Magical);ApplyStatus(STARCHILD_COMET_SLOW,100,1);ApplyStatus(SELF,STARCHILD_AFTERGLOW,100,2)"`; +1 turn of Afterglow `IF(<target next to a marked ally>)` — **P5** (plan B: no +1) | N×1d8; −30% speed 1 turn; Afterglow 2 (+1) | vanilla `Projectile_GuidingBolt` spell attack |
| Shooting Star | + 1d8 | +1d8 | — |
| Sunspark | `GROUND:` / `ExplodeRadius 2` N×1d4 Radiant to enemies | N×1d4, 2 m | — |
| Crescent Dart | half movement 2 turns (`ActionResourceMultiplier(Movement,50,0)`) | 2 turns | vanilla `HAMSTRING` |
| `STARCHILD_AFTERGLOW` | BOOST, `ForceOverhead`; `TickType "EndTurn"`, `TickFunctors "RegainHitPoints(SpellCastingAbilityModifier)"`; read by Outpouring's cost | mod per turn end | vanilla `TickFunctors` (BURNING) |

**Built 2026-12-09** (`_wip/Starchild/arc0025/30_comet.patch`; variants by `gen_upcast_variants.pl` from `SPL_Starchild_Comet.yaml`, `upcast_die: each`). As built: the children are `Projectile` and `using "Projectile_GuidingBolt"` (attack roll, trajectory, effects); Shooting Star is written whole with the animation and `CastTextEvent` (`check_castable` does not follow `using`), Sunspark and Crescent Dart are `using` it and repeat `Level` and `UseCosts` (the generator reads the level from the entry's own `UseCosts`; without it the dice started one level too high). Shooting Star is written `2d8`, so the generator gives N×1d8 + 1d8. Damage is the R3 size (N×1d8, SC35), not the 1d6 the master data still had. The slow is `STARCHILD_COMET_SLOW` (`ActionResourceMultiplier(Movement,70,0)` = −30%; the 3.1 entry had 30, i.e. −70%), named with the vanilla "Slowed" texts. Sunspark follows `Projectile_IceKnife`: `TARGET:` for the target, `TARGET:AOE:IF(Enemy() and not Dead())` with `ExplodeRadius 2` for the sparks. Crescent Dart applies vanilla `HAMSTRING` for 2 turns in place of the slow. **P5 → plan A:** the +1 turn is `IF(StarchildMarkedAllyNear())`, a new `ArcanaHelpers.khn` function built like vanilla `HasAllyWithinRange` (`GetAlliesWithinRange(1.5, target, source)`, then Dusk or Nightfall on any of them); to be confirmed in QA. Afterglow's free Outpouring is read by §4. The Hymn lock is `RequirementConditions "HasStatus('STARCHILD_HYMN_<X>')"` on each child (P2, QA). Icon `Spell_Evocation_GuidingBolt` on every node; Afterglow `Spell_Evocation_CureWounds`, the slow `Spell_Transmutation_Slow`. The generator now puts each variant right after its base and keeps a variant's text when it says the same thing (before, every run moved all variants to the end of the file).

**Rebuilt 2026-12-13 (QA notes, `[fechado] ARC-0025`)** (`_wip/Starchild/arc0025/202_outpouring_story.patch`, written by `202_mk_outpouring_story.pl`). **Sunspark** hit its own target twice and allies too: an `AreaRadius` / `ExplodeRadius` on a spell runs its whole `SpellSuccess` on every creature in the area (osirislog 16:19). Now Sunspark has no radius: N×1d8 and the slow on the target, plus `STARCHILD_SUNSPARK_TECH` (hidden, 1 turn); `ARCANA_Starchild_Outpouring` answers its `StatusApplied` with `CreateExplosion(target, Projectile_Arcana_Inner_Spell_Comet_SunsparkSplash_N)` (N×1d4 Radiant to enemies within 2 m without the tech status) and takes the status off after 1.5 s. **QA L1.16:** the extra turn of Afterglow near a marked ally did not work and is cut (Owner): Afterglow always lasts 2 turns; `StarchildMarkedAllyNear` is removed from `ArcanaHelpers.khn`.

### 4 · Card · *Outpouring* (rank I, level 1, Bonus Action)

`Target_Arcana_Drawn_Gen_Outpouring` (+ `_2`…`_6`) → `Target_Arcana_Created_Spell_Outpouring_LodestarBalm`,
`_NoondayPour`, `_RisingTide` (+ `_2`…`_6`); `STARCHILD_TIDE_1`…`_6`; `STARCHILD_FIRST_HEAL_TECH`

| Side | How it is built | Value (25) | Anchor |
|---|---|---|---|
| Container | Level 1, `UseCosts "BonusActionPoint:1;SpellSlotsGroup:1:1:1"`, 9 m, `TargetConditions "Ally() and not Dead() and …"`; `RequirementConditions` her HP > 11% | — | Healing Word: `BonusActionPoint:1;SpellSlotsGroup:1:1:1` |
| HP cost | `SpellProperties "IF(not HasStatus('STARCHILD_AFTERGLOW',context.Source)):DealDamage(SELF,…)"` — 10% of her max HP — **P6** (plan B: a fixed `LevelMapValue` per level) | 10% / Afterglow free | — |
| Lodestar Balm (Stars) | `RegainHitPoints(<N>d10+SpellCastingAbilityModifier)` + the answer (§2) | N×1d10 + mod | `Target_HealingWord` `RegainHitPoints(1d4+SpellCastingAbilityModifier)` |
| Noonday Pour (Sun) | target N×1d6 + mod; `AreaRadius`-style spill on allies within 3 m N×1d4 (spill never answers); 1d4 Fire on enemies next to the target (2d4 from level 7); Dawn doubles the spill | — | `Shout_HealingWord_Mass` (`AreaRadius 18`, `Ally()`) |
| Rising Tide (Moon) | now N×1d4 + mod; `ApplyStatus(STARCHILD_TIDE_<N>,100,2)`; attackers of the ally −3 m (status on the ally with `OnAttacked`); Dawn doubles the pulses | — | `TickType "StartTurn"` 195× |
| First heal | every heal child applies `STARCHILD_FIRST_HEAL_TECH` to SELF (hidden, duration 1, `TickType "StartTurn"`) after its Starfall / Eclipse branch (§19) — **P7** | — | — |

**Built 2026-12-09** (`_wip/Starchild/arc0025/40_outpouring.patch`; variants by `gen_upcast_variants.pl` from `SPL_Starchild_Outpouring.yaml`, `upcast_die: each` and the new `upcast_status: STARCHILD_TIDE`). As built: the container carries Healing Word's animation, sounds and effects, 9 m, `not Self()` (as the 3.1 Astral Infusion: she does not pay HP to heal herself), the cost rule in `ExtraDescription`; the Target children are `using` it (Lodestar Balm) or Lodestar Balm (Noonday Pour, Rising Tide), each repeating `Level` and `UseCosts`. **P6:** the cost is the 3.1 form played in game, `IF(not HasStatus('STARCHILD_AFTERGLOW',context.Source)):DealDamage(SELF,MaxHP/10,,)`, and the lock `not HasHPPercentageWithoutTemporaryHPEqualOrLessThan(11, context.Source)` on the container and each child. **Afterglow is not consumed** (Owner 2026-12-09): every Outpouring is free while it lasts; text D3 now reads "While it lasts, Outpouring costs no hit points.". Each heal is one `RegainHitPoints` per case (Nightfall: + 1d8, Dusk: + 1d4, none), read before the answer's `ApplyStatus(..._ANSWERED_<M>_TECH,100,0)` and `RemoveStatus` (P4); a doubled part is written `1d4+1d4` so the generator gives N×2d4. **Noonday Pour** follows `Target_BurstingSinew` (`AreaRadius 3`, every functor `TARGET:`): `STARCHILD_SPILL_TECH` on the target keeps it out of the spill (the Horde Breaker pattern) and, on her, tells the spill it is a Dawn; both are removed at the end; the spill skips her (`not Self()`); the burn is `TARGET:GROUND:CreateExplosion(Projectile_Arcana_Inner_Spell_Outpouring_Sunburn)`, 1.5 m, enemies, 1d4 Fire or 2d4 from Arcana level 7, not upcast. **Rising Tide** applies `STARCHILD_TIDE_1` (Dawn `_2`), which the generator turns into `_N` / `_2N`; `STARCHILD_TIDE_1`…`_12`: `TickType "StartTurn"`, `TickFunctors "RegainHitPoints(<k>d4)"`, `Passives "Arcana_Passive_RisingTideChill"` (`OnAttacked`, a hit: `ApplyStatus(SELF,RAY_OF_FROST,100,1)` — `SELF` there is the attacker, as Fire Shield). Every child ends with `ApplyStatus(SELF,STARCHILD_FIRST_HEAL_TECH,100,1)` (P7, read by §19). Icons: `Spell_Evocation_HealingWord`; the tide `statIcons_RunningWater`. Texts of the tide status and the hidden passive are drafts (not in `01_texts.md`), for the English review. The Sunburn has no `ARCANA_IS_SPELL`: only the Veilwalker's spells burst a SEED (Owner, 2026-12-10).

**Fixed 2026-12-13 (`[fechado] ARC-0025`; Owner: no Awakening progress from two heals at level 3).** The goal read the ally's mark on `CastSpell`, but a heal that lifts the ally above 1/2 fires `HitpointsChanged` before `CastSpell` (osirislog 19:55), and the Dusk goal's rising rule lifted the mark first: no answer, no count. `PROC_ARCANA_Starchild_PourRead` now runs on `UsingSpellOnTarget`, before the heal lands; a new target clears the read of an unfinished cast (`PourClear`).

**Rebuilt 2026-12-13 (QA notes, `[fechado] ARC-0025`; Owner: "Mover para o Story")** (`202_outpouring_story.patch`; goal `ARCANA_Starchild_Outpouring.txt`, copy in `_wip`). The Owner saw Lodestar Balm, Rising Tide and Noonday Pour heal two allies and take 10% twice, and Noonday Pour burn an enemy twice. Causes (osirislog 16:19): Noonday Pour's `AreaRadius 3` ran the whole list on every ally in the radius (cost, Sunburn, answer); Lodestar Balm and Rising Tide reached a second ally in 12 of 21 casts, with the Eclipse `CreateExplosion` in their list the suspect. Now each child keeps only the cost, the heal (Nightfall / Dusk / none, Daystar, her own mark, Rising Tide's own tide, Tier III's focused `RegainHitPoints(Nd4)` behind the first-heal gate) and `STARCHILD_SPILL_TECH` on the ally; Noonday Pour has no `AreaRadius` and no `TARGET:`. `ARCANA_Starchild_Outpouring`: `UsingSpellOnTarget` keeps the ally, `CastSpell` reads the mark before the heal (Nightfall, or Dusk under Dawnbringer → "NIGHTFALL"; Dusk → "DUSK") and the gate (`STARCHILD_FIRST_HEAL_TECH` absent); `CastedSpell` calls `PROC_ARCANA_Starchild_Answered` (lift and count), Noonday Pour's spill (`Projectile_Arcana_Inner_Spell_Outpouring_Spill_N`, or `_SpillDouble_N` when it answered Nightfall; Sunrise adds N×1d4; 3 m; skips her and the ally) and `Projectile_Arcana_Inner_Spell_Outpouring_Sunburn` on the ally, then on the first heal the riders (Tier II: the Hymn's `STARCHILD_STARFALL_<HYMN>`, `_12` with `Arcana_Passive_Aspect_Star_III`; Tier III: the other two `_12`, `STARCHILD_TIDE_N` for Lodestar Balm and Noonday Pour, `EclipseSpill_N` for Lodestar Balm and Rising Tide), each 2 turns, and `STARCHILD_FIRST_HEAL_TECH` on her; a 1.5 s timer takes the ally's spill status off. **QA L1.13 (Owner):** below 10 maximum HP the cost is 1 (`MaxHP/10` rounded to 0) and the spell can't be cast at 1 HP: `ArcanaMaxHPLessThan(value, entity)` (new in `ArcanaHelpers.khn`, `entity.MaxHP` as vanilla `MissingHPGreaterThan`) in the cost and in `RequirementConditions` (container and every child: `not (ArcanaMaxHPLessThan(10,…) and HasHPLessThan(2,…))`); ExtraDescription text updated. Hesperus, Cleansing Rain and Rekindle moved the same day (§19, §6). **Owner, Toolkit, 2026-12-13:** Noonday Pour has `AreaRadius 3` again with `AoEConditions "HasStatus('NO_ONE');"` (a status no one has) — the radius only previews the spill; the list still runs on the chosen ally alone (osirislog 18:00–18:53: casts 56 and 59 touched the target only). Comet Sunspark (§3) got the same `AreaRadius 3` with no condition: on a `Projectile` spell it only previews (each of the four casts in that log hit one creature).

### 5 · *Lantern* (level 2, cantrip)

`Target_Arcana_Util_Gen_Lantern` → `Shout_Arcana_Created_Spell_Lantern_Wayfinder`, `_Noonlight`, `_Moonshadow`;
`STARCHILD_LANTERN_STARS`, `_SUN`, `_MOON`; goal `ARCANA_Starchild_Lantern`

| Rule | How it is built | Value (25) | Anchor |
|---|---|---|---|
| The light | status `Boosts "GameplayLight(<r>,false,0.1);Skill(<A>,1);Skill(<B>,1)"`, aura to allies within 6 m; `Requirements "!Combat"` on the children | radius by light; +1 | vanilla `LIGHT` `GameplayLight(7.5,false,0.1)`; `Requirements "!Combat"` 61× |
| Off in combat | goal: `EnteredCombat` removes it and keeps a row; `CombatEnded` gives it back — **P8** (plan B: `IF(not InCombat())` around the boosts) | — | :1194, :1199 |

**Built 2026-12-10** (`_wip/Starchild/arc0025/50_lantern.patch`, goal `ARCANA_Starchild_Lantern`). As built: the container is the *Sing a Hymn* pattern (`Target`, `Self()`, Shout children; Wayfinder full, the other two `using` it), with vanilla *Light*'s animation, sounds, effects and cost (1 action, `IsSpell;HasVerbalComponent`); container and children carry `Requirements "!Combat"`, each child its Hymn lock. A child applies its light `ApplyStatus(SELF,STARCHILD_LANTERN_<X>,100,-1)` (no `IgnoreResting`: until the long rest); the three share `StackId STARCHILD_LANTERN`, so a new Lantern replaces the old. Her status: `GameplayLight(<r>,false,0.1)` and the two `Skill(<A>,1)`, `AuraRadius 6`, `AuraStatuses "TARGET:IF(Character() and Ally() and not Self() and not Dead()):ApplyStatus(STARCHILD_LANTERN_<X>_ALLY,100,-1)"` (vanilla `MAG_CHARGED_LIGHTNING_AURA`); the ally status has only the skills. Radii (Owner 2026-12-10): 7.5 m (vanilla `LIGHT`), 15 m (`DAYLIGHT`), 3 m (`FAERIE_FIRE`); `GameplayLight` has no confirmed "dim" parameter, so Moonshadow is only small. **P8, plan A:** the goal removes her light on `EnteredCombat` and keeps a row `DB_ARCANA_Starchild_Lantern(SC, Status)`, and gives it back on her `LeftCombat` (not `CombatEnded`, which names no character); `Dying` drops the row first, so a fallen Starchild gets no light back. Status texts are drafts (not in `01_texts.md`), for the English review.

### 6 · Card · *Hesperus* (level 2, card-passive)

`Target_Arcana_Drawn_Gen_Hesperus` (+ `_2`…`_6`) → `Shout_Arcana_Created_Spell_Hesperus_Hesperus`, `_LastRay`,
`_Moonrise` (+ variants); `Interrupt_Arcana_Inner_Reaction_Hesperus_Hesperus`, `_LastRay`, `_Moonrise`;
`STARCHILD_HESPERUS`

| Rule | How it is built | Value (25) | Anchor |
|---|---|---|---|
| The card | applies `STARCHILD_HESPERUS` to SELF until long rest or combat end, 2 charges (the Gale Deflection charge pattern) | 2 charges | mod `Arcana_Passive_GaleDeflection` |
| The reaction | interrupt on a mark being applied to an ally within 18 m (`InterruptContext "OnStatusApplied"`, 3× vanilla) — **P9** (plan B: Osiris casts the heal through `UseSpell` when the mark lands and spends a charge) | 1d6 + mod (2d6 / 3d6 at 5 / 9) | mod interrupts in `Interrupt.txt` |
| The heal | answers the mark (§2) with no answer bonus; Evening Star (the Stars child) +1d6; Last Ray allies within 3 m 1d4; Moonrise half now, half at their turn start | — | — |

**Built 2026-12-10** (`_wip/Starchild/arc0025/60_hesperus.patch`; the resource in `ActionResourceDefinitions` `.lsx` + `.tbl`; 20 variants from `gen_upcast_variants.pl`, which change only the slot: upcasting does nothing, as Gale Deflection, Owner 2026-12-10). As built, on the Compassion card-passive rule: the card (container + Shout children, P1; bonus action + slot; greyed out while *Hesperus* is on) applies `STARCHILD_HESPERUS` (until a long rest, `RemoveEvents "OnCombatEnded"`, `RemoveOnLongRest`), whose `Boosts` unlock the reaction of the Hymn sung (`IF(HasStatus('STARCHILD_HYMN_<X>')):UnlockInterrupt(...)`, the Gale Deflection form) and give `ActionResource(ArcanaReactHesperus,1,0)`. **P9, plan A:** `Interrupt_Arcana_Inner_Reaction_Hesperus_<X>`, `InterruptContext "OnStatusApplied"`, `Nearby`, `(StatusId('STARCHILD_DUSK') or StatusId('STARCHILD_NIGHTFALL'))` on an ally within 18 m, not her; cost reaction + resource; `Properties`: on the second use `RemoveStatus` of *Hesperus* (its `OnRemoveFunctors` clear the counter), on the first `STARCHILD_HESPERUS_SPENT`, then `UseSpell(OBSERVER_TARGET,Target_Arcana_Inner_Spell_Hesperus_<X>,true,true,true)`; the card also clears the counter when cast. The heals: base 1d6 / 2d6 / 3d6 by Arcana level (`ClassLevelHigherOrEqualThan(5|9,'Arcana',context.Source)`) + `SpellCastingAbilityModifier` (QA: cast through `UseSpell`; plan B `IntelligenceModifier`); Hesperus one die more; Last Ray the Noonday Pour spill (`AreaRadius 3`, `STARCHILD_SPILL_TECH` keeps the target out, 1d4, answers nothing); Moonrise **(Owner 2026-12-10)** the base heal and `STARCHILD_TIDE_1|2|3` for 1 turn (pulse at the ally's next turn start, the tide's chill), not "half now, half later". Each answers the mark with the `_ANSWERED_<M>_TECH` + `RemoveStatus` pair and applies no `STARCHILD_FIRST_HEAL_TECH` (a reaction on the enemy's turn must not take her first heal). Status and reaction texts are drafts.

**QA notes 2026-12-13, third round (`[fechado] ARC-0025`; `_wip/Starchild/arc0025/211_qa_notes3.patch`).** With `HasStatus` the reaction fires, but all three were offered under the Stars Hymn: osirislog 19:13 shows three `ReactionInterruptAdded` when `STARCHILD_HESPERUS` landed, so an `IF()` in front of `UnlockInterrupt` in a status's Boosts is not honoured. `STARCHILD_HESPERUS` now unlocks the three plainly; each interrupt's `Conditions` starts with `HasStatus('STARCHILD_HYMN_<X>',context.Observer)` and its `EnableCondition` adds `HasStatus('STARCHILD_HYMN_<X>',context.Source)` (greys out the other two in the reaction panel). Texts: LSTags on Sing a Hymn, Outpouring, Hesperus, Cleansing Rain (`DISEASED` as in vanilla's Lesser Restoration requirement text); the Star Awakening passive takes the other Awakening passives' mould (§19).

**QA notes 2026-12-13, second round (`[fechado] ARC-0025`; `_wip/Starchild/arc0025/207_qa_notes2.patch`, written by `207_mk_qa_notes2.pl`).** The Stars child is named **Evening Star** (Owner; the one string `h1f2a7edf…` is the card child's, its interrupt's and its heal's name; ids keep `_Hesperus_Hesperus`). The interrupt never fired (osirislog 18:00–18:53: three Dusk marks with `STARCHILD_HESPERUS` up, no reaction): its condition read `StatusId('STARCHILD_DUSK') or StatusId('STARCHILD_NIGHTFALL')`; now `HasStatus('STARCHILD_DUSK',context.Target) or HasStatus('STARCHILD_NIGHTFALL',context.Target)`, the form of the three vanilla `OnStatusApplied` interrupts (Owner chose it; cause likely, not proven). Trade-off: it can also be offered when another status lands on an ally still marked. If it still never fires, P9 plan B: the goal casts the heal. Last Ray, Sunshower and Phoenix Light take Noonday Pour's preview (§4): `AreaRadius 3`, `AoEConditions "HasStatus('NO_ONE');"`.

**Rebuilt 2026-12-13 (`[fechado] ARC-0025`; Owner: "Sim, incluir")** (`_wip/Starchild/arc0025/205_sun_children.patch`, written by `205_mk_sun_children.pl`; goal rows `205_goal_rows.txt`). Last Ray, Sunshower and Phoenix Light carried `AreaRadius 3`, which ran their whole list on every ally in the radius — Noonday Pour's doubled cost, heal and answer (§4). Now they hit one ally: no `AreaRadius`, no `TARGET:`; their list keeps everything but the `AOE:` functors and the spill status pair, and puts `STARCHILD_SPILL_TECH` and `STARCHILD_<HESPERUS|RAIN|REKINDLE>_SPILL_TECH[_k]` (hidden, one per variant) on the ally. Each spill is its own projectile, `Projectile_Arcana_Inner_Spell_<Hesperus|CleansingRain|Rekindle>_Spill[_k]` (the Outpouring spill's form: `ExplodeRadius 3`, the same `AOE:` functors as before, skipping her and the ally). `ARCANA_Starchild_Outpouring` answers the hidden status on `StatusApplied` (`DB_ARCANA_Starchild_Burst(Status, Spill, N)`): `CreateExplosion(ally, spill, N, her)`, the status off, a 1.5 s timer for `STARCHILD_SPILL_TECH`. A status, not the cast events, because Hesperus is cast by `UseSpell` from its interrupt.

### 7 · Card · *Cleansing Rain* (level 3, Action, short-rest cooldown, Unique)

`Target_Arcana_Drawn_Gen_CleansingRain` (+ `_3`…`_6`) → `…_Starwater`, `…_Sunshower`, `…_Moondew` (+ variants);
`STARCHILD_MOONDEW`

| Rule | How it is built | Value (25) | Anchor |
|---|---|---|---|
| Unmarked | one condition off | 1 | `Target_LesserRestoration` `RemoveStatus(SG_Poisoned);…` |
| Marked | the whole list + N×1d4 + mod; answers the mark | — | the old Solar Purge list |
| Starwater / Sunshower / Moondew | N×1d8 + mod / one condition off allies within 3 m / `STARCHILD_MOONDEW` `StatusImmunity` of the removed groups, 2 turns | — | vanilla `StatusImmunity(SG_…)` |

**Built 2026-12-10** (`_wip/Starchild/arc0025/70_cleansing_rain.patch`, written by `70_mk_rain.pl` from the two lists; 16 variants, `upcast_die: each`). **Owner 2026-12-10:** the functors can't pick one condition, so unmarked removes the vanilla Lesser Restoration list (`SG_Poisoned`, `SG_Disease`, `SG_Paralyzed`, `SG_Blinded`, `ASTARION_WEAK`); marked, the 3.1 Solar Purge list **without `SG_Polymorph`** (it would end an ally's Wild Shape or disguise): 21 entries; Moondew is immune to the list removed (`STARCHILD_MOONDEW` / `_FULL`, `StatusImmunity`, 2 turns). As built: the container is the Outpouring pattern (6 m, Ally, Action + slot 2, `OncePerShortRest` on it and each child, Lesser Restoration's sounds and effects, Healing Word's animation); the short list goes off unconditionally, the rest and the heal under `IF((HasStatus('STARCHILD_DUSK') or HasStatus('STARCHILD_NIGHTFALL')))`, written `2d4` / `2d8` at slot 2 so the generator gives N dice; then the answer pair (`_ANSWERED_<M>_TECH` + `RemoveStatus`, P4). Sunshower is the Noonday Pour spill (`AreaRadius 3`, `TARGET:`, `STARCHILD_SPILL_TECH` keeps the target out) with the short list. The card's `ExtraDescription` and the Moondew texts are drafts; D8 says "a condition" and now means the short list (for the English review).

**Rebuilt 2026-12-13:** Sunshower (+ `_3`…`_6`) hits one ally; its spill (one condition off, Sunrise N×1d4) is `Projectile_Arcana_Inner_Spell_CleansingRain_Spill[_k]` — see §6.

**Changed 2026-12-13, QA round 4** (Owner: "Igual ao alvo"; the Owner's Petrified test left the neighbour Petrified). On a marked target Sunshower puts the hidden 1-turn `STARCHILD_RAIN_FULL_TECH` on her (before `STARCHILD_RAIN_SPILL_TECH`); the spill, cast by the goal with her as source, applies `STARCHILD_RAIN_CLEANSE` (the Solar Purge list) to each ally it reaches when `HasStatus('STARCHILD_RAIN_FULL_TECH',context.Source)`. Unmarked target: the short list, as before.

### 8 · *Nightfall* — Outpouring rank II (level 4)

`Arcana_Passive_Nightfall`: `Properties "Highlighted"`, the rule text. No boost: `ARCANA_Starchild_Dusk` reads it
(§2), and every heal's Dawn branch already exists from §4.

**Built 2026-12-10** (`_wip/Starchild/arc0025/80_nightfall.patch`): the passive in `STARCHILD PASSIVES`, text C4, the name reusing the Nightfall status's string, its icon (`Spell_Evocation_Darkness`). The progression grants it at level 4 (§20).

**Changed 2026-12-13 (QA round 5, `[fechado] ARC-0025`; Owner: "Status Dawn no aliado")** (`_wip/Starchild/arc0025/216_dawn_texts.patch` by `216_mk_dawn_texts.pl`; backup `ARC-0025_2026-12-13_dawn`). The new visible `STARCHILD_DAWN` (*Dawn*, `ForceOverhead`, `Spell_Evocation_Sunbeam`) shows that her heal on the ally is a Dawn: `ARCANA_Starchild_Dusk` (region Dawn) puts it on with *Nightfall*, and on *Dusk* while a Starchild who marks the ally has `STARCHILD_DAWNBRINGER`, and takes it off when neither holds. Checked on `StatusApplied`/`StatusRemoved` of Nightfall, Dusk and Dawnbringer and on `SavegameLoaded`. The heals still read the marks and Dawnbringer themselves. The passive's text tags *hit points* and *Dawn* (the status is its tooltip).

### 9 · Card · *Rekindle* (level 5, card level 3, Action, long-rest cooldown, Unique)

`Target_Arcana_Drawn_Gen_Rekindle` (+ `_4`…`_6`) → `…_Nova`, `…_PhoenixLight`, `…_NewMoon` (+ variants)

| Rule | How it is built | Value (25) | Anchor |
|---|---|---|---|
| Revive | `TargetConditions "Dead() and Ally()"`, `SpellProperties "RegainHitPoints(1);Resurrect(100,<pct>);ApplyStatus(STARCHILD_NIGHTFALL,100,-1)"` | 10 / 15 / 20 / 24% at slots 3–6 | vanilla `Teleportation_Revivify_Deva` `RegainHitPoints(1); Resurrect(100,10)` |
| Nova / Phoenix Light / New Moon | +5% (cap 24) / N×1d4 to allies within 3 m / a tide 2 turns | — | — |

**Built 2026-12-10** (`_wip/Starchild/arc0025/90_rekindle.patch`; 12 variants). As built: a `Target` spell, as the SPEC names it (vanilla `Target_RiseUndead_DeathShepherd` resurrects a `Dead()` target; the 3.1 Starbreath was a `Teleportation` spell with `OriginSpellProperties`, plan B if QA shows the corpse can't be picked); `TargetConditions` Revivify's corpse test (`not Tagged('BLOCK_RESURRECTION') and not Self() and not Item() and Dead()`) + `Ally()`; 9 m (Revivify's), `OncePerRest`, Revivify's icon, sounds, animation and effects; the functors Revivify_Deva's `RegainHitPoints(1);Resurrect(100,<pct>)` then the 3.1 Starbreath's (Movement back, actions spent, `RESURRECTING`), then `ApplyStatus(STARCHILD_NIGHTFALL,100,-1)`. Hymn locks: Nova Stars, Phoenix Light Sun, New Moon Moon. Phoenix Light is the Noonday Pour spill (`AreaRadius 3`, every functor `TARGET:`, `STARCHILD_SPILL_TECH`, answers nothing); New Moon `STARCHILD_TIDE_3` for 2 turns. The percentage climbs with the slot through a new generator rule, `upcast_resurrect: { value: 5, cap: 24 }` in the card's 25.01 file (`gen_upcast_variants.pl`): 10 / 15 / 20 / 24%, Nova 15 / 20 / 24 / 24%; the burst by `upcast_die each`, the tide by `upcast_status`.

**Rebuilt 2026-12-13:** Phoenix Light (+ `_4`…`_6`) hits one ally; its N×1d4 spill is `Projectile_Arcana_Inner_Spell_Rekindle_Spill[_k]` — see §6.

**Changed 2026-12-13 (QA round 5):** the container's text tags *Nightfall*; each child says the revive percentage (`DescriptionParams` = its own `Resurrect` value: Nova 15/20/24/24%, Phoenix Light and New Moon 10/15/20/24%) with *hit points* tagged. The Owner removed the `Cooldown` field from the container and Nova in the Toolkit (kept).

**Changed 2026-12-14** (QA round 6, `[fechado] ARC-0025`; `_wip/Starchild/arc0025/218_round6.patch` by `218_mk_round6.pl`; backup `ARC-0025_2026-12-14_round6`). **Bug:** the children's Nightfall, spill, tide, tech and Tier III heal were tried on the ally still dead (`StatusAttempt` before `Resurrected`) and never landed. The children keep only the revive (`RegainHitPoints(1);Resurrect(100,<pct>);…;ApplyStatus(RESURRECTING,100,1)`); `ARCANA_Starchild_Rekindle` keeps her last cast (`DB_ARCANA_Starchild_Rekindling`, from `CastSpell`) and on `StatusApplied(ally, "RESURRECTING", her)` applies Nightfall, Phoenix Light's spill (the burst status), New Moon's `STARCHILD_TIDE_N` (2 turns), Tier III's focused heal as the hidden `STARCHILD_REKINDLE_FOCUS_N` (`OnApplyFunctors RegainHitPoints(Nd4)`, behind her first-heal gate; Phoenix Light and New Moon), then `STARCHILD_HEAL_TECH_N`.

### 10 · Card · *Halo* (level 6, card level 2, Bonus Action)

`Target_Arcana_Drawn_Gen_Halo` (+ `_3`…`_6`) → `…_Starshield`, `…_Corona`, `…_MoonRing`; `STARCHILD_HALO`,
`_STARSHIELD`, `_CORONA`

| Rule | How it is built | Value (25) | Anchor |
|---|---|---|---|
| AC while marked | `Boosts "IF(HasAnyStatus({'STARCHILD_DUSK','STARCHILD_NIGHTFALL'},{},{},context.Source)):AC(3)"` — the context inside a status boost is **P10** | +3 (+4), 3 turns (5) | vanilla `HasAnyStatus({…},{},{},context.Source)` |
| Corona | a status with `StatsFunctorContext "OnAttacked"` and a hit condition applies `BURNING` 2 turns to the attacker (the attacker side of the functor is **P10**) | 2 turns | vanilla `OnAttacked` 49× |

**Built 2026-12-11** (`_wip/Starchild/arc0025/100_halo.patch`; 16 variants, slot only). As built: the container is Shield of Faith's presentation (18 m, an ally, bonus action + slot 2); Starshield `STARCHILD_HALO_STARSHIELD` (AC 4), Corona `STARCHILD_HALO_CORONA`, Moon Ring `STARCHILD_HALO` for 5 turns; the three share `StackId "STARCHILD_HALO"` and the two children `using` the base. **P10, plan A:** `Boosts "IF(HasStatus('STARCHILD_DUSK',context.Source) or HasStatus('STARCHILD_NIGHTFALL',context.Source)):AC(3)"` (in a status boost `context.Source` is the carrier: vanilla `IF(Tagged('BRANDED',context.Source)):Advantage(DeathSavingThrow)`). Corona: `StatsFunctorContext` lives only on passives, so `STARCHILD_HALO_CORONA` carries the hidden `Arcana_Passive_HaloCorona` (`OnAttacked`, `IsAttack() and HasDamageEffectFlag(DamageFlags.Hit)`, `ApplyStatus(SWAP,BURNING,100,2)`, the vanilla attacker burn); **Owner 2026-12-11:** it burns all the Halo long, marked or not (D13). Status texts are drafts.

**Changed 2026-12-14** (QA round 6, `[fechado] ARC-0025`; `_wip/Starchild/arc0025/218_round6.patch` by `218_mk_round6.pl`; backup `ARC-0025_2026-12-14_round6`). Owner: always on, +2 (Starshield +3); the children say how much. `STARCHILD_HALO` `AC(2)`, Starshield `AC(3)`, no condition. **Corona:** an enemy that ends its turn within 3 m of the ally is set Burning for 2 turns (Owner: with the AC up, an enemy rarely hit the ally): `AuraRadius 3`, `AuraStatuses` → hidden `STARCHILD_CORONA_HEAT` (`TickType EndTurn`, `TickFunctors ApplyStatus(BURNING,100,2)`, DARKNESS_RISE's form); `Arcana_Passive_HaloCorona` removed; the child's `TooltipStatusApply` shows Burning 2 turns. Texts tag *Armour Class* and *Burning*.

### 11 · Card · *Guiding Light* (level 6, card level 3, Action)

`Target_Arcana_Drawn_Gen_GuidingLight` (+ `_4`…`_6`) → `…_Polaris`, `…_SunDog`, `…_Moonpath`; `STARCHILD_GUIDING_LIGHT`

| Rule | How it is built | Value (25) | Anchor |
|---|---|---|---|
| Mark | status on the enemy, 3 turns, no Concentration; `OnAttacked`: if the attacker is in Dusk / Nightfall and hits → `RegainHitPoints` on the attacker | 1d6 + mod (2d6) | `OnAttacked` |
| Sun Dog | on the enemy's death the mark moves to the nearest enemy, keeping the turns — **P11** (plan B: Osiris on `Died`) | — | — |
| Moonpath | 5 turns, −3 m | — | — |

**Built 2026-12-11** (`_wip/Starchild/arc0025/110_guiding_light.patch`, goal `ARCANA_Starchild_GuidingLight`; 12 variants, slot only). As built: an enemy within 18 m, no roll, action + slot 3; one status per child sharing `StackId "STARCHILD_GUIDING_LIGHT"` (`_POLARIS`, `_SUNDOG`, `_MOONPATH` `using` the base; Moonpath `ActionResource(Movement,-3,0)`, Ray of Frost's), each carrying a hidden heal passive (`Arcana_Passive_GuidingLight`, `_Polaris`): `OnAttacked`, a hit by an attacker in Dusk / Nightfall (`context.Source`), `RegainHitPoints(SELF,1d6|2d6+SpellCastingAbilityModifier)` (SELF the attacker). QA: whose modifier it reads (Owner 2026-12-11: test, then decide). **P11, plan B:** the goal keeps who lit the Sun Dog star (`StatusApplied`), and at `Dying` moves it to her nearest living enemy in the same fight (`DB_ARCANA_Aspect_InCombat`, `GetDistanceTo`, the Two Pillars pattern) with `GetStatusTurns` × 6 s, as the plain `STARCHILD_GUIDING_LIGHT`, so it moves once. Status texts are drafts.

**Changed 2026-12-14** (QA round 6, `[fechado] ARC-0025`; `_wip/Starchild/arc0025/218_round6.patch` by `218_mk_round6.pl`; backup `ARC-0025_2026-12-14_round6`). Owner: any ally who hits the star regains 2 hit points (Polaris 4), marked or not: the passives' `Conditions` end `and Enemy()`, `RegainHitPoints(SELF,2|4)`. **Bug, Sun Dog:** at `Dying` the star already reads as inactive (`HasActiveStatus` 0, osirislog 14:30), so it never moved; the check is gone, the move keeps the turns `GetStatusTurns` still gives or lasts 2 turns, and a `StatusRemoved` rule drops the row when the star runs out while the enemy lives.

### 12 · Card · *Elpis' Jar* (ultimate, level 7, card level 4, Bonus Action, once per combat, Unique)

`Target_Arcana_Drawn_Gen_ElpisJar` (+ `_5`, `_6`) → `Shout_…_WishingStar`, `_Midsummer`, `_HarvestMoon`

| Rule | How it is built | Value (25) | Anchor |
|---|---|---|---|
| The heal | `AreaRadius 18`, `Ally()`: N×1d4 + mod, plus the answer on each marked ally (§2) | — | `Shout_HealingWord_Mass` |
| Once per combat | `Cooldown "OncePerCombat"` | — | vanilla, 107× |
| Wishing Star / Midsummer / Harvest Moon | +N×1d4 on marked / radius 30 m, N×1d6 + mod unmarked / a 1d6 tide 2 turns | — | — |

**Built 2026-12-11** (`_wip/Starchild/arc0025/120_elpis_jar.patch`, written by `120_mk_elpis_litd.pl`; 8 variants, `upcast_die each`). As built: a `Target` container on herself (Hesperus's form, P1; bonus action + slot 4, `OncePerCombat` on it and each child) with `Shout` children, Mass Healing Word's area and presentation (`AreaRadius 18`, `Ally()`, so she is healed too). Per ally, three branches: Nightfall `4d4+4d8+mod`, Dusk `4d4+4d4+mod`, unmarked or herself `4d4+mod` (written at slot 4; the generator gives N dice), then Light in the Dark's +mod (§13), then the answer pair; the answer and its bonus carry `not Self()` (**Owner 2026-12-11:** she is healed, never answered). Wishing Star adds `+4d4` to both marked branches; Midsummer `AreaRadius 30` and the base `4d6` for everyone (**Owner 2026-12-11**); Harvest Moon `ApplyStatus(STARCHILD_TIDE_HARVEST,100,2)` on everyone healed (new, `using STARCHILD_TIDE_1`, pulse 1d6). An area heal: no `STARCHILD_FIRST_HEAL_TECH`.

**Changed 2026-12-14** (QA round 6, `[fechado] ARC-0025`; `_wip/Starchild/arc0025/218_round6.patch` by `218_mk_round6.pl`; backup `ARC-0025_2026-12-14_round6`). Texts tag *Dusk* and *Nightfall*.

### 13 · *Light in the Dark* — Outpouring rank III (level 8)

`Arcana_Passive_LightInTheDark`: `Properties "Highlighted"`; the goal of §2 reads her own HP too when she has it (her
mark is never answered: heals don't carry `ANSWERED` on SELF); the heal children add `+SpellCastingAbilityModifier`
under `IF(HasAnyStatus({'STARCHILD_DUSK','STARCHILD_NIGHTFALL'},{},{},context.Source) and not <Dawn>)`.

**Built 2026-12-11** (`_wip/Starchild/arc0025/130_light_in_the_dark.patch`, `` lines written by `120_mk_elpis_litd.pl` from the live entries). The passive (C6, `[1]` = `RegainHitPoints(SpellCastingAbilityModifier)`). No goal change: §2 already reads her with the passive. **Owner 2026-12-11:** the main heal of Outpouring (3), Hesperus (3) and Cleansing Rain (3) gets, right before the answer, `IF((HasStatus('STARCHILD_DUSK',context.Source) or HasStatus('STARCHILD_NIGHTFALL',context.Source)) and not HasStatus('STARCHILD_NIGHTFALL')):RegainHitPoints(SpellCastingAbilityModifier)` (Cleansing Rain heals only a marked ally: `and HasStatus('STARCHILD_DUSK')`); Elpis' Jar carries it from §12; not the Sun's spill, the tides or Phoenix Light. Her mark is never answered: Outpouring and Hesperus never target her; Cleansing Rain's answer pair gained `not Self()`. The variants were regenerated (only those 9 heals and their variants changed).

**Changed 2026-12-15** (QA round 7, `[fechado] ARC-0025`; `_wip/Starchild/arc0025/219_round7.patch` by `219_mk_round7.pl`; backup `ARC-0025_2026-12-15_round7`). The passive's text tags *Dusk* and *Nightfall*.

### 14 · Card · *Tether* (level 9, card level 4, Action)

`Target_Arcana_Drawn_Gen_Tether` (+ `_5`, `_6`) → `…_Starline`, `…_SolarWake`, `…_Undertow`; `STARCHILD_STARLINE`

| Rule | How it is built | Value (25) | Anchor |
|---|---|---|---|
| Pull | `Force(-9,OriginToEntity,Neutral,false,true)` on the ally, 18 m, no opportunity attacks; a marked ally `RemoveStatus(SG_Stunned);RemoveStatus(SG_Restrained);RemoveStatus(SG_Paralyzed)` | 9 m | `Target_ThornWhip` `Force(-3, OriginToEntity, Neutral, false, true)`; a negative `Force` on an ally proven by *Maiden's Shelter* (LH94) |
| Starline / Solar Wake / Undertow | +2 AC until their turn / Burning 2 turns on enemies next to the start / half movement 2 turns | — | — |

**Built 2026-12-11** (`_wip/Starchild/arc0025/140_tether.patch`; 8 variants, slot only). As built: an ally within 18 m, action + slot 4, Thorn Whip's presentation; the pull is the Lionheart's Shelter form, `Force(-9,OriginToEntity,Friendly)` (proven in game, LH94), not the Neutral form written above; a marked ally loses `SG_Stunned`, `SG_Restrained`, `SG_Paralyzed` before the pull; no answer. Starline `STARCHILD_STARLINE` (`AC(2)`, 1 turn, `TickType "StartTurn"`); Solar Wake and Undertow read the enemies within 2 m of the start before the pull (`AreaRadius 2`, every functor `TARGET:`, `TARGET:AOE:IF(Enemy() and not Dead())`): `BURNING` 2 turns, or `STARCHILD_UNDERTOW` (**new, Owner 2026-12-11**: `ActionResourceMultiplier(Movement,50,0)`, 2 turns). Status texts are drafts.

**Changed 2026-12-15** (QA round 7, `[fechado] ARC-0025`; `_wip/Starchild/arc0025/219_round7.patch` by `219_mk_round7.pl`; backup `ARC-0025_2026-12-15_round7`). The Owner fixed Tether's stats in the Toolkit (it did not work; it works now; those edits are the Owner's). The text tags *Opportunity Attacks*, *Dusk*, *Nightfall*, *Stunned*, *Restrained*, *Paralysed*.

### 15 · Card · *Stillness* (level 9, card level 5, Action)

`Target_Arcana_Drawn_Gen_Stillness` (+ `_6`) → `…_FixedStars`, `…_HighNoon`, `…_Midnight`; `STARCHILD_STILLNESS`,
`STARCHILD_STILLNESS_AURA`

| Rule | How it is built | Value (25) | Anchor |
|---|---|---|---|
| The zone | 18 m, 6 m, 1 turn: `SILENCED` inside; at the end still inside → `RESTRAINED` (save); Disadvantage on attacks at marked allies | — | `Target_Silence` (`Summon(…,SILENCED_AURA)`, `AreaRadius 6`); the old Equinox aura |

**Built 2026-12-11** (`_wip/Starchild/arc0025/150_stillness.patch`; 4 variants, slot only). As built: the Silence spell's form (`GROUND:Summon(edca6656-…,1,Projectile_AiHelper_Silence,,,STARCHILD_STILLNESS_AURA)`, 1 turn, no Concentration; Midnight 2 turns) and the 3.1 Equinox's: the aura gives enemies `STARCHILD_STILLNESS` (`SILENCED`'s Boosts + `IF(HasStatus('STARCHILD_DUSK',context.Target) or HasStatus('STARCHILD_NIGHTFALL',context.Target)):Disadvantage(AttackRoll)`), whose `OnRemoveFunctors` are `IF(not Dead() and not SavingThrow(Ability.Strength, SourceSpellDC())):ApplyStatus(RESTRAINED,100,1)`. **Owner 2026-12-11:** as the 3.1 Equinox, an enemy who walks out early also makes the save. Fixed Stars: `STARCHILD_STILLNESS_AURA_FIXED` gives `STARCHILD_STILLNESS_FIXED` (the save with Disadvantage); High Noon: `STARCHILD_STILLNESS_AURA_WIDE` (`AuraRadius 9`, the child `AreaRadius 9`) (all three new, Owner 2026-12-11). QA: the DC, read from the summoned zone. Status texts are drafts.

**Changed 2026-12-15** (QA round 7, `[fechado] ARC-0025`; `_wip/Starchild/arc0025/219_round7.patch` by `219_mk_round7.pl`; backup `ARC-0025_2026-12-15_round7`). **High Noon** (Owner: the larger zone did not match its visual; "Todos no fim: Burning"): the normal 6 m zone and summon (`edca6656…`); `STARCHILD_STILLNESS_AURA_NOON` (`using` the aura) puts `STARCHILD_STILLNESS_NOON` (`using` the stillness), whose `OnRemoveFunctors` set every enemy still inside Burning 2 turns, then the Strength save or Restrained; `STARCHILD_STILLNESS_AURA_WIDE` removed. Texts tag *Silenced*, *Restrained*, *Disadvantage*, *Dusk*, *Nightfall*.

### 16 · Card · *Long Twilight* (level 10, card level 5, Action)

`Target_Arcana_Drawn_Gen_LongTwilight` (+ `_6`) → `Shout_…_BlueHour`, `_GoldenHour`, `_LongNight`;
`STARCHILD_LONG_TWILIGHT` (+ `_BLUE` for Blue Hour, New id) — the goal of §2 reads them.

**Built 2026-12-11** (`_wip/Starchild/arc0025/160_long_twilight.patch`; 4 variants, slot only). As built: a `Target` container on herself with `Shout` children (Elpis' Jar's form, P1), action + slot 5, Beacon of Hope's presentation and area without Concentration (`AreaRadius 6`, `Ally() and not Dead()`, so she is in it). Blue Hour `STARCHILD_LONG_TWILIGHT_BLUE` 3 turns; Golden Hour `STARCHILD_LONG_TWILIGHT` 3 turns, `AreaRadius 9`; Long Night `STARCHILD_LONG_TWILIGHT` 4 turns. No goal change: `PROC_ARCANA_Starchild_Lines` already reads both (66.7 / 33.3). Status texts are drafts.

**Changed 2026-12-15** (QA round 7, `[fechado] ARC-0025`; `_wip/Starchild/arc0025/219_round7.patch` by `219_mk_round7.pl`; backup `ARC-0025_2026-12-15_round7`). Texts tag *Dusk* and *hit points* (container and both statuses; *Nightfall* on Blue Hour's).

### 17 · Card · *Flare* (level 10, card level 5, Action, 3 copies)

`Target_Arcana_Drawn_Gen_Flare` (+ `_6`) → `…_Supernova`, `…_SolarFlare`, `…_Moonburn`

| Rule | How it is built | Value (25) | Anchor |
|---|---|---|---|
| The fire | 18 m, radius 3 m, `SpellRoll "not SavingThrow(Ability.Dexterity, SourceSpellDC())"`, `DealDamage(5d6,Fire,Magical)` / half; `BURNING` 2 turns; marked allies in the area answered with 5d4 + mod (`_6`: 6d6 / 6d4 + mod, SC43) | — | `Projectile_Fireball` |

**Built 2026-12-11** (`_wip/Starchild/arc0025/170_flare.patch`; 4 variants, `upcast_die each`: `_6` 6d6 / 6d4 + mod). As built: Flame Strike's form (`Target_FlameStrike`: a `Target` spell on a point, `AreaRadius 3`, every creature in the area rolls the DEX save; its presentation). `SpellSuccess` (failed save) `IF(Enemy()):DealDamage(5d6,Fire,Magical);IF(Enemy()):ApplyStatus(BURNING,100,2)`, `SpellFail` `IF(Enemy()):DealDamage(5d6/2,Fire,Magical)`; both branches end with the answer for `Ally()` in Dusk or Nightfall (5d4 + mod, then the answer pair with `not Self()`), so a marked ally is healed whatever it rolls. Burning only on a failed save ("possibly", D24). No ground fire; no Light in the Dark (an area answer, as the Sun's spill). Supernova `GROUND:CreateExplosion(Projectile_Arcana_Inner_Spell_FlareCore)` (**new, Owner 2026-12-11**: 1 m, its own DEX save, 3d6 / half, enemies, no upcast); Solar Flare `AreaRadius 5`; Moonburn `BURNING` 3 turns + `STARCHILD_UNDERTOW` 1 turn on a failed save. The 3 copies are a deck matter (not in the stats).

**Changed 2026-12-15** (QA round 7, `[fechado] ARC-0025`; `_wip/Starchild/arc0025/219_round7.patch` by `219_mk_round7.pl`; backup `ARC-0025_2026-12-15_round7`). Texts tag *Burning*, *Dusk*, *Nightfall*. Supernova says the centre's extra damage: the `Projectile_Arcana_Inner_Spell_FlareCore` explosion, 3d6 Fire to enemies within 1 m, Dexterity save halves (`DescriptionParams DealDamage(3d6,Fire)`; the same at levels 5 and 6). Moonburn's "slowed" is *Undertow* (`STARCHILD_UNDERTOW`).

### 18 · Card · *Dawnbringer* (capstone, level 11, card level 6, Action, long-rest cooldown, Unique)

`Target_Arcana_Drawn_Gen_Dawnbringer` → `Shout_…_Daystar`, `_Sunrise`, `_Moonset`; `STARCHILD_DAWNBRINGER` — the heal
children's Dawn branch reads `IF(HasStatus('STARCHILD_NIGHTFALL') or (HasStatus('STARCHILD_DUSK') and
HasStatus('STARCHILD_DAWNBRINGER',context.Source)))`.

**Built 2026-12-13** (`_wip/Starchild/arc0025/180_dawnbringer.patch`, written by `180_mk_dawnbringer.pl` from the live entries; a level-6 card, no variants). As built: a `Target` container on herself with `Shout` children (Elpis' Jar's form, P1), action + slot 6, `OncePerRest`, Daylight's presentation; each child puts `STARCHILD_DAWNBRINGER` on her, 3 turns (Moonset 4). The 15 answering heals (Outpouring 3, Hesperus 3, Cleansing Rain 3, Elpis' Jar 3, Flare 3) read the target's mark as Dawn = `(HasStatus('STARCHILD_NIGHTFALL') or (HasStatus('STARCHILD_DUSK') and HasStatus('STARCHILD_DAWNBRINGER',context.Source)))` and Dusk = `(HasStatus('STARCHILD_DUSK') and not HasStatus('STARCHILD_DAWNBRINGER',context.Source))` in every functor but the `RemoveStatus` of a mark: the Dawn heal, the Hymn's peak and `ANSWERED_NIGHTFALL_TECH` (**Owner 2026-12-13: counted 2**); Light in the Dark stays off a Dawn. **Owner 2026-12-13:** Daystar `STARCHILD_DAWNBRINGER_DAYSTAR`: the Dawn +N×1d4 (N = the heal's slot level, scaled by the variants; Hesperus 4d4, its level-9+ heal); Sunrise `STARCHILD_DAWNBRINGER_SUNRISE`: the Sun's spill heals +N×1d4 (Noonday Pour, Sunshower, Last Ray), not a wider spill (the radius is the spell's `AreaRadius`; D27 changed). Status texts are drafts.

**Changed 2026-12-15** (QA round 7, `[fechado] ARC-0025`; `_wip/Starchild/arc0025/219_round7.patch` by `219_mk_round7.pl`; backup `ARC-0025_2026-12-15_round7`). Texts (container, status, Daystar child and status) tag *Dawn*, *Dusk*, *Nightfall*: "your heals answer Dusk as they answer Nightfall, with Dawn".

### 19 · The Awakening — 17 · The Star

`Arcana_Passive_Aspect_Star_Awakening`, `_I`, `_II`, `_III` (kept, rewritten); `ASPECT_AWAKENED_STAR*`,
`ASPECT_PROGRESS_STAR*` (kept, regenerated); `FIRST_STAR`, `STARFALL`, `ECLIPSE`; `STARCHILD_UNDYING_HOPE` (+ its
`DOWNED` status), `STARCHILD_STARFALL_STARS`, `_SUN`, `_MOON`, `STARCHILD_DAZZLED`, `STARCHILD_GREAT_STAR`;
`Shout_Arcana_Created_Spell_Aspect_TheGreatStar`, `Target_Arcana_Inner_Spell_TheGreatStar_Answer`; goals
`ARCANA_Aspect_Star` (rewritten), `ARCANA_Starchild_TheGreatStar`

| Rule | How it is built | Value (25) | Anchor |
|---|---|---|---|
| Count | `PROC_ARCANA_Starchild_Answered` → `PROC_ARCANA_Aspect_Progress` (COUNT type) | 3 / 5 / 8 | `ARCANA_Aspect_Common` |
| Named tiers | hidden statuses (`DisableOverhead;DisableCombatlog;DisablePortraitIndicator`), LSTags in the Awakening passive (`_SUBCLASS_STANDARD` §7.1, the Windborn) | — | `Arcana_Passive_Aspect_Fool_*` |
| Undying Hope | `STARCHILD_UNDYING_HOPE` on each ally at Tier I, once per fight: `Boosts "DownedStatus(STARCHILD_UNDYING_HOPE_DOWNED,…)"`; the goal applies Dusk (level 3) or Nightfall (with `Arcana_Passive_Nightfall`) at 1 HP — **P12** | 1 HP | vanilla `DEATH_WARD` `DownedStatus(DEATH_WARD_DOWNED,10)` |
| The Great Star | card applies `STARCHILD_GREAT_STAR` 2 turns; the goal casts `UseSpell(_SC,"Target_Arcana_Inner_Spell_TheGreatStar_Answer",_Ally,_Ally,1)` on the lowest-HP marked ally on the cast and at her turn start; the inner spell has no cost and `RegainHitPoints(LevelMapValue(Starchild_GreatStar)+SpellCastingAbilityModifier)` and answers (§2) — **P13** | Lodestar Balm at her highest slot | `UseSpell` (:1060); `LevelMapValue(D6Cantrip)` in Thorn Whip |
| Starfall | in each heal child: `IF(HasStatus('STARFALL',context.Source) and not HasStatus('STARCHILD_FIRST_HEAL_TECH',context.Source)):ApplyStatus(STARCHILD_STARFALL_<HYMN>,100,2)` on the ally; that status passes the condition on its `OnAttack` hit and removes itself (`RemoveEvents "OnAttack"`) | Dazzled 1 / half movement 2 / Burning 2; +1 at 12 | vanilla `RemoveEvents "OnAttack"` 26×; `BANE` `RollBonus(Attack,-1d4)` |
| Eclipse | the same branch with `ECLIPSE`: the three shapes and the three conditions | — | — |

**Built 2026-12-13 — 19a** (`_wip/Starchild/arc0025/190a_awakening.patch`, written by `190_mk_awakening.pl`; goals `ARCANA_Aspect_Star.txt` rewritten and `ARCANA_Starchild_TheGreatStar.txt` new, copies in `_wip`). **Owner 2026-12-13:** feature 19 in two halves; 19b (Starfall, Eclipse) next. As built: `ARCANA_Aspect_Common.txt` STAR rows 3 / 5 / 8, `DB_ARCANA_AspectShow("STAR", "COUNT")`; `gen_awakening_progress.pl` STAR in the Windborn model (`ASPECT_PROGRESS_STAR_I..III` regenerated; its tests updated). The count answers `PROC_ARCANA_Starchild_Answered`: `PROC_ARCANA_Aspect_Step` once, twice for Nightfall (her own mark never counts). The Awakening passive, the tier passives (hidden, no functors) and `ASPECT_AWAKENED_STAR*` keep their ids and handles (texts E1–E5 in place); `ASPECT_AWAKENED_STAR` unlocks The Great Star; `FIRST_STAR`, `STARFALL`, `ECLIPSE` are the hidden named statuses (Starfall's and Eclipse's effects in 19b). Undying Hope: `STARCHILD_UNDYING_HOPE` (vanilla Death Ward, `DownedStatus(STARCHILD_UNDYING_HOPE_DOWNED,10)`; the DOWNED status `using DEATH_WARD_DOWNED` removes the ward and heals 1, Guaranteed) on every ally in her fight at Tier I (not her); the catch marks the ally (Nightfall with `Arcana_Passive_Nightfall`, Dusk before) and spends the others; if the catch shows as Downed (which clears marks), the mark is applied again when the ally rises (P12). The Great Star: an **Action** (SC44; QA asks the Owner), Level 0, `OncePerCombat`, `Temporary`; `STARCHILD_GREAT_STAR` 2 turns, `TickType EndTurn`; the goal answers on the cast and at her turn start with `UseSpell(_SC,"Target_Arcana_Inner_Spell_TheGreatStar_Answer",_Ally,_Ally,1)` on the marked ally with the fewest HP. The answer: Lodestar Balm at her highest slot by class-level branches (2 at 3 … 6 at 11) instead of the `LevelMapValue` table (the Dawn and Dusk dice differ per mark: three tables), with the Dawn rule of §18, Daystar 6d4 and Light in the Dark. Undying Hope's and the star's status texts are drafts.

**Built 2026-12-13 — 19b** (`_wip/Starchild/arc0025/191b_starfall_eclipse.patch`, written by `191_mk_starfall.pl` from the pre-19b backup). **Owner 2026-12-13:** the four single-target cards carry it (Outpouring, Hesperus, Cleansing Rain, Rekindle: 12 children); Eclipse joins the shapes of the two Hymns she is not singing, at the card's slot level N; ids approved, with `Projectile_Arcana_Inner_Spell_EclipseSpill_1..6` in place of `STARCHILD_ECLIPSE_1..6` (a status cannot reach an area) and `STARCHILD_RAIN_CLEANSE`. As built: the tier is read from the tier **status** (`ASPECT_AWAKENED_STAR_II` or `_III`; the tier passives are also granted by level in Progressions, so `HasPassive` would fire without the Awakening) — not from the named statuses of the row above. Starfall: `STARCHILD_STARFALL_<HYMN>` (2 turns) on the ally, `_12` from class level 12; each carries a hidden `OnAttack` passive (`IsHit() and Enemy()`, the old Moonlit pattern) that applies `STARCHILD_DAZZLED` 1 / `STARCHILD_UNDERTOW` 2 / `BURNING` 2 (2 / 3 / 3 at 12) and removes the status. Eclipse: the other two `_12` statuses; focused `RegainHitPoints(Nd4)`; tidal `STARCHILD_TIDE_N`; radiant `CreateExplosion(Projectile_Arcana_Inner_Spell_EclipseSpill_N)` between `STARCHILD_SPILL_TECH` on and off (N x 1d4 to allies, 2d4 Fire to enemies, 3 m). N: Outpouring 1, Cleansing Rain 2, Rekindle 3 (scaled in the variants: `upcast_status` now takes several prefixes), Hesperus 4. Every child applies `STARCHILD_FIRST_HEAL_TECH` after its riders. Lines under the Toolkit's 4096: Cleansing Rain's marked cleanse moved into `STARCHILD_RAIN_CLEANSE` (`OnApplyFunctors`, vanilla pattern); Outpouring's unmarked branch written "not Dusk and not Nightfall". The Great Star got its ExtraDescription (E7). Starfall status texts are drafts. **P14** (QA L12.1).

**Rebuilt 2026-12-13 (`[fechado] ARC-0025`; Owner: "Sim, mover já")** (`_wip/Starchild/arc0025/203_eclipse_story.patch`, written by `203_mk_eclipse_story.pl`). The Eclipse spill of Hesperus, Cleansing Rain and Rekindle (20 children) leaves Stats, as Outpouring's did (§4): in place of `SPILL_TECH on; CreateExplosion(EclipseSpill_N); SPILL_TECH off`, the Tier III / first-heal gate puts `STARCHILD_SPILL_TECH` and `STARCHILD_ECLIPSE_SPILL_TECH_N` (hidden, N 2–6) on the ally, and `ARCANA_Starchild_Outpouring` sets off `Projectile_Arcana_Inner_Spell_EclipseSpill_N` around them (`DB_ARCANA_Starchild_Burst`, §6). The other riders stay in Stats.

**Moved to the Story 2026-12-13 (`[fechado] ARC-0025`; Owner: crowded `SpellProperties` go to goals, heals stay, the spell keeps reading the mark)** — design `_wip/Starchild/arc0025/214_story_rules_design.md`, plan `214_story_rules_plan.md`, patch `215_story_rules.patch` (by `215_mk_story_rules.pl`, read from the game this time to keep the Owner's lower Cleansing Rain heals); backup `ARC-0025_2026-12-13_story_rules`.
- **Her first heal of the turn** for Hesperus (3 heals), Cleansing Rain (15) and Rekindle (12): the Tier II / Tier III riders and the spell's `STARCHILD_FIRST_HEAL_TECH` gate left the spells; each applies the hidden `STARCHILD_HEAL_TECH_<N>` (N 2–6, the card's slot level; Hesperus 4). `ARCANA_Starchild_Outpouring` answers `StatusApplied` of that tech: `PROC_ARCANA_Starchild_Healed` → `PROC_ARCANA_Starchild_FirstHeal(SC, Ally, Hymn, N)` when her gate is unset (Hymn from `STARCHILD_HYMN_<X>` on her), then sets the gate (6 s). Outpouring calls the same `FirstHeal` from `Poured`. The Eclipse rule now puts `STARCHILD_SPILL_TECH` on the ally itself; `STARCHILD_ECLIPSE_SPILL_TECH_2..6` and their burst rows are gone. Tier III's focused heal stays in the spell behind the gate. The generator checked each old rider set against the rule before removing it.
- **The Great Star's answer**: `_Answer` (2d10), `_Answer_5`, `_7`, `_9`, `_11` (3d10…6d10), no level guards; `ARCANA_Starchild_TheGreatStar` picks by `GetLevel` (character level: equal to the Arcana level unless multiclassed).
- **Cleansing Rain's short list** (Poisoned, Disease, Paralyzed, Blinded, Astarion's Weak): the hidden `STARCHILD_RAIN_PURGE` (OnApplyFunctors) in the 15 children and the 5 spills.

**Changed 2026-12-14** (QA round 6, `[fechado] ARC-0025`; `_wip/Starchild/arc0025/218_round6.patch` by `218_mk_round6.pl`; backup `ARC-0025_2026-12-14_round6`). Starfall's Moon condition is the mod's *Undertow* (`STARCHILD_UNDERTOW`, halved movement, the Hamstring icon), not vanilla Hamstrung: the four Starfall texts say "caught in the *Undertow*" with its LSTag.

### 20 · Lists, progression, level map

| Piece | Content |
|---|---|
| `SpellLists.lsx` | one list per level that grants something (DESIGN §9): containers and utilities |
| `Progressions.lsx` | the Starchild nodes 1–12: passives `Arcana_Passive_Dusk` (1), `_Nightfall` (4), `_LightInTheDark` (8), the Awakening passive (3) and tiers (3, 7, 12); the spell lists by level |
| `LevelMapValues.lsx` | `Starchild_GreatStar`: Lodestar Balm's dice by level (slot L1 at 1–2 … L6 at 11–12) |

What each level grants is DESIGN §9 exactly; the QA checks the level-up screen against it.

**Built 2026-12-13** (`_wip/Starchild/arc0025/200_apply_lsx.pl`, both copies). Lists: Level 1 Sing a Hymn, Comet, Outpouring · 2 Lantern, Hesperus (new) · 3 Cleansing Rain · 5 Rekindle · 6 Halo, Guiding Light (new) · 7 Elpis' Jar · 9 Tether, Stillness · 10 Long Twilight, Flare (new) · 11 Dawnbringer; the empty Level 12 list deleted. Progression: Dusk at 1 (both rows; the 3.1 CosmicOmen passives, deleted in feature 0, leave), Awakening + Tier I at 3, Nightfall at 4, Tier II at 7, Light in the Dark at 8, Tier III at 12. No `LevelMapValues` row (19a sizes The Great Star by class level). New list UUIDs in 52.04.

### 21 · PC edition

`CardDB.lua`: the 13 containers (`aspect = "Starchild"`, `keywords = { Choose = true }`; Unique where the design says),
The Great Star in the Aspect map; `ARCANA_CardFamilies`: the Starchild rows. `CardDBTest.lua` passes.

**Built 2026-12-13** (game copy edited in place; backup `ARC-0025_2026-12-13_f21`). `CardDB.lua`: the 13 containers (`Choose`; `Unique` on the four with a cooldown of their own: Cleansing Rain, Rekindle, Elpis' Jar, Dawnbringer), their 39 children in `D.containers`, The Great Star as a card and in `D.statusConjures` (`ASPECT_AWAKENED_STAR`, the status that unlocks it, as the Lionheart's). **Deviation:** Sing a Hymn and its three children join `D.skipPrefixes`, so the deck never locks them in combat (the design keeps it a bonus action while Unsung, DESIGN §5.1; every utility is locked in combat otherwise); Lantern stays locked (no effect in combat). `ARCANA_CardFamilies` already carried the Starchild rows (rewritten by `gen_upcast_variants.pl` on every `--apply`); a dry run after feature 20's lists changes no Starchild variant. `CardDBTest.lua`: one Starchild case; the suite passes offline (Lua 5.4.6, `53.03_Validators/run_tests.lua`: 139 passed, 0 failed; the case fails when an entry is broken on purpose).

## Probes

| P# | Question | Plan B | QA |
|---|---|---|---|
| P1 | A `Shout` child of a `Target` container casts | `Shout` container for those cards | L2 Hesperus |
| P2 | `RequirementConditions "HasStatus('STARCHILD_HYMN_<X>')"` greys a child | `IF(HasStatus)` branches in one spell | L1 |
| P3 | Sing a Hymn as a bonus action only while Unsung | always a bonus action | L1 |
| P4 | A heal reads the mark before its own `RemoveStatus` | the `_TECH` status carries the bonus | L1 |
| P5 | Afterglow +1 turn next to a marked ally | no +1 | L1 |
| P6 | 10% of her max HP as a self-cost | a fixed `LevelMapValue` per level | L1 |
| P7 | `STARCHILD_FIRST_HEAL_TECH` (1, `StartTurn`) lasts until her next turn | Osiris clears it on `TurnStarted` | L7 |
| P8 | Lantern off in combat | `IF(not InCombat())` in the boosts | L2 |
| P9 | A reaction on a status landing on an ally | Osiris `UseSpell` on the mark | L2 |
| P10 | `context.Source` in a status boost condition is the carrier | `context.Target` | L6 |
| P11 | Sun Dog moves the mark on death | Osiris on `Died` | L6 |
| P12 | Undying Hope at 1 HP, then a mark | apply the mark in the Downed status's functors | L3 |
| P13 | `UseSpell` from Osiris casts a hidden cost-free heal | the card heals once on cast, no second turn | L3 |
| P14 | A status cleanses on apply (`STARCHILD_RAIN_CLEANSE`, duration 0) and the Eclipse spill skips its target | the cleanse back in the spell (shorter Hymn lines); the target also takes the spill | L12 |

## Tests

`61.02/Starchild/QA_ARC-0025.md`, level by level (OR-5), with each probe at the level it lands.

---

## Appendix — stage 0 sizes (approved 2026-10-17, SC33–SC36)

The tables below are the history of the balance rounds; **`25` holds the current values** (SC37–SC44 moved the levels:
Outpouring II 4, Light in the Dark 8, Rekindle 5, Halo and Guiding Light 6, Elpis' Jar 7, Tether and Stillness 9, Long
Twilight and Flare 10 — Flare a level-5 card, 5d6 / 5d4 + mod, SC43 —, Dawnbringer 11).

### R1 · the heal core (SC33)

N = the slot level; mod = her spellcasting modifier.

| Knob | Proposal | Average at slot 3, mod +4 |
|---|---|---|
| Lodestar Balm (Stars) | N × 1d10 + mod | 20.5 on the target |
| Noonday Pour (Sun) | target N × 1d6 + mod; allies within 3 m N × 1d4; enemies next to the target 1d4 Fire (2d4 from level 7) | 14.5 + 7.5 per ally nearby |
| Rising Tide (Moon) | now N × 1d4 + mod; then N × 1d4 at the start of each of the next 2 turns; attackers of the ally −3 m movement, 1 turn | 11.5 now + 15 later |
| Dusk answer | + N × 1d4 | +7.5 |
| Dawn answer (Nightfall) | + N × 1d8, and the Hymn's part doubled (Sun spill N × 2d4; Moon pulses N × 2d4) | +13.5 |
| HP cost / minimum | 10% of her max HP unless Afterglow / not at ≤ 11% | — |
| Afterglow | 2 turns (+1 next to a marked ally); regain mod HP at each turn end | — |

### R2 · the Awakening and the conditions (SC34)

Goals 3 / 5 / 8 · Dazzled −1d4, 1 turn · half movement 2 turns · Burning 2 turns · the ally's window 2 turns · +1 turn at
level 12 · The Great Star 2 turns, one marked ally (lowest HP) per turn with Lodestar Balm at her highest slot · Undying
Hope once per fight, 1 HP · first-heal gate 1 turn, `StartTurn`.

### R3 · the cards (SC35)

| Card | Base | Stars | Sun | Moon |
|---|---|---|---|---|
| Comet | spell attack N×1d8 Radiant; −30% speed 1 turn; Afterglow 2 turns (+1 next to a marked ally) | +1d8 | N×1d4 Radiant within 2 m | half movement 2 turns |
| Hesperus | 2 reaction charges; 1d6 + mod (2d6 from 5, 3d6 from 9); answers, no bonus | +1d6 | allies within 3 m 1d4 | half now, half at the ally's next turn |
| Cleansing Rain | unmarked 1 condition; marked the whole list + N×1d4 + mod | N×1d8 + mod | 1 condition off allies within 3 m | can't return 2 turns |
| Rekindle | 10% (slot 3), 15 / 20 / 24% at slots 4–6, in Nightfall | +5% (cap 24) | allies within 3 m N×1d4 | tide N×1d4, 2 turns |
| Halo | +3 AC while marked, 3 turns | +4 | attacker Burning 2 turns | 5 turns |
| Guiding Light | mark 3 turns; marked allies who hit it regain 1d6 + mod | 2d6 + mod | jumps on death | 5 turns, −3 m |
| Elpis' Jar | allies within 18 m N×1d4 + mod + the answer | +N×1d4 on marked | 30 m, unmarked N×1d6 + mod | tide 1d6, 2 turns |
| Tether | 18 m, pull 9 m; marked ally ends Stun / Restrained / Paralysed | +2 AC until their turn | Burning 2 turns next to the start | half movement 2 turns |
| Stillness | 18 m, 6 m zone, 1 turn; Silence, then Restrained 1 turn; Disadvantage on attacks at marked allies | Disadvantage on the save | zone 9 m | Silence +1 turn |
| Long Twilight | allies within 6 m, 3 turns: Dusk at ⅔ | Nightfall at ⅓ | 9 m | 4 turns |
| Flare | see SC43 in `25` | +3d6 on the centre | radius 5 m | Burning 3 turns, half movement 1 turn |
| Dawnbringer | 3 turns: Dusk answered as Nightfall | Dawn +N×1d4 | Sun spill 6 m | 4 turns |

### R4 · the last sizes (SC36)

Lantern +1 to its two skills, her and allies within 6 m · Light in the Dark + spellcasting modifier while she is marked,
not added to a Dawn.
