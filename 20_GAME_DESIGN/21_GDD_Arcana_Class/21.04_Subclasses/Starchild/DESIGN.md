---
id: 21.04/Starchild/DESIGN
owner: Lead Class Designer
state: built and done — ARC-0025 (DoD 2026-12-15, `QA_ARC-0025` 89 / 89); Design gate and Narrative gate passed (SC45); standard v2.1 (SC0–SC53); sizes in 25
reviewed: 2026-10-16 ARC-0023 — written from DECISIONS.md (SC0–SC32) and REFINE_Starchild.md; 2026-10-17 ARC-0025 — R1–R4 sizes (SC33–SC36); 2026-12-09 ARC-0038 — subclass names checked, no change; 2026-12-09 ARC-0025 — standards pass (SC37–SC42): level map v2 (Outpouring ranks at 4 and 8), tier names, Undying Hope's deepest mark, Dawnbringer the capstone at 11, the Great Star's technique, action types; rewritten in the Lionheart's layout with Osiris goals per feature and ids in taxonomy v2; 2026-12-09 ARC-0025 — SC43: Flare a level-5 card at 10; 2026-12-09 ARC-0025 — SC44: Tether and Dawnbringer Actions (they pair with Outpouring, a bonus action); 2026-12-09 ARC-0025 — SC45: Design and Narrative gates passed, ids approved; 2026-12-15 ARC-0025 — DoD: the playtest decisions SC48–SC53 (marks in play, card fixes, rules in the Story, rounds 6–7, the Owner's tuning, the cooldowns back)
---

# The Starchild — XVII · The Star · Aspect of Hope

> Design document for the Arcana's subclass **The Starchild**. It describes everything the subclass is and does:
> identity, the Hymns, Dusk and Nightfall, every card and passive, the Aspect Awakening, the progression, the edge
> cases and the technical pattern that builds it.
>
> Designed through the process in `21.04_Subclasses/_SUBCLASS_STANDARD.md` (tickets ARC-0023 and ARC-0025; decisions
> SC0–SC53 in `DECISIONS.md`; the card review in `REFINE_Starchild.md`). Every gameplay effect lives in Stats, Osiris
> and Khonsu, so the subclass runs in **both editions** (PC with the deck, console without Script Extender).
>
> **Numbers live in `25_Master_Data`** (ADR-0005). Where a value is needed this document says *(25)*; every size is
> set there (SC33–SC36, arithmetic in `22.05/Starchild.md`). Thresholds, action types, level placement and rules are
> design.

---

## 1. The subclass in one page

The Starchild is the Arcana who **heals** — high, focused healing first, support second (SC0). Each dawn she sings a
**Hymn** to one light — the **Stars**, the **Sun** or the **Moon** — and that light shapes everything she does that
day: the Stars heal one ally hard, the Sun's healing spills over the party, the Moon's comes in a tide.

When an ally drops below half their hit points, **Dusk** falls on them; below a quarter, **Nightfall**. Her next heal
on that ally **answers** the mark and is stronger for it — answering Nightfall brings the **Dawn**, her greatest heal.
Wait too long and the ally falls, and a fallen ally carries no mark.

Her question every turn is the axis **Timing**: *when do I heal, and whom?* (SC7). Hope shines brightest in the
darkest hour.

**Fantasy:** *"A healer whose magic is starlight given purpose."*
**Role:** healer and support; exploration utility out of combat.

---

## 2. Identity

### 2.1 The card — XVII · The Star

Hope and healing after disaster; the light that guides. A figure pours water from two jugs, onto the land and into
the pool, under one great star and seven small ones. In the tarot sequence **The Star (XVII)** is followed by
**The Moon (XVIII)** and **The Sun (XIX)** — the three lights of her Hymns. *To cite to Waite (1910) for DM-S7.*

| Reading / image | Becomes |
|---|---|
| Hope after disaster | Dusk → Nightfall → Dawn; the Awakening wakes only when the party is in danger (SC17) |
| The figure pouring her jugs | **Outpouring**, the signature heal; the ultimate **Elpis' Jar** |
| The great star | **The Great Star**, the Aspect card |
| The light that guides | **Guiding Light** (Polaris) |
| Star, Moon, Sun in sequence | the three **Hymns** |
| The night sky, dusk to day | the tiers **First Star**, **Starfall**, **Eclipse** (SC38) |

### 2.2 The Aspect — Hope

Playing the mechanic *is* hope: catching an ally in their darkest hour and bringing the dawn. The rule rewards the
moment things look worst, and its cost — waiting — is the tension of a healer.

### 2.3 Mystra and the Weave

*"Mystra wove the Starchild from the light that remains after disaster, a thread of hope that never stops shining."*
(`31.01` §5). Weave in the mechanic: **Tether** pulls an ally by a thread of the Weave.

### 2.4 References

