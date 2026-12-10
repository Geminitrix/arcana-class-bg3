---
id: 26.01/Veilwalker
owner: Balance Designer
source: 21.04/Veilwalker/DECISIONS.md (DV1–DV46), DESIGN.md §4, §5, §10
reviewed: 2026-10-16 ARC-0019 — created (propagation, 00.08); the build's changes (DV18–DV30) below, values in 25; 2026-10-16 ARC-0020 — sizes approved (25), names patch drafted; no change; 2026-10-16 ARC-0021 — display name checked, no change; 2026-10-16 ARC-0020 — Task 0.5 prepared (Splinter on Command), no change; 2026-10-16 ARC-0020 — Tasks 0.6–0.7 prepared, no change; 2026-10-16 ARC-0020 — stage 1 applied (names in game), no change; 2026-11-25 ARC-0020 — level map v2 (DV35); 2026-11-25 ARC-0020 — build kit checked, no change (game unchanged); 2026-11-25 ARC-0020 — DV36 (Osiris goals) checked, no change; 2026-11-25 ARC-0036 — DV37 (ids renamed), no change; 2026-12-09 ARC-0020 — DV38–DV46 and the built game: Eidolon one Double, the free Eidolon and Whispers, Telepathy back, Splinter 4 m (section "ARC-0020 as built"); 2026-12-10 ARC-0045 — DV47 (another Arcana's spells never burst her Seed): no change
---

# 26.01 · Resource audit — The Veilwalker

| Resource | Sources | Sinks | Recharge | Balance | Risk | Action |
|---|---|---|---|---|---|---|
| Woven Spell Slots (PC: Threads) | Class level | Eidolon, Seed of Doubt (level 1); Binding Falsehood, Veiled Prison (2); Veilstep, Withdraw, Mirrored Spell, Ready: Which One? (3); Marionette, Grand Deception (5) | Long rest (base class) | No refund loop: nothing returns a slot | — | None |
| Threads (PC edition only) | Deck economy (base class) | Every card; Malicious Whispers is a level-0 card | Per combat (deck) | As the base class | — | None |
| **Doubles** (the Presence resource) | Eidolon (one at any slot, DV38; free once a turn from 7, twice from 12, DV39), Veilstep (1), Grand Deception (to the cap) | Splinter, an enemy hit or area, Dismiss, the cap (oldest goes), Ready: Which One?, The Veil Lifts | Combat end, Long Rest or her death clears them | Each Double costs part of a card and gives +1 AC and one action a turn while it lives | Five Doubles = five extra actions a turn; the brake is that any hit ends one | Watch (`22.05`) |
| **Doubt** (on enemies) | Every lie believed: a Double destroyed by an enemy, a Splinter, a Seed bursting, Malicious Whispers on a Seeded target; Grand Deception; Which One? | Deluded at the third stack (stacks reset); time | Expires after a few turns, refreshed by each stack | A counter, not a currency: nothing of hers is spent on Doubt | Chains end: Doubles are finite, Deluded resets, Two Pillars once per turn (DESIGN §4.6) | None |
| **Seed** (on enemies) | Seed of Doubt, Reflected Seed, Two Pillars (Tier II) | Her next Arcane spell damage on the target; The Veil Lifts | 6 turns | One burst per Seed | Twice-Told on Seed of Doubt lays a second Seed in the same turn | Watch |
| Veiled Prison | Card | 1 cast | Once per Short Rest, Unique | — | — | None |
| Marionette · Grand Deception | Cards | 1 cast each | Once per Long Rest, Unique | Capstone budget | — | None |
| The Veil Lifts | Tier I Awakening | 1 cast | Once per combat | Spends every Double and Seed at once | — | None |
| Ready: Which One? | Tier III (reaction resource `ArcanaReactWhichOne`) | 1 trigger | Once per round | Spends a Double for a miss | Competes with vanilla reactions | None |
| Unveil | Two Truths → Unveil passive (level 9) | A Double's action | Once per round across all Doubles | — | — | None |

## Action economy (today's game)

| Slot | Users | Conflict |
|---|---|---|
| Action | Her cards; each Double's own action on its own turn | Normal choice of the turn |
| Bonus Action | Withdraw (6+), Mimic (7+) | Rarely the same turn; acceptable |
| Reaction | Ready: Which One? (Tier III) | Competes with vanilla reactions |
| Concentration | Friends (below slot 6), Veiled Prison, Marionette | Two control cards share Concentration — a real choice |

## After the ARC-0019 build (DV18–DV30, approved 2026-10-16)

| Resource | Change |
|---|---|
| **Doubles** | New sink at level 4: *Splinter on Command* (bonus action, DV24, DV35) — spend a body now or keep its AC and its turn. At Tier III a Double destroyed by an enemy also splinters, wider (DV21): every loss becomes a burst |
| **Doubt** | Grand Deception gives Doubt per Double already near each enemy instead of a flat amount (DV22): the Doubles placed before the ultimate are its fuel |
| **Tier III** | No ability bonus; the power is the Tier III burst (DV21) |
| **Utility** | Telepathy leaves (DV26); Friends stays at level 1, Faceless moves to level 2 (DV35) |

| Slot (after the build) | Users | Conflict |
|---|---|---|
| Bonus Action | Splinter on Command (4+) — a deck card, in hand only some turns on PC (DV32), Withdraw (5+), Twice-Told (6+) | Three options from level 6 — a real choice each turn; watch that Splinter on Command is not always the answer (V1) |
| Reaction | Ready: Which One? (Tier III) | As today |

## ARC-0020 as built (DV38–DV46, played 2026-12-09)

| Resource | Change |
|---|---|
| **Doubles** | Eidolon summons one Double at any slot (DV38). *Twice-Told: Eidolon* makes the first Eidolon each turn cost no action from level 7, the first two from level 12 (DV39, DV46): the slot still pays, so bodies come from tempo, the cap (3 / 4 / 5) stays the brake. Veiled (Tier I) gives doubting enemies Advantage against the Doubles (DV42): they fall faster and each loss plants Doubt |
| **Action** | *Twice-Told Whispers* (level 8): the first Malicious Whispers each turn costs no action (DV44) |
| **Splinter** | 4 m always; Tier III no longer widens it (DV43) |
| **Utility** | Telepathy is back at level 1 (DV40) |

| Slot (as built) | Users | Conflict |
|---|---|---|
| Action | Her cards; up to two free Eidolons (7+, 12) and one free Malicious Whispers (8+) a turn; each Double's action | The free casts widen the turn, they do not replace a card |
| Bonus Action | Splinter on Command (4+), Withdraw (6+), Twice-Told (6+) | As after the ARC-0019 build |
| Reaction | Ready: Which One? (Tier III) | As today |
