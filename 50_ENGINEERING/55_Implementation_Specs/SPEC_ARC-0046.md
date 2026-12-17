---
id: SPEC_ARC-0046
ticket: ARC-0046
status: ready
implementation: claude
author: Mod Engineer
updated: 2026-12-17
---

# SPEC_ARC-0046 · The Heartsong, standards pass — implementation plan

> Technical source for bringing the Heartsong (XIV · Temperance) from the game of ARC-0017 (R1–R68) to the approved
> design (R70–R84; Design and Narrative gates passed, R84). The Owner decided (2026-12-15) that **Claude implements the
> build through the generator** and there is **no `TOOLKIT_ARC-0046`** (OR-3 entry in the ticket log), as in ARC-0017
> and the Starchild (ARC-0025). Each stage that writes the game is one **`[fechado] ARC-0046`** message; the Owner
> reloads the project in the Toolkit before saving anything there. The tests, level by level, are
> **`61.02/Heartsong/QA_ARC-0046.md`**.

**Intent** (ARC-0046): *the Heartsong now gains something at every level — stronger feelings at 4 and 8, each new
emotion and rank named as it arrives — and awakens one tier a turn in a typical fight, up to The Golden Ewer.*

**Design:** `21.04/Heartsong/DESIGN.md` (§8 passives, §9 Awakening, §10 progression, §13 technical, §13.3 ids) ·
**Decisions:** `21.04/Heartsong/DECISIONS.md` R70–R84 · **Numbers:** `25` (`*_Heartsong_*`, keys `*_arc0046`) ·
**Texts:** `32.04/ARC-0046_Heartsong.md` (N1–N14, passed) · **Generator:** `82_Automation/stats/gen_emotion_alchemy.pl`
+ `t/gen_emotion_alchemy.t` · **Awakening progress:** `82_Automation/stats/gen_awakening_progress.pl` + its test.

## Global constraints

- Everything in Stats / LSX / Osiris; no Script Extender in the mechanic (OR-14). Nothing in the PC deck changes
  except the card-family row of the renamed helper (feature 5).
- **The generator is the source** of every Heartsong Stats entry, level map and goal: change its table and tests,
  never a generated file. ARC-0046 is **stage 5** of the generator's switch (`ARC17_STAGE=5`; `at(5)`), so stage 4
  still writes the game of today and the tests can compare both.
- **Numbers from `25`**: the build reads the `*_arc0046` keys at stage 5. Close (feature 9) moves them into `values:`
  and retires the ARC-0017 `*_next` keys, generator and `25` in the same commit.
- **Stats order (OR-61):** new entries go in the Heartsong blocks (`HEARTSONG PASSIVES`, `HEARTSONG STATUS`, …) at the
  level the player receives them; `sort_stats` keeps the `.stats` copy in the same order.
- **Old entries (OR-62):** the 4.0-only entries this build replaces are deleted, not kept (`_5`/`_9` bands and Deeper
  Feelings, the `Created` helper id) — none shipped in 3.1.0.28.
- **Two copies and a backup (OR-12):** `.txt` + `.stats`, `.lsx` + `.tbl`; back up to `94_Safety_Backups/ARC-0046_<date>/`
  first; count entries before and after every write; no repeated field, no bad enum, lines < 4096 (`check_enums`).
- **Goals:** CRLF, ASCII, the house standard of `57.05/OSIRIS.md` §13 (`check_osiris.pl`); the Owner compiles the
  Story after every goal change (told each time).
- Ids exactly as `DESIGN.md` §13.3 (approved by R84). No vanilla collision (checked 2026-12-15, `32.04`).

## The apply chain (every stage that writes the game)

1. `sync_data.sh` (captures any Toolkit edit) · 2. backup · 3. `ARC17_STAGE=5 perl gen_emotion_alchemy.pl` →
`stats_add 10_engine.patch --apply` (with its `@remove` lines) · 4. `gen_upcast_variants --apply`, regenerate,
`stats_add 20_upcast_targets.patch --apply` · 5. level maps (`35_levelmap_apply.pl` pattern) · 6. `sort_stats --apply` ·
7. `check_cards`, `check_enums`, `stats_add --selftest`, entry counts · 8. goals copied (CRLF) · 9. stage scripts in
`55/_wip/Heartsong/arc0046/` · 10. `sync_data.sh` · 11. `dump_progression.pl` and `dossier_texts.pl` against the
design · 12. commit + push.