| Source | Lends |
|---|---|
| **Soraka** (League of Legends) | a healer who pays with her own life (Outpouring's HP cost), a global wish (the ultimate). Her ability names are not used (SC15) |
| **Hesiod**, *Works and Days* | **Elpis**, Hope left in the jar → Elpis' Jar |
| **Hesiod**, *Theogony* | **Hesperus**, the evening star, and **Eosphorus**, the dawn-bringer → Hesperus, Dawnbringer, Daystar |
| **Orphic Hymns** to the Stars, to Helios, to Selene | the three **Hymns** (to verify for DM-S7) |
| Real sky | the first star at dusk, falling stars, eclipse (the stars come out by day), sun dog, moon ring, blue and golden hour, nova → tier and card names |

### 2.5 Identity Sheet

| Field | Answer |
|---|---|
| Archetype | A celestial healer who sings to the sky each dawn |
| Specialist or versatile | Specialist: healer; support and exploration utility around it |
| Play style | Reads the party's hit points; chooses whom to answer and when to wait |
| Combat style | Back line, 9–18 m; bonus-action heal every turn; turn 1 sings (if Unsung) or strikes with Comet |
| Strengths | The strongest healing of the class; revival; cleansing; defence for the wounded; exploration skills |
| Weaknesses | Low damage; needs allies in danger to awaken; a fallen ally loses the mark; Fire-resistant days hurt the Sun |
| Colour, emoji, VFX | Blue `#79baf8` · 🌟 · Bless |
| Is not | an oracle (divination is the base class's), a damage caster, a frontliner |

---

## 3. Chassis

Unchanged from the game (`05.02/Starchild.md` §2): Intelligence spellcasting, Wisdom secondary; saves Wisdom and
Constitution; Light and Medium armour, Shields; simple weapons of the current list; skills *The Shaman*; Druid sound
set. The ability preset belongs to the class chassis (`10.06` row 12, SC42).

---

## 4. Dusk, Nightfall and Dawn

### 4.1 The core rule — *Dusk* (level 1)

| Ally's HP | Mark | From |
|---|---|---|
| above ½ | none | — |
| ½ or less, above ¼ | **Dusk** | level 1 |
| ¼ or less | **Nightfall** (replaces Dusk; one StackId) | level 4 (Outpouring II); before it, Dusk |
| 0 (Downed) | none | — |

- A mark appears on each **downward crossing** of a threshold. Rising above ¼ turns Nightfall into Dusk; rising above
  ½ removes it, whatever the healing source (SC10).
- A line counts as reached: exactly ½ is Dusk, exactly ¼ Nightfall (QA L1.6, 2026-12-13).
- **In and out of combat** (Owner, 2026-12-13): any Starchild in the party marks every ally, wherever they are, and
  a mark outlives the fight; it ends only by rising or Downed (a rest that heals lifts it by rising).
- **Her heal answers the mark** and leaves it: a heal on Dusk is stronger; on Nightfall it brings **Dawn** — the
  strongest heal and the Hymn's effect at its peak (SC8, SC10). The mark stays while the ally is still below its line,
  so every heal on a marked ally answers (Owner, 2026-12-13); only rising moves it (above ¼ Nightfall becomes Dusk,
  above ½ it lifts).
- **Downed clears the mark** (SC11). Raising a Downed ally is a plain heal; reviving the dead is Rekindle's job.
- **Only allies** carry marks until level 8. From level 8 (**Light in the Dark**, Outpouring III) she can fall into
  Dusk / Nightfall herself: her own mark is never answered by her heals, and while she carries it **the heals she gives
  are + her spellcasting modifier**, never added to a Dawn (SC12, SC36).

### 4.2 The first heal of the turn

The Awakening's Tier II condition and Tier III Eclipse ride only on **the first heal she casts on a single ally** each
turn (SC19). Area heals (Elpis' Jar, Flare), the Sun's spill and the Moon's tide pulses never count. Gate: the
empowered heal gives her a hidden status for 1 turn (`TickType StartTurn`), and the effect requires its absence.

### 4.3 Gears

| Creates marks | Changes the rule | Spends marks | Reads marks |
|---|---|---|---|
| damage · Undying Hope · Rekindle | Long Twilight · Dawnbringer · Light in the Dark | every heal · Hesperus · Cleansing Rain · Flare · Elpis' Jar · The Great Star | Halo · Tether · Guiding Light · Stillness · Comet · the Awakening |

### 4.4 Both sides of the field

Allies carry the marks and receive every heal. Enemies are struck by Comet and Flare, marked by Guiding Light, held by
Stillness, and receive the Tier II conditions through her allies' hits. No rule puts a harmful state on an ally.

### 4.5 Resolution order

1. Damage lands → the ally's HP is read: Undying Hope (Tier I, once per fight) catches a blow that would bring them to
   0 — they stay at 1 HP with the deepest mark she knows (Dusk at 3, Nightfall from 4; SC39); otherwise Downed clears
   any mark.
2. A downward crossing applies Dusk or Nightfall.
3. Her heal resolves: the mark's bonus → the Hymn's shape → the first-heal gate (Tier II condition / Eclipse) → the
   Awakening counts it (Dusk 1, Nightfall 2). The mark stays unless the healed HP rise past its line.
4. The healed HP never re-applies a mark (marks come only from downward crossings).

### 4.6 Edge cases

- A heal from someone else (potion, another healer) never answers a mark; it only moves the ally across thresholds.
- The Sun's spill and the Moon's tide pulses never answer a mark (SC42); only the main target and the area cards do.
- Long Twilight moves the Dusk threshold to ⅔ for allies in its area; Blue Hour also moves Nightfall to ⅓.
- Rekindle puts an ally straight into Nightfall; Undying Hope into the deepest mark she knows.
- Hesperus answers on the enemy's turn with its reaction; it counts for the Awakening.
- The Great Star's answer counts for the Awakening like her own heal.

### 4.7 Worked example (level 7, Hymn of the Sun, Tier II awake)

The Fighter takes a hit and drops to 20% — **Nightfall**. The Rogue is at 40% — **Dusk**. On her turn the Starchild
casts **Noonday Pour** (Outpouring, Sun) on the Fighter: Dawn, the strongest heal; a share spills to the Rogue (no
answer — a spill never answers a mark); the goblins next to the Fighter burn; it is her first heal of the turn, so the
Fighter's next hit sets **Burning** (Starfall). The Awakening counts 2. She keeps her action for Comet, or for
**Cleansing Rain** on the Rogue to answer the Dusk too (+1).

---

## 5. The Hymns

### 5.1 *Sing a Hymn* (level 1)

- **Sing a Hymn** (utility, once per long rest): she chooses **Hymn of the Stars**, **Hymn of the Sun** or **Hymn of
  the Moon** and gains its visible status until the next long rest (SC2, SC3).
- **Unsung:** after a long rest, until she sings — *"Your light flickers, dim and waiting. Sing a Hymn to choose your
  light."* While Unsung every card's children are locked; Sing a Hymn works in combat as a **bonus action** (SC5, SC23).

### 5.2 One light shapes every card

- **Every card is a container** with three children — Stars, Sun, Moon — locked by the Hymn sung; same icon, the
  container on a neutral base name, each child its own name (SC22, SC24, SC32).
- **The Stars sharpen, the Sun spreads, the Moon lingers** (SC21). On heals (SC6): **Stars — focused** (the largest
  heal on one ally); **Sun — radiant** (a share spills to allies nearby; the light burns enemies next to the target);
  **Moon — tidal** (part now, the rest at the start of the next 2 turns; whoever attacks the ally is chilled and
  slowed). The Sun's heal on its main target stays well below the Stars' (SC33); its total over the party may be higher.
- The three Hymns are equally viable, each winning its own fights (SC4): Stars a boss or focused damage, Sun spread
  damage and grouped enemies, Moon long fights and steady pressure on the tank.

---

## 6. Spells

All cards are containers (§5.2). The level is the card level (slot level); *gained* is the character level. Sizes *(25)*.

| Card (container) | Lvl · gained | Cost | Effect | Stars | Sun | Moon |
|---|---|---|---|---|---|---|
| **Comet** | 1 · 1 | Action | 18 m radiant spell attack; target slowed 1 turn; on a hit she gains **Afterglow** (regain HP each turn end; her next Outpouring costs no HP) for 2 turns | **Shooting Star** — more damage | **Sunspark** — radiant splash on enemies within 2 m | **Crescent Dart** — half movement for 2 turns |
| **Outpouring** (signature) | 1 · 1 | Bonus Action | 9 m heal on an ally; costs 10% of her max HP (at least 1) unless she has Afterglow; not castable at ≤ 11% HP, nor at 1 HP. One ally only. Ranks in §6.1 | **Lodestar Balm** — focused | **Noonday Pour** — radiant | **Rising Tide** — tidal |
| **Hesperus** | 1 · 2 | card-passive, Unique, Unravel | Until long rest or combat ends: when an ally within 18 m falls into Dusk or Nightfall, **reaction**: a small heal that answers the mark. 2 charges | **Evening Star** — bigger | **Last Ray** — also heals allies within 3 m a little | **Moonrise** — comes as a tide |
| **Cleansing Rain** | 2 · 3 | Action, short-rest cooldown, Unique | Remove one condition from an ally; on a marked ally answer the mark, remove every condition of the Solar Purge list and heal a little | **Starwater** — the heal bigger | **Sunshower** — allies within 3 m lose what the target lost: on a marked target the Solar Purge list, otherwise one condition | **Moondew** — the removed conditions can't return for 2 turns |
| **Rekindle** | 3 · 5 | Action, long-rest cooldown, Unique | Revive a dead ally at low HP **in Nightfall** | **Nova** — more HP | **Phoenix Light** — a burst heals allies within 3 m a little | **New Moon** — a tide for 2 turns |
| **Halo** | 2 · 6 | Bonus Action | 18 m, 3 turns, no Concentration: +AC to an ally, marked or not (SC51) | **Starshield** — +1 more | **Corona** — an enemy that ends its turn within 3 m of the ally is set Burning (SC51) | **Moon Ring** — 2 turns longer |
| **Guiding Light** | 3 · 6 | **Action** (SC42) | Mark an enemy for 3 turns, no Concentration; any ally who hits it regains a few HP (SC51) | **Polaris** — bigger | **Sun Dog** — jumps to the nearest enemy when it dies | **Moonpath** — 2 turns longer, the enemy is slowed |
| **Elpis' Jar** (ultimate) | 4 · 7 | Bonus Action, once per combat, Unique | Heals every ally within 18 m and **answers every mark at once** (Nightfall → Dawn, Dusk → strong, unmarked → plain) | **Wishing Star** — marked allies' heals bigger | **Midsummer** — radius larger | **Harvest Moon** — every ally healed keeps a tide |
| **Tether** | 4 · 9 | **Action** (SC44) | 18 m: pull an ally 9 m toward her, no opportunity attacks; a marked ally also ends Stunned / Restrained / Paralysed | **Starline** — the ally +AC until their turn | **Solar Wake** — enemies near the ally's start are set Burning | **Undertow** — those enemies are caught in the Undertow (half movement) |
| **Stillness** | 5 · 9 | Action | 18 m, 6 m zone for 1 turn: enemies inside Silenced; still inside at the end, Restrained; an enemy inside attacking a marked ally has Disadvantage | **Fixed Stars** — Restrain save harder | **High Noon** — every enemy still inside at the end is also set Burning (SC52) | **Midnight** — Silence 1 turn longer |
| **Long Twilight** | 5 · 10 | Action | Allies within 6 m for 3 turns: Dusk begins at ⅔ | **Blue Hour** — Nightfall begins at ⅓ | **Golden Hour** — radius larger | **Long Night** — longer |
| **Flare** | 5 · 10 | Action, once per combat (3 copies, SC52) | 18 m, 3 m radius, DEX save: Fire and Burning; allies in the area in Dusk / Nightfall are answered | **Supernova** — more damage on the centre target | **Solar Flare** — radius larger | **Moonburn** — Burning longer, the burnt caught in the Undertow |
| **Dawnbringer** (capstone) | 6 · 11 | **Action** (SC44), long-rest cooldown, Unique, no Concentration | For 3 turns, every heal she casts on an ally in Dusk answers as if it were Nightfall | **Daystar** — Dawn bigger | **Sunrise** — the Sun's spill wider | **Moonset** — longer |

### 6.1 *Outpouring* — the signature button in ranks (§6.4 of the standard)

| Rank | Level | Does |
|---|---|---|
| I | 1 | heals; answers Dusk |
| II | 4 | Nightfall exists; answers it with **Dawn** (the passive *Nightfall*) |
| III | 8 | her own Dusk / Nightfall empowers every heal she gives (the passive *Light in the Dark*) |

### 6.2 *Dawnbringer* — the capstone (level 11)

Long-rest cooldown, Unique, and it acts on the turn it is cast (§6.3 of the standard): it is an **Action**, so her bonus
action stays free for Outpouring — the same turn, Outpouring on an ally in Dusk answers as Nightfall: a Dawn (SC40, SC44).

### 6.3 Utilities (outside the PC deck)

| Utility | Lvl | Effect | Stars | Sun | Moon |
|---|---|---|---|---|---|
| **Sing a Hymn** | 1 | §5.1 | Hymn of the Stars | Hymn of the Sun | Hymn of the Moon |
| **Lantern** (cantrip) | 2 | She becomes the light until a long rest; **no effect in combat**; +1 to two skills for her and allies within 6 m (below Weaver Hand: Guide) | **Wayfinder** — medium light; Perception, Investigation | **Noonlight** — the largest bright light; Insight, Persuasion | **Moonshadow** — dim small light; Deception, Sleight of Hand |

### 6.4 *The Great Star* — the Aspect card (Tier I)

Created at Tier I, 0 Threads, once per combat; Stars only, no children (SC16). A star rises over the field for
**2 turns**: on each of her turns while it shines it **answers the marked ally with the lowest HP** with the Stars'
focused heal — Lodestar Balm at the slot level she has, no slot spent — whatever Hymn was sung. It acts by itself: her
action and bonus action stay free (SC41). The answer counts for the Awakening. It answers over time; the ultimate
answers at once.

---

## 7. Passives

| Passive | Lvl | Effect |
|---|---|---|
| ***Dusk*** | 1 | The core rule (§4.1): allies below ½ HP carry Dusk; her heals answer it |
| ***Nightfall*** (Outpouring rank II) | 4 | Below ¼ HP, Nightfall replaces Dusk; her heal answers it with Dawn |
| **17 - The Star: Awakening** | 3 | Teaches the goal (§8) |
| ***Light in the Dark*** (Outpouring rank III) | 8 | She can carry Dusk / Nightfall herself; while she does, her heals are + her spellcasting modifier (not added to a Dawn) |

### 7.1 Statuses

| Status | On | Visible | Notes |
|---|---|---|---|
| Hymn of the Stars / Sun / Moon | her | yes | until long rest; locks / unlocks children |
| Unsung | her | yes | until she sings |
| Dusk / Nightfall | ally (her from 8) | yes, on the portrait | one StackId; Osiris applies on downward crossings, in and out of combat; an answer leaves it (SC48) |
| Dawn | ally | yes | while her heal on them is a Dawn: on Nightfall, or on Dusk under Dawnbringer (SC48) |
| Afterglow | her | yes | from Comet |
| Dazzled | enemy | yes | `RollBonus(Attack,-1d4)` (vanilla Bane without the saves) |
| First-heal gate | her | hidden | 1 turn, `TickType StartTurn` |
| Tide (per card) | ally | yes | Moon's healing over 2 turns |
| Halo, Guiding Light, Long Twilight, Dawnbringer, The Great Star, Hesperus ready | as the card | yes | the card-passive rule for Hesperus |
| Lantern (three) | her | yes | until long rest; off in combat |
| First Star, Starfall, Eclipse | her | hidden (named tier statuses, §8) | describe the tiers |
| Awakened I / II / III, Awakening Progress | her | yes | `ASPECT_AWAKENED_STAR_*`, `ASPECT_PROGRESS_STAR` |

---

## 8. Aspect Awakening — 17 · The Star

### 8.1 The goal — marks answered

**Answering Dusk counts 1, Nightfall 2** (SC17) — her heals, Hesperus, Cleansing Rain, Flare, Elpis' Jar and The
Great Star. Cumulative within the fight; goals **3 / 5 / 8** *(25: `FEAT_Starchild_AspectAwakening`)*. The goal shows
as the ARC-0007 countdown (COUNT type) on the *Awakening Progress* status. Hope wakes only when the party is in
danger; letting allies sink to raise the count is braked by Downed clearing the mark (SC11).

| Tier | Level | Name | Source |
|---|---|---|---|
| I | 3 | **First Star** | the first star at dusk, the one you wish on (SC38) |
| II | 7 | **Starfall** | in deep night the stars fall |
| III | 12 | **Eclipse** | the stars come out by day |

### 8.2 Tier I — First Star: *Undying Hope*

Tier I creates the Aspect card ***The Great Star*** (§6.4) and gives **Undying Hope**: once per fight, the first ally
who would drop to 0 HP stays at **1 HP** with the deepest mark she knows — **Dusk** at level 3, **Nightfall** from
level 4 — so she can answer it (SC18, SC39). Vanilla Death Ward pattern.

### 8.3 Tier II — Starfall

The **first heal of the turn** (§4.2) passes the Hymn's condition to the healed ally's **next hit on an enemy within
2 turns** — a condition, never damage (SC18, SC34):

| Hymn | Condition | Turns |
|---|---|---|
| Stars | **Dazzled** — −1d4 to attack rolls | 1 |
| Moon | **half movement** | 2 |
| Sun | **Burning** (vanilla) | 2 |

From level 12, each lasts +1 turn. Fire resistance is the Sun's weakness and a reason for the daily choice.

### 8.4 Tier III — *Eclipse*

The first heal of the turn joins **all three** shapes (focused, radiant, tidal) and passes **all three** conditions
(Dazzled, half movement, Burning). In an eclipse the stars come out by day (SC16, SC19). The Great Star stays the
Stars' alone. No ability score bonus.

---

## 9. Progression

Level map v2 (SC37): every level 1–12 carries something. Outpouring is the signature button (§6.4 of the standard);
its ranks sit on the feat levels 4 and 8 — the exception to `_SUBCLASS_STANDARD.md` §6.3 the Windborn (WB16), the
Veilwalker (DV35) and the Lionheart (LH77) took: a rank upgrades what the player already uses.

| Level | What arrives | Headline | New concepts |
|---|---|---|---|
| **1** | ***Sing a Hymn*** (the three Hymns, Unsung) · ***Dusk*** · *Comet* · *Outpouring* rank I | "I sing to a light and answer the dusk" | ~6 |
| **2** | *Lantern* · *Hesperus* | "I become the light; I answer a fall on the enemy's turn" | 2 |
| **3** | **17 - The Star: Awakening** · Tier I ***First Star*** (*Undying Hope*) → Aspect card *The Great Star* · *Cleansing Rain* | "Hope awakens when the party is in danger" | 4 |
| **4** | ***Outpouring* rank II** — ***Nightfall*** and Dawn (+ feat) | "The night deepens, and I bring the dawn" | 2 |
| **5** | *Rekindle* | "The dead come back" | 1 |
| **6** | *Halo* · *Guiding Light* | "Shelter for the wounded; the wounded save themselves" | 2 |
| **7** | Tier II ***Starfall*** · *Elpis' Jar* (ultimate) | "Every fall answered at once" | 2 |
| **8** | ***Outpouring* rank III** — ***Light in the Dark*** (+ feat) | "I step into the dark myself" | 1 |
| **9** | *Tether* · *Stillness* | "Pull the fallen out; hold the field" | 2 |
| **10** | *Long Twilight* · *Flare* | "The dusk comes early; fire that answers the fallen" | 2 |
| **11** | ***Dawnbringer*** (capstone) | "The dawn comes early" | 1 |
| **12** | Tier III ***Eclipse*** · Starfall +1 turn | "Sun, moon and stars as one" | 1 + growth |
| 13–20 | Reserved, like the rest of the class | | |

**The journey:** introduce 1–3 (the Hymn, Dusk, hope awakens) · develop 4–7 (Nightfall and Dawn, the dead rekindled,
shelter, the jar) · **turn 8–9** (she steps into the dark herself; she pulls the fallen out) · conclude 10–12 (the
long dusk and the flare, the dawn, the eclipse).

---

## 10. How it plays

### 10.1 A turn

1. **Read the field:** who is in Dusk, who in Nightfall, who is about to fall?
2. **Answer or wait:** answer the Dusk now, or hold for Nightfall and Dawn — knowing a fallen ally loses the mark.
3. **The first heal** goes to the ally who will make it count (Starfall, Eclipse).
4. **The action:** Comet for Afterglow, Cleansing Rain on a second mark, or a card that holds the field.

### 10.2 A fight

- **Morning:** sing the Hymn for the day ahead (seek, talk or deceive with Lantern; the light for the fights).
- **Turn 1:** Comet for Afterglow; Outpouring if someone already bleeds. Unsung: Sing a Hymn as the bonus action.
- **Turns 2–3:** Outpouring every turn on the marked; Tether (action) pulls a cornered ally out and Outpouring (bonus action) heals them the same turn.
- **The dark turn:** Elpis' Jar answers every mark at once; The Great Star keeps answering for 2 turns while she acts.
- **Long fights:** Rekindle brings the dead back into Nightfall — her next heal is a Dawn.

### 10.3 Party

She keeps the front line standing: a tank under steady pressure (the Moon), a duelist under a boss's focus (the
Stars), a party caught in spread damage (the Sun). She pairs with anyone who takes hits; with a party that never drops
below half she awakens slowly.

---

## 11. Text

English, Larian voice (`31.03`), following the formulas of `31.01` §5. Narrative gate: `32.04`. Texts in
`32.01/Starchild.md`. Every description follows the BG3 writing style (British spelling).

- **Names (SC32, SC38):** containers on neutral base names, each child its own name (§6); the Aspect card *The Great
  Star*; Comet's status *Afterglow*; passives *Dusk*, *Nightfall*, *Light in the Dark*; tiers *First Star* (*Undying
  Hope*), *Starfall*, *Eclipse*; statuses **Dusk**, **Nightfall**, **Unsung**, the three **Hymns**.
- Starfall's tooltip says plainly it is a condition, not damage (SC38).
- Vanilla-name check of every name before the Narrative gate.
- Final polish after every subclass's rework (ARC-0006).

---

## 12. Technical pattern

Everything is Stats, Osiris and Khonsu; nothing needs Script Extender. Osiris signatures from `story_header.div`;
vanilla evidence from the local extraction (OR-13) — cited in `SPEC_ARC-0025`.

### 12.1 Osiris — one goal per feature (OR-16)

The Kingmaker's pattern: each feature that needs Osiris has its own goal, named after it; the Awakening is
`ARCANA_Aspect_Star`. The full table (DBs, hooks, the order on one event) is in `SPEC_ARC-0025`.

- **`ARCANA_Starchild_Hymns`** — Unsung on a long rest; the Hymn sung removes it.
- **`ARCANA_Starchild_Dusk`** — the marks: on `HitpointsChanged` (the pattern of `ARCANA_Aspect_Star.txt`) a downward
  crossing of ½ / ¼ applies Dusk / Nightfall (Nightfall only once Outpouring II is learned); rising clears or steps
  back; Downed clears; from Light in the Dark the Starchild herself is read too. Each answer feeds
  `PROC_ARCANA_Aspect_Progress` (Dusk 1, Nightfall 2).
- **`ARCANA_Starchild_Lantern`** — the Lantern status is off in combat and back after it.
- **`ARCANA_Starchild_TheGreatStar`** — while the star shines, on her cast and at her turn start: find the marked ally
  with the lowest HP and cast the hidden heal on them (SC41).
- **`ARCANA_Starchild_Outpouring`** — Outpouring and Comet Sunspark hit one target; this goal answers Outpouring's mark,
  adds the Tier II / III riders, Noonday Pour's spill and Sunburn, the Eclipse spill, the first-heal gate and Sunspark's
  splash (2026-12-13, QA notes); it also sets off, from a hidden status on the ally, the Eclipse spill of Hesperus,
  Cleansing Rain and Rekindle and the spill of their Sun children, which hit one ally (2026-12-13).
- **`ARCANA_Aspect_Star`** — the count (COUNT type), the tiers, *Undying Hope*'s mark (Dusk or Nightfall by level); the
  Tier II / III riders, the first-heal gate and the heal-tech answer of the cards (SC50).
- Split by feature on 2026-12-13 (SC50): **`ARCANA_Starchild_Comet`** (Sunspark's splash), **`_Hesperus`**,
  **`_CleansingRain`**, **`_Rekindle`** (each its Sun child's spill; Rekindle's Nightfall, tide and Tier III heal when
  the ally rises), **`_GuidingLight`** (Sun Dog), **`_LightInTheDark`**, **`_LongTwilight`**, **`_Dawnbringer`**; Dusk
  keeps the marks and the Dawn status. 14 Starchild goals in all.

### 12.2 Stats — vanilla patterns

| Effect | Pattern |
|---|---|
| Child locked by Hymn | `RequirementConditions` / conditions on `HasStatus('<HYMN>', context.Source)` — the Hemoplague container (cost on the container, as Hemoplague and Pounce / Shelter; CardDB maps child → parent); `RequirementConditions` as the vanilla rage-only spells; probe in `SPEC_ARC-0025` |
| One mark at a time | Dusk and Nightfall share one `StackId` |
| Heal answers a mark | `IF(HasStatus('<DUSK/NIGHTFALL>'))` in the child's `SpellProperties` + `RemoveStatus` |
| First-heal gate | a hidden status, `TickType StartTurn`, duration 1; the empowered branch requires its absence (SC19) |
| Undying Hope | the vanilla Death Ward mechanism (the current Undying Hope) |
| The Great Star's heal | a hidden cost-free `Target` spell, `RegainHitPoints(LevelMapValue(Starchild_GreatStar))`, cast by Osiris; the mod's custom tables (`Kingmaker_Crossing`, `Heartsong_Die4`) prove the pattern |
| Tether | `Force(-N, OriginToEntity, …)` (vanilla Thorn Whip) on an ally — probe |
| Dazzled | `RollBonus(Attack,-1d4)` (vanilla BANE) |
| Hesperus | the card-passive rule and the reaction-charge pattern of Instinctive Charm / Gale Deflection |
| Starfall / Eclipse condition on the ally's next hit | a status on the ally with an `OnAttack` passive-style functor (the old Moonlit / Sunlit pattern) |

### 12.3 Generator

Cards' upcast variants come from `gen_upcast_variants.pl` (containers handled: `ContainerSpells` /
`SpellContainerID`). The `LevelMapValue(Starchild_GreatStar)` table is written once in `Levelmaps/LevelMapValues.lsx` (both copies), from the R1 size.

### 12.4 Master data (25)

`FEAT_Starchild_Hymns` · `FEAT_Starchild_DuskAndNightfall` · `FEAT_Starchild_LightInTheDark` ·
`FEAT_Starchild_UndyingHope` · `FEAT_Starchild_AspectAwakening` · `STA_Starchild_Afterglow` · `STA_Starchild_Marks` ·
`STA_Starchild_Tide` · `STA_Starchild_TierConditions` · `SPL_Starchild_<Card>` for every card, Lantern and The Great
Star. Every size is set (SC33–SC36); the build moves each `pending_build` block into `values`.

### 12.5 Ids

**Approved by the Owner at the Design gate on 2026-12-09 (SC45)**, in taxonomy v2 (OR-59) with the subclass word as its display name
(ADR-0011). Containers are `Target` (the `Gen_Command` pattern); a child takes its own spell type. The vanilla-clash
check (OR-13) ran on 2026-12-09 against the Stats of Shared, Gustav and GustavX: no id exists in vanilla.

| Piece | Container → children | Variants |
|---|---|---|
| *Comet* | `Target_Arcana_Drawn_Gen_Comet` → `Projectile_Arcana_Created_Spell_Comet_ShootingStar`, `_Sunspark`, `_CrescentDart` | `_2`–`_6` |
| *Outpouring* | `Target_Arcana_Drawn_Gen_Outpouring` → `Target_Arcana_Created_Spell_Outpouring_LodestarBalm`, `_NoondayPour`, `_RisingTide` | `_2`–`_6` |
| *Hesperus* | `Target_Arcana_Drawn_Gen_Hesperus` → `Shout_Arcana_Created_Spell_Hesperus_Hesperus`, `_LastRay`, `_Moonrise`; reactions `Interrupt_Arcana_Inner_Reaction_Hesperus_Hesperus`, `_LastRay`, `_Moonrise` | `_2`–`_6` |
| *Cleansing Rain* | `Target_Arcana_Drawn_Gen_CleansingRain` → `Target_Arcana_Created_Spell_CleansingRain_Starwater`, `_Sunshower`, `_Moondew` | `_3`–`_6` |
| *Rekindle* | `Target_Arcana_Drawn_Gen_Rekindle` → `Target_Arcana_Created_Spell_Rekindle_Nova`, `_PhoenixLight`, `_NewMoon` | `_4`–`_6` |
| *Halo* | `Target_Arcana_Drawn_Gen_Halo` → `Target_Arcana_Created_Spell_Halo_Starshield`, `_Corona`, `_MoonRing` | `_3`–`_6` |
| *Guiding Light* | `Target_Arcana_Drawn_Gen_GuidingLight` → `Target_Arcana_Created_Spell_GuidingLight_Polaris`, `_SunDog`, `_Moonpath` | `_4`–`_6` |
| *Elpis' Jar* | `Target_Arcana_Drawn_Gen_ElpisJar` → `Shout_Arcana_Created_Spell_ElpisJar_WishingStar`, `_Midsummer`, `_HarvestMoon` | `_5`–`_6` |
| *Tether* | `Target_Arcana_Drawn_Gen_Tether` → `Target_Arcana_Created_Spell_Tether_Starline`, `_SolarWake`, `_Undertow` | `_5`–`_6` |
| *Stillness* | `Target_Arcana_Drawn_Gen_Stillness` → `Target_Arcana_Created_Spell_Stillness_FixedStars`, `_HighNoon`, `_Midnight` | `_6` |
| *Long Twilight* | `Target_Arcana_Drawn_Gen_LongTwilight` → `Shout_Arcana_Created_Spell_LongTwilight_BlueHour`, `_GoldenHour`, `_LongNight` | `_6` |
| *Flare* | `Target_Arcana_Drawn_Gen_Flare` → `Target_Arcana_Created_Spell_Flare_Supernova`, `_SolarFlare`, `_Moonburn` | `_6` |
| *Dawnbringer* | `Target_Arcana_Drawn_Gen_Dawnbringer` → `Shout_Arcana_Created_Spell_Dawnbringer_Daystar`, `_Sunrise`, `_Moonset` | — |
| *Sing a Hymn* | `Target_Arcana_Util_Gen_SingAHymn` → `Shout_Arcana_Created_Spell_SingAHymn_Stars`, `_Sun`, `_Moon` | — |
| *Lantern* | `Target_Arcana_Util_Gen_Lantern` → `Shout_Arcana_Created_Spell_Lantern_Wayfinder`, `_Noonlight`, `_Moonshadow` | — |
| *The Great Star* | `Shout_Arcana_Created_Spell_Aspect_TheGreatStar` · its heal `Target_Arcana_Inner_Spell_TheGreatStar_Answer` | — |
| Passives | `Arcana_Passive_Dusk`, `Arcana_Passive_Nightfall`, `Arcana_Passive_LightInTheDark` | — |
| Awakening | `Arcana_Passive_Aspect_Star_Awakening`, `_I`, `_II`, `_III` · `ASPECT_AWAKENED_STAR`, `_I`, `_II`, `_III` · `ASPECT_PROGRESS_STAR` · named tier statuses `FIRST_STAR`, `STARFALL`, `ECLIPSE` | — |
| The Hymns and the marks | `STARCHILD_HYMN_STARS`, `_SUN`, `_MOON` · `STARCHILD_UNSUNG` · `STARCHILD_DUSK`, `STARCHILD_NIGHTFALL` · `STARCHILD_FIRST_HEAL_TECH` | — |
| Other statuses | `STARCHILD_AFTERGLOW`, `STARCHILD_DAZZLED`, `STARCHILD_TIDE`, `STARCHILD_HALO`, `STARCHILD_GUIDING_LIGHT`, `STARCHILD_LONG_TWILIGHT`, `STARCHILD_DAWNBRINGER`, `STARCHILD_GREAT_STAR`, `STARCHILD_UNDYING_HOPE`, `STARCHILD_HESPERUS`, `STARCHILD_LANTERN_STARS`, `_SUN`, `_MOON`, `STARCHILD_STARFALL_STARS`, `_SUN`, `_MOON` (the condition carried to the ally's next hit) | — |
| Added at the build kit (SC47) | `STARCHILD_ANSWERED_DUSK_TECH`, `_NIGHTFALL_TECH` · `STARCHILD_TIDE_1`…`_6`, `_GREAT` (replace `STARCHILD_TIDE`) · `STARCHILD_HALO_STARSHIELD`, `_CORONA` · `STARCHILD_COMET_SLOW`, `STARCHILD_MOONDEW`, `STARCHILD_STARLINE`, `STARCHILD_STILLNESS`, `_AURA`, `STARCHILD_LONG_TWILIGHT_BLUE` · level map `Starchild_GreatStar` | — |
| Vanilla, reused | `BURNING`, `SILENCED`, `RESTRAINED` | — |
| Osiris | goals `ARCANA_Aspect_Star` and `ARCANA_Starchild_` Hymns, Dusk, Lantern, TheGreatStar, Outpouring, Comet, Hesperus, CleansingRain, Rekindle, GuidingLight, LightInTheDark, LongTwilight, Dawnbringer (§12.1) | — |

**Removed from the game** (SC46: deleted from both copies of the game files, with every reference and their strings; the
backup of `94_Safety_Backups` keeps them): Final Spark and Recast, Cosmic Omen (3 passives), Stellar Anchor, Lucent Singularity, `Target_Light`,
Wish Upon a Star (`WISH_UPON_A_STAR`), Lunar Wisp, Star Radiance (`STAR_RADIANCE`, `_AURA`), Astral Fortitude, Moon
Gravity, Lunar Aegis, Solar Purge, Starbreath, Stellar Grace, Starcall (`STARCALL_SLOW`), Moonlit / Sunlit
(`STAR_MOONLIT`, `STAR_SUNLIT`, `_II`) and the old Eclipse (`STAR_ECLIPSE`), `Arcana_Passive_Aspect_Star_Awakened_Heal`,
`Arcana_Passive_Aspect_Star_Awakened_III`, the +3 WIS of Tier III.

---

## 13. Open

| Item | Decided in |
|---|---|
| ~~Container type for a card whose children are `Shout`~~ — settled: a `Target` container, as the Lionheart's (built, played in `QA_ARC-0025`) | `SPEC_ARC-0025` |
| Emoji 🌟 confirmed; Aspect VFX | Owner, Icon Artist |

## 14. To test in game

Played in full in `QA_ARC-0025` (89 / 89, 2026-12-15); the table stays as the subclass's proof list.

| Test | What proves it |
|---|---|
| Unsung | After a long rest she is Unsung, every child locked; Sing a Hymn as a bonus action in combat unlocks the Hymn's children |
| Locked child | With the Hymn of the Sun, Lodestar Balm and Rising Tide are greyed out; Noonday Pour casts |
| Dusk | An ally crossing ½ downward gets Dusk; rising above ½ removes it; another crossing gives it again |
| Nightfall | Before level 4 an ally below ¼ carries Dusk; from level 4, Nightfall replaces it (one status at a time) |
| Downed clears | A marked ally Downed carries no mark; raising them gives none |
| Answer | Her heal on a Dusk ally is bigger; on Nightfall it is a Dawn; the mark stays (SC48); the Awakening counts 1 / 2 |
| Spill and pulses | The Sun's spill and the Moon's tide pulses never remove a mark |
| First heal | Starfall's condition rides only on the first single-ally heal of her turn; the second heal of the turn carries nothing |
| Undying Hope | At level 3 the ally stays at 1 HP in Dusk; at level 4, in Nightfall; once per fight |
| The Great Star | For 2 turns the lowest-HP marked ally is healed with Lodestar Balm at her slot level, no slot spent, whatever the Hymn; it counts for the Awakening |
| Starfall | The healed ally's next hit within 2 turns sets Dazzled / half movement / Burning by Hymn; from level 12 one turn longer |
| Eclipse | The first heal joins the three shapes and passes the three conditions |
| Light in the Dark | At level 8 she can carry Dusk; her heals are + her modifier while she does; not added to a Dawn |
| Tether | An action pulls an ally 9 m with no opportunity attacks; a marked ally loses Stunned / Restrained / Paralysed; she still heals that turn |
| Dawnbringer | An action; the same turn Outpouring on a Dusk ally is a Dawn; once per long rest |
| Lantern | The light and the skill bonus are on out of combat and off in combat |
