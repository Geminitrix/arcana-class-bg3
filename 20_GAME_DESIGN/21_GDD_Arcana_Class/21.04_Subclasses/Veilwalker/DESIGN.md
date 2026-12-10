---
id: 21.04/Veilwalker/DESIGN
owner: Lead Class Designer
state: implemented — done (DV1–DV46); built in the game by ARC-0020 and ARC-0036, QA_ARC-0020 played whole 2026-12-09 (89 done: 87 pass, 2 skipped); English only
reviewed: 2026-10-16 ARC-0019 — written from DECISIONS.md (DV1–DV32) and REFINE_Deceiver.md; replaces 2026-10-06-deceiver-veil-design.md (archived); 2026-10-16 ARC-0020 — sizes approved, now in 25 (placeholders removed); 2026-10-16 ARC-0021 — display name *Veilwalker* (DV33); 2026-10-16 ARC-0020 — Task 0.5 prepared (Splinter on Command), no change; 2026-10-16 ARC-0020 — Tasks 0.6–0.7 prepared, no change; 2026-10-16 ARC-0020 — stage 1 applied (names in game), no change; 2026-11-25 ARC-0020 — level map v2 (DV35): §4.2, §5, §6, §9; 2026-11-25 ARC-0020 — build kit: §13.2 burst path, §14 ids kept and DV25 deferred; 2026-11-25 ARC-0020 — DV36 Osiris goals (§13.1); 2026-12-08 ARC-0020 — DV38–DV45 (one Double per Eidolon, Twice-Told: Eidolon and Whispers, Telepathy back, The Veil in two, Veiled vs Doubles, Splinter 4 m, Pomegranates): §4–§9, §11–§14; 2026-12-09 ARC-0020 — DV46 (Twice-Told: Eidolon counts on OnCast), the audit fixes (AC layer timing, Mirrored Spell skips the Doubles), QA passed: state, §13.2, §15; 2026-12-10 ARC-0045 — DV47 (another Arcana's spells never burst her Seed): §4.4 one sentence
---

# The Veilwalker — II · The High Priestess · Aspect of Doubt

> Design document for the Arcana's subclass **The Veilwalker**: identity, the Veil and every one of its rules, every
> spell and passive, the Aspect Awakening, the progression and the technical pattern. Decisions are in
> `DECISIONS.md` (DV1–DV46); the review behind DV18–DV30 is `REFINE_Veilwalker.md` (ARC-0019). Every gameplay effect
> lives in Stats, Osiris and Khonsu, so the subclass runs in **both editions**.
>
> **Numbers live in `25_Master_Data`** (ADR-0005). Where a value is needed this document says *(25)*; the Veilwalker's
> YAML files are still to be written in the balance pass (§13.3). Caps, stack counts, ranges in metres, durations in
> turns and level placement are design and final unless a test proves them wrong.

---

## 1. The subclass in one page

The Veilwalker is the Arcana who **fights with lies**. She puts **Doubles** of herself on the field — 1-HP illusions
that walk, cast and burst — and every lie an enemy believes plants **Doubt** in it. At the third Doubt the enemy is
**Deluded** and loses its grip on what is real. Her control cards bite harder on a doubting mind; her Doubles learn
her spells, trade places with her and, at the peak, burst in the face of whoever strikes them.

Her question every turn is the axis **Presence**: *how many bodies do I hold on the field, and when do I spend
them?* A Double kept is AC for her and a body between the enemy and the party; a Double spent is a burst of Doubt.

**Fantasy:** *"No one watching can say which of her is real."*
**Role:** controller and burst caster who fights with illusions; infiltration out of combat.

---

## 2. Identity

### 2.1 The card — II · The High Priestess

The priestess sits between two pillars, **B** and **J** — one black, one white — before a **veil embroidered with
pomegranates** that hides what lies behind it. A scroll, half covered by her mantle, holds a law she does not show;
the moon lies at her feet. She is the keeper of secrets: what is and what seems, side by side (Waite, 1910; Pollack,
1980 — citations checked in the primary text before any shipped text quotes them, DM-S7).

| Reading or image | Where it lives |
|---|---|
| The veil between what is and what seems | **The Veil** — the core rule; *Veilstep*, *Veiled Prison*, *Veiled* (Tier I) |
| The pomegranates on the veil | **Seed of Doubt** — a seed planted now that bursts later and plants Doubt |
| The two pillars, black and white | *Two Truths* (Doubles cast her spells) and *Two Pillars* (Tier II) |
| The half-hidden scroll — the hidden law | Doubt: the rule the enemy can't read; Deluded |
| Reversed: secrets revealed | **The Veil Lifts** (Aspect card): every lie bursts at once |

### 2.2 The Aspect — Doubt

Playing the mechanic *is* doubting: the enemy strikes a body that isn't there, steps into a burst it didn't see, and
at the third lie can no longer trust its own eyes. The Aspect is a point on Plutchik's wheel, apart from the
Heartsong's emotions.

### 2.3 Mystra and the Weave

*Mystra, the Lady of Mysteries, keeps a veil between what is and what seems; the Veilwalker was woven from it, a thread
no one watching can follow.* Her Doubles are the Weave bent into her shape; *Binding Falsehood* binds with a woven lie.

### 2.4 References

| Source | What it lends |
|---|---|
| **The eidolon of Helen** (Euripides, *Helen*; Stesichorus' palinode) — the cloud-Helen Hera made; Greeks and Trojans fought for a Double while the real one was elsewhere | The Double that draws the war: **Eidolon** (the card that summons Doubles); "the enemy fights for the false one" |
| **The Ghost Army** (WWII deception unit: inflatable tanks, false radio and sound) | Real model: decoys that draw fire and make the enemy doubt what it sees — the Doubles' AC and their burst when struck |
| **LeBlanc** (*League of Legends*) | The kit's shape: a mark that detonates, a blink that leaves an image, binding chains, a recast, decoys. Her ability names left the kit (DV29) |
| **Bene Gesserit** (*Dune*) | Manipulation by word and voice: *Malicious Whispers*, *Marionette*, *Friends* |

### 2.5 Identity Sheet

| Field | Answer |
|---|---|
| The card and why | II · The High Priestess — the veil between what is and what seems (§2.1) |
| Aspect and why | Doubt — what every lie she tells plants (§2.2) |
| Mystra and the Weave | Woven from the Lady of Mysteries' veil (§2.3) |
| Myth | The eidolon of Helen (§2.4) |
| Science / real source | The Ghost Army (§2.4) |
| Fictional characters | LeBlanc, the Bene Gesserit (§2.4) |
| Reference powers | LeBlanc's mark, blink, chains, recast and decoys → Seed of Doubt, Veilstep, Binding Falsehood, Twice-Told, Doubles |
| Archetype | The illusionist who is never where you strike |
| Fantasy line | *"No one watching can say which of her is real."* |
| Role | Controller and burst caster (primary); infiltration and social utility (secondary) |
| Specialist or versatile | Specialist: control through Doubt, burst through the Seed |
| Play style | Each turn: place, keep or spend Doubles; plant and burst Seeds |
| Combat style | Ranged (18 m); bodies forward, herself behind them; turn 1 sets Doubles and a Seed, turn 3 bursts them |
| Strengths / weaknesses | Snowballing control, bodies to spend, burst · no healing, light armour, Doubles die to any hit or area, many Concentration cards |
| Chassis | §3 |
| Colour, emoji, VFX | Pink `#f83fa5` · 🪞 · Blur (DV13) |
| Voice | Class description, panel line and tag line in `31.01` §5; she is **not** cruel for its own sake, not a fear-monger (fear is another subclass's), not a shapeshifter (her Doubles are illusions, not forms) |

---

## 3. Chassis

| Field | Value |
|---|---|
| Spellcasting / secondary | Intelligence / **Charisma** |
| Saving throws | Charisma, Intelligence |
| Armour | Light |
| Weapons | Daggers, light crossbows, quarterstaffs · musical instrument |
| Skills (choose 4, then 2 Expertise) | *The Witch*: Deception, Insight, Intimidation, Performance, Persuasion, Perception, History, Investigation |
| Ability preset | STR 8 · DEX 10 · CON 13 · INT 15 · WIS 10 · CHA 15 |
| Starting gear | Veilwalker robe, dagger, light crossbow, an instrument |
| Sound set | Bard |

---

## 4. The Veil

### 4.1 The core rule — *The Veil* (level 1)

> **Every lie an enemy believes plants Doubt; at the third, it is Deluded.**

Taught once, on the visible passive **The Veil**; the visible passive **The Veil: Double** explains the Doubles (DV19, DV41). A *lie believed* is: a
Double destroyed by an enemy (the destroyer believed it), an enemy caught in a *Splinter*, her Seed bursting on it,
and *Malicious Whispers* on a Seeded target. No card carries its own exception.

### 4.2 Doubles

| Rule | Value |
|---|---|
| Body | 1 HP, fixed AC, no level scaling (DV4); her look, the Duplicity shimmer |
| Summoned by | *Eidolon* (one, at any slot, DV38), *Veilstep* (one where she stood), *Grand Deception* (up to the cap) |
| Cap | 3 · 4 at level 8 · 5 at level 12 (DV16, DV35). Past the cap the oldest goes without a Splinter and without Doubt |
| For her | +1 AC per Double (DV7) |
| Turn | Its own turn, player-controlled: movement + one action; Dash, Disengage; *Dismiss* is free; no attacks, no bonus action, no reaction (DV5) |
| Immune to | Charmed, Madness, Possessed/Dominated, fleeing Fear (DV6) |
| Ends | Combat end, Long Rest, her death |

| Double's spell | From | Effect |
|---|---|---|
| **Splinter** | 1 | 4 m burst, Psychic *(25)*, 1 Doubt per enemy hit; the Double is gone. The radius never changes (DV43) |
| **Reflected Seed** | 5 (*Two Truths*) | Half of her *Seed of Doubt* at her highest slot, and lays her Seed (DV17) |
| **Reflected Falsehood** | 5 | Half of her *Binding Falsehood*'s damage; WIS save or Restrained 1 turn |
| **Unveil** | 9 | Swap places with her; once per round across all Doubles |
| **Dismiss** | 1 | Free; no Splinter, no Doubt |

### 4.3 Doubt

| Rule | Value |
|---|---|
| Stacks | 1 and 2, lasting 3 turns, refreshed by each new stack; the **third** makes the enemy **Deluded** (Confused, 1 turn) and the stacks reset |
| Per stack | −1 to Wisdom saves and −1 to attack rolls against her *(25)*; not against her Doubles (DV42) |
| Sources | §4.1 (every lie believed); *Grand Deception*; *Ready: Which One?*; the Tier II spread |
| Payoffs | *Veiled Prison* and *Marionette*: Disadvantage on the save at 2+ Doubt; *Veiled* (Tier I): Disadvantage against her, Advantage against her Doubles |

### 4.4 The Seed

*Seed of Doubt* lays a **Seed** on its target for 6 turns. Her next Arcane spell damage on that target (or a
Double's *Reflected* spell) bursts it for Psychic damage *(25)* and 1 Doubt. Another Arcana's spells never burst it (DV47). Applying a status never bursts a Seed.
*Malicious Whispers* on a Seeded target also gives **Paranoia** (no reactions) and its own Doubt (DV15).

### 4.5 Both sides of the field

Doubles and Splinters target enemies only; Doubt and the Seed land only on enemies. Nothing in the Veil can harm an
ally by rule. Allies gain from the Doubles' bodies (decoys, blocked lines) and from enemies that miss more.

### 4.6 Resolution order

1. A Double is destroyed by an enemy → the destroyer gains 1 Doubt → (Tier III) the Double bursts: its Splinter
   (4 m) resolves where it was struck, credited to her.
2. A Splinter or a burst Seed resolves its damage, then its Doubt, enemy by enemy.
3. An enemy whose Doubt reaches the third stack becomes Deluded at once and its stacks reset; Doubt from the same
   event beyond the third is lost.
4. *Two Pillars* (Tier II) fires once per turn after step 3.
Every chain ends: Doubles are finite, Deluded resets the stacks, Two Pillars is once per turn (DM-M6).

### 4.7 Worked example (level 5)

| Turn | Action | State after |
|---|---|---|
| 1 | *Eidolon* ahead of the party; *Seed of Doubt* on the ogre | 1 Double (her AC +1) · ogre: Seed |
| Double | Walks beside the ogre and the goblin; casts *Reflected Seed* on the ogre | Ogre: Seed bursts → 1 Doubt · goblin untouched |
| Ogre | Strikes her and misses (her AC +1, −1 per Doubt) | Ogre: 1 Doubt |
| 2 | *Eidolon* again; *Splinter on Command* (bonus action): the first Double splinters | 1 Double · ogre: 2 Doubt · goblin: 1 Doubt |
| 2 | *Veiled Prison* on the goblin | Goblin saves at −1; Disadvantage only at 2+ Doubt |

### 4.8 Edge cases

| Case | Ruling |
|---|---|
| A Double dies to an area that kills several | Each destroyer gains Doubt once per Double |
| A Double dies to an ally's spell | No Doubt (an ally doesn't believe the lie); no Tier III burst |
| A Double is retired by the cap, Dismiss, combat end | No Splinter, no Doubt |
| She dies | Every Double ends, without bursting |
| A Deluded enemy hits a Double | It gains Doubt as usual (the stacks restarted) |

---

## 5. Spells

| Card | Level | Card level | Effect | Limiter |
|---|---|---|---|---|
| **Malicious Whispers** *(cantrip)* | 1 | 0 | 18 m, WIS save: Psychic *(25)*, Disadvantage on its next attack; Seeded target: Paranoia + 1 Doubt; from level 8 the first each turn costs no action (*Twice-Told Whispers*) | — |
| **Eidolon** | 1 | 1 | Summon 1 Double within 9 m, at any slot (DV38); from level 7 the first each turn costs no action, from level 12 the first two (*Twice-Told: Eidolon*) | — |
| **Friends** *(utility)* | 1 | 1 | Advantage on Charisma checks; at slot 6 no Concentration and the target never notices (DV14) | Concentration (below slot 6) |
| **Seed of Doubt** | 2 | 1 | 18 m, never misses: Force *(25)* and a Seed (§4.4) | — |
| **Faceless** *(utility)* | 2 | 0 | Assume the identity of another person, altering her appearance | — |
| **Veiled Prison** | 3 | 2 | WIS save: Incapacitated, crits from 3 m, repeats the save; 2+ Doubt: Disadvantage | Concentration · Short Rest · Unique |
| **Splinter on Command** | 4 | 0 | Bonus action: one of her Doubles splinters now. A deck card, drawn like the others (DV24, DV31, DV32, DV35) | — |
| **Binding Falsehood** | 5 | 2 | WIS save: Force when bound and at turn end, then Restrained 1 turn | — |
| **Veilstep** | 6 | 3 | Teleport 18 m, Force burst on landing, a Double where she stood; creates *Withdraw* (swap with that Double) and *Twice-Told: Veilstep* | — |
| **Twice-Told** | 6 | — | Bonus action: recast the last damaging card | — |
| **Mirrored Spell** *(passive card)* | 10 | 3 | Copy a spell cast within 18 m that she doesn't know | — |
| **Marionette** | 9 | 5 | Dominate; 2+ Doubt: Disadvantage on the save | Concentration · Long Rest · Unique |
| **Mirrored Self** *(passive card)* | 10 | 2 | Her next single-target spell gains a second target, **cast from one of her Doubles' positions** (DV25, T2) | — |
| **Grand Deception** — the ultimate | 11 | 5 | Every enemy within 9 m: WIS save; on a failure it gains 1 Doubt per Double already within a short range *(25)* of it; then Doubles fill her cap (DV22) | Long Rest · Unique |
| **Ready: Which One?** *(reaction)* | Tier III | 3 | Once per round, when an attack would hit her: swap with the nearest Double; the attack misses, the Double is destroyed, the attacker gains Doubt | Once per round |
| **The Veil Lifts** — Aspect card | Tier I | — | Every Double splinters, every Seed of hers bursts, survivors with Doubt become Deluded | Once per combat |

The ultimate **builds and reads** (where she placed her Doubles); the Aspect card **spends everything** (DM-A3).

---

## 6. Passives

| Passive | Level | Effect |
|---|---|---|
| **The Veil** | 1 | The core rule (§4.1) |
| **The Veil: Double** | 1 | The Doubles (§4.2): what they are, her AC, the cap (DV41) |
| **Telepathy** *(utility)* | 1 | She reads minds: Detect Thoughts (DV40) |
| **Two Truths** | 5 | Doubles learn *Reflected Seed* and *Reflected Falsehood* |
| **Twice-Told: Eidolon** | 7 | The first *Eidolon* each turn costs no action; from level 12, the first two (DV39) |
| **Twice-Told Whispers** | 8 | The first *Malicious Whispers* each turn costs no action (DV44) |
| **Unveil** | 9 | Doubles learn *Unveil* |
| Cap 4 / cap 5 *(hidden)* | 8 / 12 | The Doubles' cap; the level-up text announces each (J2) |

---

## 7. Statuses

| Status | On | Notes |
|---|---|---|
| Double of the Veil | Doubles | Marks a Double; its spells come from its shapeshift rule |
| Veil layer 1–5 | Her | +1 AC per Double, kept in sync by Osiris |
| Doubt 1 / 2 | Enemies | Count on the portrait; Osiris raises them through a technical status |
| Deluded | Enemies | Confused for 1 turn (vanilla behaviour) |
| Seed | Enemies | 6 turns; bursts on her Arcane damage |
| Paranoia | Enemies | No reactions |
| Awakened I / II / III | Her | Awakening tiers (§8), each carrying the bonuses of the tiers below |
| Veiled / Two Pillars / Pomegranates | — | The tiers' named statuses: what each tier does, shown by the *Awakening* passive (`_SUBCLASS_STANDARD` §7.1) |
| Twice-Told: Eidolon / Twice-Told Whispers | Her | Hidden: the free Eidolon / Whispers of this turn |

---

## 8. Aspect Awakening — 2 · The High Priestess

**Goal — apply Doubt.** Each stack she or her Doubles apply counts 1. Goals 4 / 7 / 10 *(25)*, counted down on the
progress status.

| Tier | Level | Name | Bonus (until combat ends) |
|---|---|---|---|
| I | 3 | **Veiled** | Enemies with Doubt have Disadvantage on attacks against her and Advantage on attacks against her Doubles (DV42) · Aspect card *The Veil Lifts* |
| II | 7 | **Two Pillars** | Once per turn, when an enemy becomes Deluded in her name, the nearest un-Seeded enemy within 6 m gains her Seed |
| III | 12 | **Pomegranates** | **The lie explodes:** a Double destroyed by an enemy splinters by itself (4 m, DV43) · *Ready: Which One?* (DV21, DV45) |

No tier gives an ability bonus (DV21 replaces the old +3 Charisma and Charisma to damage).

---

## 9. Progression

### 9.1 Level table

| Level | What arrives | Headline the player feels | Kind | New concepts |
|---|---|---|---|---|
| 1 | The Veil · The Veil: Double · Eidolon · Malicious Whispers · Friends · Telepathy *(utilities)* | "I fight with lies: Doubles on the field, Doubt on enemies" | rule + buttons | ~5 |
| 2 | Seed of Doubt · Faceless *(utility)* | "I plant a lie that bursts later — and wear other faces" | button | 2 (+1 utility) |
| 3 | Tier I *Veiled* · The Veil Lifts · Veiled Prison | "Doubt pays: doubting minds fail my prison" | rule + buttons | 3 |
| 4 | Splinter on Command (+ feat) | "I burst a Double when I choose" | button (the Double's rank) | 1 |
| 5 | Two Truths · Binding Falsehood | "My Doubles cast my spells — and bind with my lie" | rule + button | 2 |
| 6 | Veilstep · Twice-Told | "I leave myself behind — and tell it twice" | buttons | 2 |
| 7 | Tier II *Two Pillars* · Twice-Told: Eidolon | "Every Deluded enemy seeds the next — and a Double comes free each turn" | rule + rule | 2 |
| 8 | cap 4 · Twice-Told Whispers (+ feat) | "A fourth Double on the field — and a whisper free each turn" | growth + rule | 1 |
| 9 | Unveil · Marionette | "The Double becomes me — and the enemy becomes mine" | rule + button | 2 |
| 10 | Mirrored Self · Mirrored Spell | "I mirror spells — mine from a Double, theirs as my own" | buttons (one idea: the mirror) | 2 |
| 11 | Grand Deception | "The whole field is a lie I placed" | ultimate | 1 |
| 12 | Tier III *Pomegranates* · cap 5 · *Ready: Which One?* · two free Eidolons a turn | "Strike me and the lie explodes" | rule + growth | 2 |

Every level carries something (DV35). Levels 4 and 8 carry a rank of the Double beside the feat — a predictable
concept (§6.5), the same exception the Windborn takes (WB16). Base class underneath: Portent and a choice at 2, Dispel
Magic at 6, Third Eye at 10, Arcane Gate and a feat at 12.

### 9.2 The signature button in ranks — the Double

| Level | Rank | What a Double does now |
|---|---|---|
| 1 | 1 | Walks, draws fire, gives AC, *Splinters* |
| 4 | 2 | Splinters on her command (bonus action) |
| 5 | 3 | Casts her Seed and her Falsehood |
| 8 | — | A fourth body on the field (cap 4) |
| 9 | 4 | Trades places with her |
| 12 | 5 | Bursts when struck; a fifth body (cap 5) |

*Eidolon* summons one Double at any slot (DV38); it grows in tempo instead: free once a turn from level 7, twice from level 12.

### 9.3 The arc

| Part | Levels | What the player feels |
|---|---|---|
| Introduce | 1–2 | Lies on the field: bodies to keep or spend; a Seed that bursts later |
| Develop | 3–6 | Doubt pays off; she bursts a Double at will; the Doubles cast her spells; everything is told twice |
| Turn | 7–10 | The lie spreads (Two Pillars), a fourth body, the Double becomes her (Unveil), the enemy becomes hers (Marionette), the mirror |
| Conclude | 11–12 | The whole field is a lie (Grand Deception); the lie explodes (Tier III). Reversed, the card reveals: *The Veil Lifts* |

---

## 10. How it plays

- **A turn:** an action (a card or Eidolon), a bonus action (Splinter on Command, Twice-Told, Withdraw), and one
  action per Double on its own turn.
- **A fight:** turn 1 sets Doubles in front of the party and a Seed on the biggest threat; turns 2–3 burst Seeds and
  Splinters until the first Deluded; then the prisons land with Disadvantage.
- **Party:** Doubles are bodies between enemies and allies; enemies with Doubt miss more; Paranoia removes reactions.

---

## 11. Text

- Subclass name in game: **The Veilwalker** (DV33, ARC-0021); the internal names follow it since ARC-0038 (ADR-0011).
- Aspect names in game: **2 - The High Priestess**, *Veiled*, *Two Pillars*, *Pomegranates*.
- Class line: *"Mystra keeps a veil between what is and what seems. The Veilwalker walks it - and no one watching can
  say which of her is real."*
- Names (DV29): Eidolon, Seed of Doubt (status *Seed*), Veilstep, Binding Falsehood, Twice-Told, Splinter, Reflected
  Seed, Reflected Falsehood; Doubles: *Double of the Veil*; *Doubt*, *Deluded*.
- Voice and style: `31.03` (British spelling, spaced hyphen); texts go through the Narrative gate (`32.04`).

---

## 12. Balance notes (for the balance pass)

- **Action economy:** up to 5 Doubles × 1 action, each a small fixed burst, paid by cards and lost to any hit (DV16).
- **Tier III:** every Double struck bursts (4 m) — watch the burst count per fight at level 12 (V3), now with Doubles
  struck more often (Veiled gives enemies Advantage against them, DV42) and two free Eidolons a turn (DV39).
- **Free actions:** Twice-Told: Eidolon (one, then two a turn) and Twice-Told Whispers (one a turn) add bodies and a
  cantrip without spending the action — watch the action economy at 7, 8 and 12.
- **Splinter on Command** is a deck card (DV32): on PC it is in hand only some turns, the brake on "every turn".
- **Grand Deception:** Doubt per Double near each enemy can Delude a crowd in one cast — the per-enemy count is the knob.
- **Seed + Doubles + Twice-Told:** one burst per Seed; watch Twice-Told on *Seed of Doubt*.

---

## 13. Technical pattern

### 13.1 Osiris goals

| Goal | Role |
|---|---|
| `ARCANA_Veilwalker_TheVeil.txt` | The Doubles: registry, cap, AC layers (shown once, 100 ms after the count changes: several Doubles can go in one frame), form and kit by level, who destroyed one, the purge (Doubt for the destroyer), cleanup |
| `ARCANA_Veilwalker_Doubt.txt` | Doubt counter, Deluded, Awakening steps |
| `ARCANA_Veilwalker_Splinter.txt` | A Double that Splinters is gone a moment later, blameless |
| `ARCANA_Veilwalker_SplinterOnCommand.txt` | The marked Double Splinters at once (UseSpell) |
| `ARCANA_Veilwalker_SeedOfDoubt.txt` | The Seed laid in her name (status `SEED`) and the Doubt of its burst |
| `ARCANA_Veilwalker_Veilstep.txt`, `ARCANA_Veilwalker_TwiceTold.txt` | Veilstep's Double and Withdraw; the same for Twice-Told: Veilstep |
| `ARCANA_Veilwalker_GrandDeception.txt` | One Doubt per Double that stood within 3 m of a failed enemy |
| `ARCANA_Veilwalker_MirroredSpell.txt`, `ARCANA_Veilwalker_Faceless.txt` | Mirrored Spell (never a Double's spell: only a Double can cast those), Faceless: Copy |
| `ARCANA_Aspect_HighPriestess.txt` | The Awakening count; Tier I The Veil Lifts; Tier II Two Pillars; Tier III Pomegranates (the burst of a destroyed Double through `PROC_ARCANA_Doubles_OnPurge`) and Which One? (DV36, DV43) |

### 13.2 Patterns

| Need | Pattern |
|---|---|
| Tier III burst on death | Vanilla **Death Burst**: `GLO_CombatNPCs.txt` explodes a dying creature with `CreateExplosionAtPosition(…, "Projectile_DeathBurst_*", 1, _Char)`; the projectile's `ExplodeRadius` sets the area (`Projectile_DeathBurst_Died_IceMephit`). Run from the purge with `Projectile_Arcana_Inner_Spell_Splinter_Explosion` (4 m, the Splinter's own area), caster = her, where a Double an enemy destroyed was struck — never on the blameless paths. A Splinter cast is never a second burst (DV43). confirmed by QA_ARC-0020 L12.3–L12.6 |
| A free cast once (twice) a turn | The Kingmaker's *Tyche*: a hidden status with `UnlockSpellVariant(<every id of the spell>, ModifyUseCosts(Replace,ActionPoint,0,0,ActionPoint), …)`, given by the passive `OnTurn` (vanilla `DreadAmbusher`). *Twice-Told Whispers*: `RemoveEvents OnSpellCast` on that spell (DV44). *Twice-Told: Eidolon*: the status stays and the passive counts the casts on `OnCast` (vanilla `MAG_Consume_FreeCast_Level3_Passive`): removed on the first below level 12, on the second from level 12, the counter cleared at her turn start (DV46; `OnCastResolved` failed in L12.11) |
| A Double casting off its turn | `UseSpell(_Double, …)` from Osiris, as The Veil Lifts does |
| Mirrored Self from a Double's position | Unknown — **T2**, test before the spec; plan B: the second target must be within a short range *(25)* of a Double |

### 13.3 Master data (25) — to be written in the balance pass

`SPL_Veilwalker_*.yaml` per card, `FEAT_Veilwalker_*.yaml` per passive, `STA_Veilwalker_*.yaml` per status family, from
today's game values.

### 13.4 Ids

Internal ids follow the in-game names (DV37, ARC-0036): `Projectile_Arcana_Drawn_Spell_SeedOfDoubt` is *Seed of Doubt*,
status `SEED` is *Seed*; the Doubles' own spells are `<Type>_Arcana_Double_X` with `_N` variants (OR-59).

---

## 14. Open

- **Mirrored Self from a Double (DV25) is deferred** (`SPEC_ARC-0020`, Deferred): the engine can't move a spell's origin,
  so it needs the Double to cast a copy (probe B4) and a rule for that copy's target. Until then *Mirrored Self* keeps one
  more target and arrives at level 10.

## 15. To test in game

Played: `61.02/Veilwalker/QA_ARC-0020.md`, levels 1–12, 89 tests, 87 pass and 2 skipped (2026-12-09; Splinter on
Command's PC deck and use rate, L4.4–L4.5). Still open: Mirrored Self from a Double (§14, DV25 deferred).
