---
id: 26.01/Heartsong
owner: Balance Designer
source: 21.04/Heartsong/DECISIONS.md (R1–R48), DESIGN.md §4.4, §6, §7, §9
reviewed: 2026-10-16 ARC-0014 — R49–R68 (design, build pending) added below; 2026-10-16 ARC-0021 — display name checked, no change; 2026-12-09 ARC-0038 — subclass names (DECISIONS reworded by the rename, no new decision) checked, no change; 2026-12-15 ARC-0046 — bands 1/4/8 (R83); refund in its own goal (R76), same economy; 2026-12-15 ARC-0046 — R83 note (the Owner confirmed the UI passives for the ranks), no change; 2026-12-15 ARC-0046 — R84 (Design and Narrative gates passed, ids of DESIGN §13.3 approved), no change; 2026-12-15 ARC-0046 — stage 0 outputs in 55/_wip (the generator, no design change); 2026-12-15 ARC-0046 — stage 1 applied (the generator keeps four Toolkit edits; no design change); 2026-12-15 ARC-0046 — R85 (Awe does not stack), nothing here to change; 2026-12-17 ARC-0046 — R88 Heartstring in the bonus action row
---

# 26.01 · Resource audit — The Heartsong

| Resource | Sources | Sinks | Recharge | Balance | Risk | Action |
|---|---|---|---|---|---|---|
| Woven Spell Slots (PC: Threads) | Class level; **refund** when a Surge causes a reaction (R16) | Weave Surges (level-1 cards, upcast for targets), Emotional Contagion and Ready: Compassion (level 3), Shared Heart (level 5) | Long rest (base class) | A reaction refunds one slot, **once per turn**; a reaction needs a mood, which needs an earlier Surge that paid → net cost ≥ 1 slot per reaction pair | No engine: the cap per turn and the paid setup prevent A → B → A | None |
| Threads (PC edition only) | Deck economy (base class) | Every card; Temper and Heartstring 1 Thread (level-0 cards, R45) | Per combat (deck) | As the base class | — | None |
| **Overload meter** | +1 per peak that lands, +2 per reaction (Shared Heart counts once, R19; The Two Cups adds nothing, R38) | *Overloaded* ending (character-level turns) or Emotional Overload (level 5+, Bonus Action) | **Never resets on its own** — carries over between combats (R31) | Fills in ≈ 4 turns at every level (size 3 × slot level + 2) | **Accumulates across a day** → Emotional Overload up to ≈ 3–4 times per day (see `22.05/Heartsong.md`) | Watch in the day-long playtest |
| *Overloaded* (cost of a full meter) | Full meter | Time (character-level turns) or Emotional Overload | — | Silenced + Psychic each turn: a real cost before level 5; after 5 the release is instant | Before 5 a long silence can waste a fight — intended pressure (R29) | None |
| Shared Heart | Card | 1 cast | Once per long rest, Unique | Capstone budget | — | None |
| The Two Cups | Tier I Awakening | 1 cast | Once per combat | Field-wide Catharsis, no Overload | — | None |
| Ready: Compassion | Card (reaction resource `ArcanaReactCompassion`) | 1 trigger | Once per round, until combat ends | Reaction slot | Competes with vanilla reactions | None |
| Harmony's free Surge | Tier II | 1 Surge without action | Once per turn | +1 Surge per turn after it wakes | Strong (see `22.05`) | Watch |

## Action economy

| Slot | Users | Conflict |
|---|---|---|
| Action | Weave Surges, Heartstring, Emotional Contagion, Shared Heart, The Two Cups | Normal choice of the turn |
| **Bonus Action** | Temper (3+), Emotional Overload (5+, only while Overloaded) | Rarely on the same turn: Emotional Overload only when the meter is full. Acceptable |
| Reaction | Ready: Compassion; peaks Trust and Anticipation give reactions to **other** creatures | None for the Heartsong |
| Concentration | Emotional Contagion only | None |

## After the ARC-0014 build (R49–R68, approved 2026-10-16)

| Resource | Change |
|---|---|
| **Moods** | A used mood is spent — by a reaction, Intensify or Temper (R49); only a peak that fades on its own leaves one. No self-renewing mood remains |
| **Intense emotions** | Once per creature per fight (R50): a marker cleared at combat end |
| **Overload meter** | When a fight ends it settles to half (R53) — the carry-over exception with its three answers (`DM-B7`): ‹1–2› releases a day, the counter shows out of combat, the first and fourth fights differ by at most half a meter. Waking Tier III fills it (R56) |
| ***Overloaded*** | No silence; a flat mental-save penalty and Psychic each turn by band 1/4/8 (R83; the game: 1/5/9); once per turn a landing Surge deals the same to an enemy (R51, R52, R67). Ends by time, by Emotional Overload, or at combat end. A trade, not a punishment |
| **Emotional Overload** | A level-1 slot spell with upcast variants, made free by a hidden passive (R66); its real cost is the full meter. Ranks by slot: 1–2, 3–4, 5–6 |
| **PC deck** | *Weave Surge* is one card holding 3 copies per emotion known (R55) — the same density as today's eight cards; Temper still 1 Thread |

| Slot (after the build) | Users | Conflict |
|---|---|---|
| Bonus Action | Temper (2+), Emotional Overload (1+, only while *Overloaded*), Heartstring (1+, R88 — ARC-0046) | Heartstring now competes with Temper and Emotional Overload, and leaves the action free for a Surge: a cantrip and a Surge in one turn (R88; watch in `22.05`) |
| Reaction | Ready: Compassion (10+) | Competes with vanilla reactions |