## Stages

| Stage | What | Features | Writes the game? | Gate |
|---|---|---|---|---|
| **0** | Generator, progress generator, progression script and goals: tests first (RED → GREEN), outputs in `55/_wip/Heartsong/arc0046/` | 1–9 | No | `t/gen_emotion_alchemy.t` and `t/gen_awakening_progress.t` green; `t_progression_arc0046.t` green on a scratch copy; dry runs clean |
| **1** | Stats, level maps, loca | 1–5 | Yes — `[fechado] ARC-0046` | counts as planned, `check_cards` / `check_enums` OK |
| **2** | Lists and progression | 6 | Yes — `[fechado] ARC-0046` | `dump_progression.pl` equals `DESIGN.md` §10 |
| **3** | Osiris goals | 7 | Yes — `[fechado] ARC-0046`; the Owner compiles the Story | Story compiles with 0 errors; `check_osiris` OK |
| **4** | The Owner plays `QA_ARC-0046` level by level; fixes per OR-1 | — | Only fixes (OR-11) | every test pass or skipped |
| **5** | Close: `25` keys moved, `05.02` synced, catalogs, `/propagar` | 9 | No | `check_propagation` OK; DoD |

## Review focus

1. **The band move (feature 1)** must leave no reference to a deleted `_5` / `_9` entry: `HEARTSONG_OVERLOAD_FULL`'s
   functors, the Overload goal's `DB_ARCANA_Heartsong_RiderBand` rows, the progression rows of Deeper Feelings.
2. **The level maps** change thresholds only (1 / 4 / 8): same names, same UUIDs, so every `LevelMapValue(...)` keeps
   working.
3. **The UI passives (feature 3)** carry no Boosts, no functors, no conditions — nothing reads them (R81).
4. **The Awakening (feature 4)** keeps the goal rows' passives and statuses (`DB_ARCANA_AspectTier`), only the goal
   numbers change; the named statuses are text-only (the tier effects stay where they work today).
5. **The refund split (feature 7)** must refund exactly as today: same event, same guard status, once per turn; the
   reaction table moves with it and the Overload goal reads it.

---

## Item index — implement top to bottom

Order (OR-5): dependencies first, then feature by feature, each complete in one place; what each level grants appears
once, in feature 6.

| # | Feature | Entries | Where | Depends on | Stage |
|---|---|---|---|---|---|
| 1 | Growth at 4 and 8 (R62, R67, R83) | level maps ×5 · `HEARTSONG_OVERLOADED_MIND_1/_4/_8` · `HEARTSONG_RIDER_TECH_1/_4/_8` · `HEARTSONG_OVERLOAD_FULL` · `Arcana_Passive_DeeperFeelings_4/_8` | `LevelMapValues.lsx`, `Status_BOOST`, `Passive` | — | 1 |
| 2 | Emotional Contagion's text (R35) | `Target_Arcana_Drawn_Spell_EmotionalContagion` (+ `_4`–`_6`) · `HEARTSONG_CONTAGION` | loca | — | 1 |
| 3 | The UI passives (R72, R81, R83) | `Arcana_Passive_WeaveSurge_2/_3/_5` · `Arcana_Passive_EmotionalOverload_5/_9` | `Passive` | — | 1 |
| 4 | The Awakening, §7.1 model (R75, R79, R80) | `RESONANCE` · `HARMONY` · `THE_GOLDEN_EWER` · `ASPECT_AWAKENED_TEMPERANCE`, `_I/_II/_III` · `ASPECT_PROGRESS_TEMPERANCE*` · `Arcana_Passive_Aspect_Temperance_Awakening`, `_I/_II/_III` | `Status_BOOST`, `Passive`, loca | — | 1 |
| 5 | Ready: Compassion's helper (R77) | `Target_Arcana_Inner_Spell_CompassionTrust` (new) · `Interrupt_Arcana_Inner_Reaction_Compassion` · delete `Target_Arcana_Created_Spell_CompassionTrust` | `Spell_Target`, `Interrupt`, `ARCANA_CardFamilies` | — | 1 |
| 6 | Lists and progression (R83) | levels 2, 3, 4, 5, 8, 9, 10 | `Progressions.lsx`, `SpellLists.lsx` (+ `.tbl`) | 1, 3 | 2 |
| 7 | Osiris (R76, R79, OR-16) | `ARCANA_Heartsong_EmotionalAlchemy` (new) · `ARCANA_Heartsong_Overload` · `ARCANA_Aspect_Temperance` · `ARCANA_Aspect_Common` rows · headers of `_Grudge`, `_SharedHeart` | `Story/RawFiles/Goals` | 1, 4 | 3 |
| 8 | Loca | every string of features 1–5 | `english.xml` (generator `@loca`) | 1–5 | 1 |
| 9 | Close | `25` keys, `05.02`, catalogs | project | all | 5 |

