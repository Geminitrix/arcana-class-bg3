# 06 · Glossary

> Last verified: **2026-10-02**; Kingmaker rows reviewed 2026-10-15 ARC-0008 (propagation, 00.08). In-game name ↔ code name ↔ meaning. Code names in `backticks`.

## Class and lore

| Term | Meaning |
|---|---|
| **Arcana** | The class (in-game name). Mod folder name `AspectClass` is legacy and can't change |
| **Aspect** | A tarot Arcanum embodied by a subclass (Curiosity, Love, Hope, Sorrow); the base class is the Aspect of Mystra |
| **Aspect Awakening** | In-combat transformation of a subclass into its Aspect, in three tiers |
| **Awakening Progress** | Status showing progress to the next tier (`ASPECT_PROGRESS_<X>`) |
| **Awakened I/II/III** | Visible status listing active tier bonuses (`ASPECT_AWAKENED_<X>_I/II/III`) |
| **Aspect card** | The Created card unlocked at Tier I (Leap of Faith, The Veil Lifts, Wish Upon a Star, The Final Toll) |
| **Mystra / the Weave** | Goddess of magic / the fabric of magic; the class's patron and theme |
| **Lionheart** | Subclass (VIII · **Strength**, **Aspect of Courage**; crimson), was the *Titan*: designed (ARC-0009), not built. Since ARC-0038 the game's progression and ClassDescription are named `Lionheart` (they kept `Titan` before, LH1; ADR-0011) |
| **Kingmaker** | Subclass (X · **Wheel of Fortune**, **Aspect of Anticipation**; teal), was the *Spinner* (renamed in ARC-0008); creatures ride the Wheel's four positions. Built 1–12; internal progression name and ids keep `Kingmaker` |
| **Secondary ability** | The subclass's own stat beside Intelligence: Windborn DEX, Veilwalker CHA, Starchild WIS, Palerider CON |

## Resources

| In game | Code | Meaning |
|---|---|---|
| **Woven Spell Slots** | `ArcanaSpellSlot` (in `SpellSlotsGroup`) | Leveled slots, Long Rest; pay every card out of combat |
| **Threads** | `ArcanaThread` | Per-turn combat energy (PC edition) |
| **Spare Thread** | — | Up to 2 unspent Threads carried to next turn |
| **Bind a Thread** | — | A permanent Thread gain for the combat (vocabulary; no card uses it yet) |
| **Cards in Hand** | `ArcanaHandCard` | Hand counter |
| **Not in Hand** | `ArcanaNotInHand` | Never-granted resource used to lock cards not in hand |
| **Weaving** | `ARCANA_WEAVING` | Combat status that converts slot costs into Threads |
| **SL N** | spell level / slot level | The level a card is cast at; upcast variants are `<card>_N` |

## Deck

| In game | Code | Meaning |
|---|---|---|
| **Deck** | `deck` | Undrawn cards |
| **Frayed** | `frayed` / Thrash | Discard pile; reshuffled when the deck empties |
| **Unravel / Unravelled** | `unravel` / Exile | Gone for the rest of the fight |
| **Reweave** | `Shout_Arcana_Created_Spell_Reweave` | First-turn mulligan |
| **Tangle** | `Tangle` | Unplayable junk card shuffled in by strong cards |
| **Unique · Fated · Fleeting · Created · Choose** | `CardDB` keywords | See [02](02-systems.md) §7 |
| **Ready: X** | `Shout_Arcana_Drawn_Reaction_X` / `Shout_Arcana_Drawn_Passive_X` | Ready card: arms a reaction, or turns on an effect, until combat ends |
| **Card marker** | `ARCANA_IS_CARD` in `TargetConditions` | Makes a spell a card (`IsCardSpell()`) |
| **Arcana spell marker** | `ARCANA_IS_SPELL` | Non-card class spell that still counts (`IsArcanaSpell()`) |

## Id prefixes

Pattern `<Type>_Arcana_<Origin>_<Kind>_<Name>[_N]` (taxonomy v2, OR-59, ARC-0037).

| Prefix | Kind |
|---|---|
| `<Type>_Arcana_Drawn_Spell_` | Deck card |
| `<Type>_Arcana_Drawn_Gen_` | Deck card whose options are its children (`<Type>_Arcana_Created_Spell_<Parent>_<Option>`) |
| `<Type>_Arcana_Drawn_Passive_` | Ready card that turns on an effect |
| `<Type>_Arcana_Drawn_Reaction_` | Ready card that arms a reaction |
| `<Type>_Arcana_Created_Spell_` | Created card (made in combat, never in the deck) |
| `<Type>_Arcana_Util_Spell_` | Utility (locked in combat) |
| `<Type>_Arcana_Util_Group_` | Container that only groups utilities on the bar; children keep their own names |
| `Interrupt_Arcana_Inner_Reaction_` | Reaction (interrupt) |
| `<Type>_Arcana_Inner_Spell_` | Helper, sub-projectile, summon spell, a Double's own spell (`_Inner_Spell_Double_`) |
| `<Type>_Arcana_Equip_Spell_` | Equipment spell |
| `<Type>_DEBUG_` | Debug tool (the debug passive is `DEBUG_ArcanaSpells`) |
| `Arcana_Passive_` | Passive (`Arcana_Passive_Equip_` for items) |
| `ARCANA_` | Item stats; Osiris goals, `DB_ARCANA_*`, `PROC_ARCANA_*` |
| UPPERCASE, no prefix | Statuses (`SEED`, `STAR_MOONLIT`); hidden ones end `_TECH` / `_HELPER` |

