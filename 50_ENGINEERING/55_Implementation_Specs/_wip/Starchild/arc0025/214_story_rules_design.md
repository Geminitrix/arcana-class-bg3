# ARC-0025 — Starchild: card rules to the Story (design, 2026-12-13)

## Intent

The Owner (2026-12-13): several Starchild spells have long `SpellProperties` lists and are hard to read and edit in
the Toolkit. Move each shared mechanic to a goal, as the other subclasses do, and keep the spells short.

## Decided by the Owner

- **Heals stay in the spells**: the base heal, the mark bonus (Dusk / Nightfall / Dawn), Daystar, Light in the Dark,
  Tier III's focused heal. Osiris cannot roll a heal; moving them would split each heal into two numbers.
- **The spell keeps reading the mark**: the two `IF(<mark>):ApplyStatus(STARCHILD_ANSWERED_<M>_TECH,100,0)` lines
  stay. They read the mark before the heal can lift it (proven in game; a goal read lost answers in round 3).
- Everything else that repeats moves to goals.

## Approaches considered

1. **Spell reads the mark, goals do the rest** — chosen. No engine risk; each crowded spell drops to about 6–8 lines.
2. Goal reads the mark too (one tech line per spell) — needs a Toolkit probe of event order; round 3 showed the
   heal's `HitpointsChanged` can arrive first. Rejected by the Owner.
3. Cast events per card, as Outpouring does — Hesperus is cast by `UseSpell` from its interrupt (no cast events) and
   area cards heal many allies; status triggers work for every card. Not used for the new cards.

## What moves

| Mechanic | Today | After |
|---|---|---|
| **Her first heal of the turn** (Tier II Starfall; Tier III the other two Starfalls, the Tide, the Eclipse spill; the `STARCHILD_FIRST_HEAL_TECH` gate) | 8 lines in each child of Cleansing Rain (15), Rekindle (12), the 3 Hesperus heals | the spell applies one hidden `STARCHILD_HEAL_TECH_<N>` (N = the slot level its riders use today) on the ally; `ARCANA_Starchild_Outpouring` answers it with the same rules Outpouring uses (one proc for both) |
| **The Great Star's level dice** | 10 lines (5 level bands × Dusk/Nightfall) | five answer spells (`_Answer`, `_Answer_5`, `_7`, `_9`, `_11`); `ARCANA_Starchild_TheGreatStar`, which already casts it, picks by her Arcana level |
| **Cleansing Rain's short list** (Poisoned, Disease, Paralyzed, Blinded, Astarion's Weak) | 5 `RemoveStatus` in each child and each spill | one status `STARCHILD_RAIN_PURGE` (OnApplyFunctors), like `STARCHILD_RAIN_CLEANSE` for the full list |
| Awakening count | already in the goal (`PROC_ARCANA_Starchild_Answered`) | unchanged |

Not touched: Outpouring (already in the Story), Elpis' Jar and Flare (only heals and the two answer lines),
Lantern, Tether, the cleanse/Moondew statuses (one line each).

## Rules kept exactly

- The rider set: Tier II → the Hymn's Starfall (`_12` from level 12); Tier III → the other two Starfalls (`_12`), the
  Tide (not the Moon child), the Eclipse spill (not the Sun child; the Sun child keeps its own spill). The Hymn comes
  from her active Hymn status; N from the tech status.
- First heal per turn: the first heal tech seen in her turn wins (area cards: the first ally, as today).
- Hesperus off her turn: same gate as today (`STARCHILD_FIRST_HEAL_TECH` on her).

## Left to the build

- Exact N per card (read from today's `TIDE_k` / `ECLIPSE_SPILL_TECH_k`), the statuses' durations in seconds
  (2 turns = 12.0), the generator (`215_mk_story_rules.pl`, from the 51 copy), QA cases replacing the ones that read
  the riders in the spells, the SPEC section.
- Risk: a status applied by the goal lands a moment after the heal (the Starfall statuses only matter on the ally's
  next hit; the spill is already cast by the goal).