---

## 1 · Growth at 4 and 8

**Level maps** — `Public/<mod>/Levelmaps/LevelMapValues.lsx` (+ the Toolkit twin). Same names and UUIDs; only the
level thresholds move. Generator: `catharsis_levelmap()` and `dice_levelmaps()` read the `*_arc0046` keys at stage 5.

| Series | UUID | Levels 1–3 / 4–7 / 8–20 | 25 key |
|---|---|---|---|
| `Heartsong_Die4` | `e7480976-ff78-4826-9576-e31f2ee9e7e0` | 1d4 / 1d6 / 1d8 | `STA_Heartsong_Feelings#hope_bonus_arc0046` |
| `Heartsong_Die4Neg` | `259ccc06-9888-4067-ae84-429e4cea474e` | -1d4 / -1d6 / -1d8 | same, negative |
| `Heartsong_Die6` | `c80921ce-0450-4e6f-a496-2f69e637a3de` | 1d6 / 1d8 / 1d10 | `STA_Heartsong_Feelings#remorse_damage_arc0046` |
| `Heartsong_Die6Neg` | `f547421b-e27b-4f6c-b969-e2861132421b` | -1d6 / -1d8 / -1d10 | same, negative |
| `Catharsis_Damage` | `11006542-a7b5-4599-938a-2840982c4bb1` | 2d8 / 3d8 / 4d8 | `STA_Heartsong_Catharsis#damage_arc0046` |

The other dice keys of `STA_Heartsong_Feelings` / `_States` (`aggressiveness`, `delight`, `pessimism`, `morbidness`,
`despair`, `apprehensive`) share these two maps (`grow()`); their `*_arc0046` keys must agree (stage 0 test).

**The *Overloaded* bands** — `Status_BOOST.txt`, generated in `build_statuses` (`at(2)` block) from
`FEAT_Heartsong_Overload#overloaded_save_penalty_arc0046` and `#overloaded_tick_arc0046` at stage 5:

| Entry | Change |
|---|---|
| `HEARTSONG_OVERLOADED_MIND_1`, **`_4`**, **`_8`** | `RollBonus(SavingThrow,-1/-2/-3,Intelligence/Wisdom/Charisma)`; `_4`, `_8` new; `_5`, `_9` deleted (`@remove`) |
| `HEARTSONG_RIDER_TECH_1`, **`_4`**, **`_8`** | `OnApplyFunctors DealDamage(1d4/2d4/3d4,Psychic,Magical)`; `_4`, `_8` new; `_5`, `_9` deleted |
| `HEARTSONG_OVERLOAD_FULL` | `TickFunctors` and `OnApplyFunctors` bands `IF(not ClassLevelHigherOrEqualThan(4,…))` · `IF(… 4 … and not … 8 …)` · `IF(… 8 …)`; `OnRemoveFunctors` removes `_1`, `_4`, `_8`; text N13 ("growing at levels 4 and 8") |