## Subclass terms

| Term | Subclass | Meaning |
|---|---|---|
| **Zephyr Strike** | Windborn | Bonus-action unarmed attack granted after unarmed attacks and Arcane cards |
| **Wind Riposte** | Windborn | Automatic unarmed counter while Wind Whispers is up |
| **Fool's Luck** | Windborn | Tier III: first attack against you each round misses |
| **Seed (`SEED`) / burst** | Veilwalker | Laid by Seed of Doubt; bursts for Psychic and 1 Doubt on her next Arcane spell damage |
| **Twice-Told / Reflected** | Veilwalker | Bonus-action recast of her last card (`…_Created_TwiceTold_X`) / the Doubles' half-damage copies (`…_Arcana_Inner_Spell_Double_ReflectedSeed`, `_ReflectedFalsehood`) |
| **Doubles / Doubt / Deluded** | Veilwalker | 1-HP illusions of her (The Veil) / stacking debuff on enemies / the 3rd stack: Confused 1 turn |
| **Which One?** | Veilwalker | Tier III reaction card: swap with the nearest Double when an attack would hit |
| **Afterglow** | Starchild | Comet's status on a hit; her next Outpouring is free (`STARCHILD_AFTERGLOW`) |
| **Dusk / Nightfall / Dawn** | Starchild | Marks on an ally below ½ / ¼ HP; her heal answers them, a Nightfall answered is a Dawn (`STARCHILD_DUSK`, `_NIGHTFALL`, `_DAWN`) |
| **Undying Hope** | Starchild | Tier I (First Star): the first ally who would fall stays at 1 HP, marked (once per fight) |
| **Darkness Rise** | Palerider | Tier I aura of decay |
| **Mourning** | Palerider | Tier II: drop to 1 HP once; isolated enemy has Disadvantage |
| **Harvest** | Palerider | Tier III: extra action when a hostile dies within 9 m |
| **Sorrow ledger** | Palerider | Running total of HP lost this fight (goal + Final Toll) |
| **The Wheel / on the Wheel** | Kingmaker | A creature carrying one of the four positions; turns at the Kingmaker's turn (`ARCANA_Kingmaker_Wheel`) |
| **Rising · Reigning · Falling · Fallen** | Kingmaker | The four positions (`KINGMAKER_RISING/REIGNING/FALLING/FALLEN`), Latin *Regnabo · Regno · Regnavi · Sum sine regno* in the tooltip |
| **King · Regent** | Kingmaker | The ally Reigning longest wears the crown (`KINGMAKER_KING`); other Reigning allies (`KINGMAKER_REGENT`) |
| **Crossing** | Kingmaker | Force damage to an enemy that enters Fallen while an ally Reigns within 9 m (`KINGMAKER_CROSSING_TECH`) |
| **Hubris** | Kingmaker | An enemy that reigned; its next Crossing deals one extra die (`KINGMAKER_HUBRIS`) |
| **The Court / Convene the Court** | Kingmaker | Offices named out of combat until the Long Rest (`Target_Arcana_Util_Group_ConveneTheCourt`, `COURT_*`): King's Hand, Lord Commander, Master of Healing, Master of Laws, Master of Secrets, Master of Coin, Master of Ships |
| **Tyche · Nemesis · Aspect of Anticipation** | Kingmaker | Awakening tiers I · II · III (goal: Crossings) |
| **Villain** | Lionheart | The enemy with the highest maximum HP; the Lionheart's target until it dies or leaves (`LIONHEART_VILLAIN`) |
| **Courage** | Lionheart | Gained by standing in the Villain's reach or being attacked by it; spent by card prices (`LIONHEART_COURAGE_1…7`) |
| **Lion · Maiden** | Lionheart | The two forms: steel (damage, reduction) and open hands (control, the Villain's penalty against others) |
| **Lion's X / Maiden's X** | Lionheart | The two sides of each card container (Claw / Grip, Pounce / Shelter, Rend / Throw, Roar / Seal, Fang / Palm) |
| **The Nemean Lion · The Hydra · Aspect of Courage** | Lionheart | Awakening tiers I · II · III (goal: Courage spent) |
