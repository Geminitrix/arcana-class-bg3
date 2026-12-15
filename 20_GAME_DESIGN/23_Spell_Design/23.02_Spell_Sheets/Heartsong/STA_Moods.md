---
id: 23.02/Heartsong/STA_Moods
owner: Spell Designer
game_id: MOOD_SERENE … MOOD_ANNOYED
design: 21.04/Heartsong/DESIGN.md §5.2
reviewed: 2026-10-16 ARC-0014 — R49–R68 (design approved, build pending); 2026-10-16 ARC-0021 — display name checked, no change; 2026-12-15 ARC-0046 — growth at 4 and 8 (R83)
---

# Moods (MOOD_*) — status family

**Intent:** A mood changes a number and waits for the next Surge.

**Rules in words:** 5 turns, StackId MOOD (one at a time). Using a mood spends it (R49). Apprehensive's die grows at levels 4 and 8 (R62, R83; the game: 5 and 9). Each mood's text lists what each emotion would make of it (R64).

| | |
|---|---|
| Gained at | level 1 |
| Cost / resource | — |
| Numbers | `25.03_statuses/STA_Heartsong_States.yaml` |
| In game | R1–R48 built and passed (ARC-0002); R49–R68 approved 2026-10-16 (ARC-0014) — build pending |