Anchor: the bands are today's entries (51, `Status_BOOST.txt`) with new thresholds; `band_if()` already writes the
conditions from any `by_level` table.

**Deeper Feelings** — `Passive.txt`, `build_passives` (`at(4)` block): stage 5 writes `Arcana_Passive_DeeperFeelings_4`
and `_8` (same fields as today's `_5`: `Spell_Enchantment_Bless`, `Highlighted`, text N12) and removes `_5`, `_9`.

## 2 · Emotional Contagion's text

Loca only (N14): the spell's description and `HEARTSONG_CONTAGION`'s say *every ally of it within [1]* /
*every ally within [1]*. Generator: `build_contagion`. No field changes; the move to level 10 is in feature 6.

## 3 · The UI passives

`Passive.txt`, Heartsong passives block, at the level each arrives. Generator: a new `ui_passives()` in
`build_passives` at stage 5. Fields: `DisplayName`, `Description` (N7–N11), `Icon`, `Properties "Highlighted"` —
**nothing else** (no `Boosts`, no `StatsFunctors`, no `Conditions`). `DescriptionParams` only on N11.

| Entry | Level | Icon (the thing it announces) | DescriptionParams |
|---|---|---|---|
| `Arcana_Passive_WeaveSurge_2` | 2 | `Spell_Transmutation_Longstrider` (Anticipation) | — |
| `Arcana_Passive_WeaveSurge_3` | 3 | `Spell_Enchantment_Enthrall` (Surprise) | — |
| `Arcana_Passive_WeaveSurge_5` | 5 | `Spell_Conjuration_StinkingCloud` (Disgust) | — |
| `Arcana_Passive_EmotionalOverload_5` | 5 | `Spell_IntellectDevourer_SynapticDischarge` (Emotional Overload) | — |
| `Arcana_Passive_EmotionalOverload_9` | 9 | `Spell_IntellectDevourer_SynapticDischarge` | `Distance(9)` from `SPL_Heartsong_EmotionalOverload#rank3_radius_next` |

Anchor: a `Highlighted` passive with only texts and an icon is the pattern of today's `Arcana_Passive_DeeperFeelings_5`
(51, `Passive.txt`). The icons are borrowed from the cards they announce (`42.04/Heartsong.md`).

## 4 · The Awakening, §7.1 model

Reference entries in the game: the Windborn's `THE_FIRST_STEP`, `ASPECT_AWAKENED_FOOL`, `_II`, `ASPECT_PROGRESS_FOOL_I`,
`Arcana_Passive_Aspect_Fool_I`, `_Awakening` (51); the standard `_SUBCLASS_STANDARD.md` §7.1. Generator: `build_aspect`
at stage 5; `gen_awakening_progress.pl` gets `TEMPERANCE => { …, model => 1 }` like `STRENGTH` (the Lionheart). That generator has no stage switch: its Temperance texts change at once in the repo and reach the game with stage 1, never before (they open the named statuses stage 1 adds).

| Entry | Stage-5 fields |
|---|---|
| `RESONANCE`, `HARMONY`, `THE_GOLDEN_EWER` (new) | `StatusType BOOST`; DisplayName/Description N2/N3/N4 (`THE_GOLDEN_EWER` with `DescriptionParams` the dance turns); no icon; `StackId` = own id; `StatusPropertyFlags DisableOverhead;DisableCombatlog;DisablePortraitIndicator`. **Text only:** the tier effects stay where they work today (Catharsis dice, `HEARTSONG_TIER2`, `HEARTSONG_SURGE_FREE`, the Osiris fill) |
| `ASPECT_AWAKENED_TEMPERANCE` | `Icon Action_Mag_SpellSlotRestoration`; rest unchanged (`UnlockSpell(Shout_Arcana_Created_Spell_Aspect_TwoCups)`) |
| `ASPECT_AWAKENED_TEMPERANCE_I/_II/_III` | `Icon Action_Mag_SpellSlotRestoration_1/_2/_3`; `Passives` `…_I;` · `…_I;…_II;` · `…_I;…_II;…_III;`; Description cumulative with plain tier labels, *Resonance: … Harmony: … The Golden Ewer: …* (N5; the Windborn's form, no LSTags) |
| `ASPECT_PROGRESS_TEMPERANCE`, `_I/_II/_III` | `Icon Action_Mag_SpellSlotRestoration`; name *Awakening Progress*; texts open the next tier's status (N6) — from `gen_awakening_progress.pl` (model) |
| `Arcana_Passive_Aspect_Temperance_I/_II/_III` | `Icon Action_Mag_SpellSlotRestoration_1/_2/_3`; `IsHidden`; Tier III name *The Golden Ewer* (N4) |
| `Arcana_Passive_Aspect_Temperance_Awakening` | `Icon Action_Mag_SpellSlotRestoration`; `Highlighted`; text N1: LSTags `Type="Status"` to the three named statuses, `Type="Spell"` to The Two Cups, last line to `ASPECT_PROGRESS_TEMPERANCE`; goals read from `aspect_goal()` (`goal_tier*_arc0046` at stage 5) |

Every other icon of the Heartsong's Awakening family that is `Spell_Enchantment_CalmEmotions` today (`HEARTSONG_SURGE_FREE`,
`HEARTSONG_TWO_CUPS_CATHARSIS`, The Two Cups) **stays** — they are not Awakening statuses of §7.1.

## 5 · Ready: Compassion's helper

| Entry | Change |
|---|---|
| `Target_Arcana_Inner_Spell_CompassionTrust` (new, `Spell_Target.txt`) | today's `Target_Arcana_Created_Spell_CompassionTrust`, same fields, new id (`$KIND_TRUST` in the generator, OR-59 origin *Inner*: never a card the player holds) |
| `Interrupt_Arcana_Inner_Reaction_Compassion` | its `Properties` (`UseSpell(OBSERVER_TARGET,Target_Arcana_Inner_Spell_CompassionTrust,true,true,true);…`) casts the new id |
| `Target_Arcana_Created_Spell_CompassionTrust` | deleted (`@remove`) |
| `ARCANA_CardFamilies.txt` | the old helper's row goes when `gen_upcast_variants.pl` regenerates the file; an Inner spell gets no family row (it is never a card) |

Anchor: the generator's rename table (line ~321) and `build_compassion`.

## 6 · Lists and progression

Script `55/_wip/Heartsong/arc0046/64_progression_arc0046.pl` (pattern: `55/_wip/Resonant/64_progression_arc0017.pl`):
game LSX and Toolkit TBL together, idempotent, stops at a missing anchor, `--apply` only in stage 2; test
`t_progression_arc0046.t` on a scratch copy. The Heartsong's nodes exist at every level (`dump_progression.pl`), so only
attributes change.

| Level | Passives (`PassivesAdded`) | Spell list | Change |
|---|---|---|---|
| 2 | `Arcana_Passive_WeaveSurge_2` | Heartsong Level 2 (Temper) | + passive |
| 3 | + `Arcana_Passive_WeaveSurge_3` | — | + passive |
| 4 | `Arcana_Passive_DeeperFeelings_4` | — | + passive |
| 5 | `Arcana_Passive_WeaveSurge_5;Arcana_Passive_EmotionalOverload_5` | — | `DeeperFeelings_5` out, two in |
| 8 | `Arcana_Passive_DeeperFeelings_8` | — | + passive |
| 9 | `Arcana_Passive_MixedFeelings;Arcana_Passive_EmotionalOverload_9` | **none** | `DeeperFeelings_9` out, `EmotionalOverload_9` in; the list *Heartsong Level 9* leaves the progression and is deleted (it held only Emotional Contagion) |
| 10 | — | Heartsong Level 10: `Target_Arcana_Drawn_Spell_EmotionalContagion;Shout_Arcana_Drawn_Reaction_Compassion` | + Contagion |

Levels 1, 6, 7, 11, 12 unchanged. After stage 2, `dump_progression.pl` must print `DESIGN.md` §10 row for row.

## 7 · Osiris

Generated by `gen_emotion_alchemy.pl` (`overload_goal`, `temperance_goal`, `common_rows`, a new
`emotional_alchemy_goal`), copied CRLF into `Mods/<mod>/Story/RawFiles/Goals/`.

| Goal | Change |
|---|---|
| **`ARCANA_Heartsong_EmotionalAlchemy`** (new) | Header (OR-16): what it runs (the refund, R16), its table `DB_ARCANA_Heartsong_Reaction(Status)` (moved here, rebuilt by `PROC_ARCANA_Heartsong_EmotionalAlchemy_Init` on a new game and every load), reads nothing. Region *Refund*: today's rule, word for word (`StatusApplied` + `DB_ARCANA_Heartsong_Reaction` + `HasPassive(…EmotionalAlchemy…)` → `HEARTSONG_REFUND_TECH`) |
| `ARCANA_Heartsong_Overload` | Refund region and the reaction table removed (the count never read the table: it reads nothing from the new goal); the header says the meter settles to half after a fight (R53); `DB_ARCANA_Heartsong_RiderBand` rows from the 1 / 4 / 8 bands (feature 1) |
| `ARCANA_Aspect_Temperance` | Header goals "3 / 5 / 8"; Tier III called *The Golden Ewer*; logic unchanged |
| `ARCANA_Aspect_Common` | `DB_ARCANA_AspectTier("TEMPERANCE", 2, …, 5)` and `(…, 3, …, 8)` — the generator's `common_rows`, applied by the `54_stage4_apply.pl` pattern; the countdown block from `gen_awakening_progress.pl` |
| `ARCANA_Heartsong_Grudge`, `ARCANA_Heartsong_SharedHeart` | No change: both pass `check_osiris` (OR-16 headers) as they are (checked in stage 0) |

Event order (OR-16): the refund and the Overload count both answer `StatusApplied`; they are independent (neither
reads what the other writes), so alphabetical order does not matter.

## 8 · Loca

Every string of features 1–5 through the generator's `@loca` (N1–N14 of `32.04/ARC-0046_Heartsong.md`), English only;
handles kept where the entry keeps its id (texts change in place), new handles for new entries. The other 15 languages
keep the old strings until the localization round (ARC-0013).

## 9 · Close

- `25`: each `*_arc0046` key becomes the `values:` key it replaces; the ARC-0017 `*_next` keys of `pending_build` move
  into `values:` (they are the game since 2026-10-16); `pending_build` and `retires` emptied. The generator reads the
  new names in the same commit, `t/gen_emotion_alchemy.t` green, and the stage switch is collapsed (the game = the
  last stage).
- `05.02/Heartsong.md` resynced, `05.00` row, `05.03`/`05.04` catalogs regenerated, `/propagar`, patch-notes line (`76.04`).

---

## Stage 0 — what it found (2026-12-15)

- Stages 0 and 4 of the generator write byte for byte what they wrote before ARC-0046 (compared against the last commit).
- Stage 5: 128 entries (120 + 5 UI passives + 3 named statuses), 7 removals; `stats_add` dry run clean; the three goals pass
  `check_osiris`; the progression script's dry run on the game lists exactly the changes of feature 6.
- The Awakening passive's last line opens the progress status, as every §7.1 Aspect: *The Awakening Progress status shows how
  much is left to the next tier* (N1 said *The Awakening status*; the model's line wins, `32.04` noted).

## Stage 1 — what it found (2026-12-15)

- Applied: `10_engine.patch` (Passive +5, Status_BOOST +3, Spell_Target same count with the Compassion helper renamed; 7
  removals; 24 strings), the Temperance part of the progress patch (`15_awakening_progress_temperance.patch`: the other
  Aspects' progress texts also differ from `gen_awakening_progress.pl` and were left as they are), the five level maps
  (levels 4 and 8 only, both sides). Counts match on `.txt` and `.stats`; field by field, every changed entry comes from
  the two patches and the other subclasses only moved.
- **The game had four Toolkit edits the generator did not know** (the Owner's commit `1c6a4522`); the first apply wrote
  over them, the second put them back: the Weave Surge container's `SpellAnimation`, no `MemoryCost` on the eight
  emotions, the container and Emotional Contagion, no `ARCANA_IS_SPELL` on Emotional Overload (the Owner's 2026-12-10
  ruling: only the Veilwalker detonates the Seed) and no `StackType` on Feeling: Awe. The generator now writes all four
  at stage 5 (tests first; stages 0 and 4 unchanged). Awe not stacking became R85 (Owner, 2026-12-15).
- `20_upcast_targets.patch`: every value was already in the game, nothing applied. `gen_upcast_variants --apply` was not
  run: it would also add variants for other subclasses (Which One 4–6, Mirrored Self/Spell 5) and drop the Card Families
  row of the old Compassion helper; that row goes with stage 3 (goals), the other variants to their own subclass.
- `sort_stats.pl` stopped on *The Great Star* (no Aspect for it): `TheGreatStar` added to the Starchild's pattern. It also
  writes `</stat_object></stat_objects>` on one line; the line break was put back in the files it touched.
- `stats_add --selftest`: 1 difference, `PALERIDER_UNDYING_DOWNED` (animation labels), in a file stage 1 did not touch.

## Stage 2 — what it found (2026-12-15)

- `64_progression_arc0046.pl --apply` wrote exactly its dry run (LSX and TBL together; a second run: *nothing to change*);
  backup in `94_Safety_Backups/ARC-0046_2026-12-15_stage2`. `dump_progression.pl` equals `DESIGN.md` §10, levels 1–12.
- `sort_stats` moved Deeper Feelings 4/8 and the UI passives into the HEARTSONG block (order only, field by field the
  same). *Resonance*, *Harmony* and *The Golden Ewer* stay orphans in the ARCANA status section: nothing in the Stats
  reaches them (tooltip holders; see stage 3), as the Windborn's named statuses.
- Until stage 3 the goals still name the retired ids (`HEARTSONG_RIDER_TECH_5/_9` in the Overload goal, the old
  Compassion helper in Card Families): the riders from level 4 do not work until then.

## Stage 3 — what it found (2026-12-15)

- Before copying, each game goal was compared with the generator's stage-4 output: identical (no Owner edit to carry, unlike
  stage 1); the IsWeaveSurge block of `ArcanaHelpers.khn` and Shared Heart do not change at stage 5.
- Applied (CRLF; backup in `94_Safety_Backups/ARC-0046_2026-12-15_stage3`): `ARCANA_Heartsong_Overload` (bands 1/4/8,
  no refund, no reaction table), the new `ARCANA_Heartsong_EmotionalAlchemy` (table + refund), `ARCANA_Aspect_Temperance`
  (header 3 / 5 / 8, Tier III named), `ARCANA_Aspect_Common` (Temperance tiers II and III: 6 → 5, 15 → 8; the countdown
  block already matches `gen_awakening_progress.pl`), `ARCANA_CardFamilies` (the old Compassion helper's row out).
- `check_osiris`: 54 goals, 0 errors, 0 warnings. No goal or helper names a retired id; the reaction table and the refund
  live only in the new goal.
- Correction to stage 2: *Resonance*, *Harmony* and *The Golden Ewer* are tooltip holders (the LSTags of the Awakening
  texts), as the Windborn's named statuses: nothing applies them, and none is expected to.
- Waiting: the Owner compiles the Story (0 errors), then plays `QA_ARC-0046`.

## Stage 4 — the Owner's playtest of 2026-12-17 (R86–R89)

The playtest found two bugs and asked for tags and a status; the osirislog of the session showed the causes.

| Report | Cause | Fix |
|---|---|---|
| Overloaded, but Emotional Overload not clickable on the wolf; no status said what Overloaded does or how long | `HEARTSONG_OVERLOAD_FULL` applied for level × 6 s at the end of the Heartsong's own turn, removed at their next turn start: level 1 never had a turn with it, and the spell requires it | **R86**: level + 1 turns (`IntegerSum` before the seconds in the Overload goal); the tooltip says it lasts a number of turns equal to the level |
| Joy gives no Advantage to the ally's attack | An aura never reaches its bearer, even with `Self()`: `HEARTSONG_JOY_CONTAGION` reached only the Heartsong standing nearby (three times), never the Joyful ally | **R87**: `EMOTION_JOY` applies the contagion to itself in `OnApplyFunctors`; the aura stays for its allies |
| LSTags on Mental Fatigue, Overloaded, Weave Surge, mood; a status explaining mood, reaction, feeling and emotion; tag what is missing in the whole subclass | — | **R89**: four glossary statuses `HEARTSONG_TERM_*` (tooltip holders, texts built from the wheel tables); `loca()` tags the first mention of each term in every description; `gen_awakening_progress.pl` tags "Reactions" in the Awakening Progress texts |

**R88** — the Owner's Toolkit edits made since stage 3 (Overload `IsSpell`, slot 5 area 3 m and no single target on
`_5`/`_6`, Weave Surge targets 2/2/3/3/4, Heartstring a bonus action) are now written by the generator at stage 5, and the
level 9 UI passive announces the slot 5 variant's 3 m.

**Checked before the apply (2026-12-17):** generator tests 424/424, `t/gen_awakening_progress.t` 48/48 (test 1 updated to
the Temperance goals 3 / 5 / 8 of N1); stages 0–4 byte-identical to their snapshot. `sync_data` brought 51 level with the
game, then the three patches (`10_engine`, `15_awakening_progress_temperance`, `20_upcast_targets`) were applied to a
scratch copy of 51 (`BG3_DATA`): +4 entries (the glossary), 41 changed fields (40 descriptions whose loca versions move
with the tags, Joy's `OnApplyFunctors`), none of the Owner's edits reverted; loca 40 changed, 8 new, 0 lost, and every
changed string differs only by tags except Overloaded's new sentence; `--selftest` adds no difference (the one left is
Pale Rider's, already in the game); no line of 4096+ characters; `check_castable` OK. `check_osiris`: 54 goals OK, and
`--compare` shows only R86 in `ARCANA_Heartsong_Overload`. `check_enums` and `check_cards` read the game itself, so they
run in the apply.

**The apply** (`[fechado] ARC-0046`): the usual chain with the three patches and the Overload goal; the Owner compiles
the Story, then replays the failed tests and the new R86–R89 ones of `QA_ARC-0046`.

**Applied 2026-12-17** (`[fechado] ARC-0046`; backup in `94_Safety_Backups/ARC-0046_2026-12-17_playtest`): the dry run and
the apply printed the same as the scratch run; `sort_stats` put the glossary in the Heartsong block (its lost line break
before `</stat_objects>` restored from the backup); the game equals the scratch result field by field, but for the level 9
passive's `Distance(3)` (fixed after that run); loca identical. `check_enums`, `check_cards`, `check_castable` OK;
`--selftest` 1625 equal, 1 different (Pale Rider's, already there). `ARCANA_Heartsong_Overload` copied (CRLF): 54 goals OK,
`--compare` only R86. 32.01 regenerated from the game. Waiting: the Owner compiles the Story and replays.

## Acceptance criteria

- [x] Stage 0: generator, progress generator, progression script and goals written test-first; all tests green; patches in `55/_wip/Heartsong/arc0046/`
- [x] Stage 1 applied (`[fechado] ARC-0046`): Stats, level maps, loca; counts as planned; `check_cards`, `check_enums`, `stats_add --selftest` OK
- [x] Stage 2 applied: `dump_progression.pl` equals `DESIGN.md` §10
- [ ] Stage 3 applied: Story compiled by the Owner with 0 errors; `check_osiris` OK
- [x] Playtest fixes R86–R89 applied (`[fechado] ARC-0046`, 2026-12-17); [ ] the Owner compiles the Story and replays their tests
- [ ] `QA_ARC-0046` played levels 1–12: every test pass or skipped; each fail fixed or decided (OR-1)
- [ ] Close: `25` without `pending_build`; `05.02` synced; `check_propagation` OK
