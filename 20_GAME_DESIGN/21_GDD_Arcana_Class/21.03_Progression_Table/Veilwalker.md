---
id: 21.03/Veilwalker
owner: Lead Class Designer
source: 21.04_Subclasses/Veilwalker/DESIGN.md §9 (DV23, DV35, DV38–DV46)
reviewed: 2026-10-16 ARC-0019 — written with the spread map (DV28) and the new names (DV29); build pending; 2026-10-16 ARC-0020 — sizes approved (25), names patch drafted; no change; 2026-10-16 ARC-0021 — display name *Veilwalker* (DV33); 2026-10-16 ARC-0020 — Task 0.5 prepared (Splinter on Command), no change; 2026-10-16 ARC-0020 — Tasks 0.6–0.7 prepared, no change; 2026-10-16 ARC-0020 — stage 1 applied (names in game), no change; 2026-11-25 ARC-0020 — level map v2 (DV35): every level carries something; 2026-11-25 ARC-0020 — build kit checked, no change (game unchanged); 2026-11-25 ARC-0020 — DV36 (Osiris goals) checked, no change; 2026-11-25 ARC-0036 — DV37 (ids renamed), no change; 2026-12-08/09 ARC-0020 — DV38–DV46 (one Double per Eidolon, Telepathy back, The Veil: Double, Twice-Told: Eidolon at 7 and 12, Twice-Told Whispers at 8, Pomegranates) and the built game; 2026-12-10 ARC-0045 — DV47 (another Arcana's spells never burst her Seed): no change
---

# 21.03 · Progression — The Veilwalker (levels 1–12)

What each level grants **on top of the base class** (`21.03/Arcana.md`). **Design DV1–DV46, built in the game and played (ARC-0020,
QA_ARC-0020, 2026-12-09).** Numbers:
`25_Master_Data` (`*_Veilwalker_*`). Cards by in-game name; ids in `23.02_Spell_Sheets/Veilwalker/`.

| Level | Passives | Cards and features | Why here |
|---|---|---|---|
| **1** | The Veil · The Veil: Double (DV41) | Eidolon · Malicious Whispers *(cantrip)* · Friends · Telepathy *(utilities, DV40)* · the Doubles' Splinter and Dismiss | The mechanic plays from level 1: bodies to keep or spend, Doubt on enemies |
| **2** | — | Seed of Doubt · Faceless *(utility cantrip)* | The lie planted now that bursts later; Malicious Whispers' Seed rider becomes usable; the false face out of combat |
| **3** | Tier I Veiled · 2 - The High Priestess: Awakening | Veiled Prison · Aspect card The Veil Lifts (Tier I) | Doubt pays off: the first payoff at 2+ Doubt is taught when it is usable |
| **4** | — (+ feat) | Splinter on Command (Bonus Action, a deck card — DV32) | The Double's rank 2: spend a body when she chooses; one predictable button beside the feat (DV35) |
| **5** | Two Truths | Binding Falsehood · the Doubles' Reflected Seed and Reflected Falsehood | The Doubles cast her spells at vanilla's level-5 spike; the Falsehood arrives with its reflection |
| **6** | — | Veilstep (+ Withdraw) · Twice-Told (Bonus Action) | She leaves herself behind and tells it twice — *Twice-Told: Veilstep* exists from the start |
| **7** | Tier II Two Pillars · Twice-Told: Eidolon | — | Deluded spreads the Seed; the first Eidolon each turn costs no action (DV39) |
| **8** | cap 4 · Twice-Told Whispers (+ feat) | — | The Double's rank: a fourth body, announced on the level-up (DV35); the first Malicious Whispers each turn costs no action (DV44) |
| **9** | Unveil | Marionette | The Double becomes her; the enemy becomes hers |
| **10** | — | Mirrored Self (one more target; from a Double is deferred, DV25) · Mirrored Spell | The mirror level: her twin spell from a Double, their spell as her own |
| **11** | — | Grand Deception (capstone and ultimate, level 5 card) | The whole field is a lie she placed |
| **12** | Tier III Pomegranates · cap 5 | Ready: Which One? | The lie explodes: a Double an enemy destroys bursts by itself (4 m, DV43, DV45); the first two Eidolons each turn cost no action (DV39, DV46) |
| 13–20 | Reserved (expansion module, `21.07`) | | |

Eidolon summons one Double at any slot (DV38). Telepathy is back at level 1 (DV40, reverses DV26).
