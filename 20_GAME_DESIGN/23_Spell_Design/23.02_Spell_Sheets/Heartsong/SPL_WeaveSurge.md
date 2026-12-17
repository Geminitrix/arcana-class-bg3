---
id: 23.02/Heartsong/SPL_WeaveSurge
owner: Spell Designer
game_id: (new container — id per 33.03 at the build)
design: 21.04/Heartsong/DESIGN.md §7.1
reviewed: 2026-10-16 ARC-0014 — created (R54, R55); 2026-10-16 ARC-0021 — display name checked, no change; 2026-12-15 ARC-0046 — R70–R83 checked, no change; 2026-12-15 ARC-0046 — R83 note (the Owner confirmed the UI passives for the ranks), no change; 2026-12-15 ARC-0046 — R84 (Design and Narrative gates passed, ids of DESIGN §13.3 approved), no change; 2026-12-15 ARC-0046 — stage 0 outputs in 55/_wip (the generator, no design change); 2026-12-15 ARC-0046 — stage 1 applied (the generator keeps four Toolkit edits; no design change); 2026-12-17 ARC-0046 — R86–R88 where the sheet states them (Overloaded level + 1 turns, Surge targets 2/2/3/3/4, Emotional Overload a spell with rank III 3 m at slot 5, Heartstring a bonus action)
---

# Weave Surge — container (the eight emotions)

**Intent:** One button for the Heartsong's whole verb: open the wheel, choose the emotion.

**Rules in words:** A spell container whose spells are the emotions the Heartsong knows — Joy, Trust, Fear (1), Anticipation (2), Surprise, Sadness (3), Disgust, Anger (5). Each emotion keeps its own sheet (`SPL_WeaveSurge_<Emotion>`). Upcast: the container's variants list its children's variants (`gen_upcast_variants.pl` §1b, the Hemoplague pattern).

| | |
|---|---|
| Gained at | level 1 (grows at 2, 3, 5) |
| Cost / resource | Each emotion: Action · level-1 slot (PC: 1 Thread) · targets 2 / 2 / 3 / 3 / 4 with slots 2–6 (R88). PC deck: the container and its emotions are one card, **3 copies per emotion known** (an exception to 3 per card, R55) |
| Numbers | `25.03_statuses/STA_Heartsong_Peaks.yaml`, `25.03_statuses/STA_Heartsong_States.yaml` |
| In game | approved 2026-10-16 (ARC-0014) — build pending; today the eight emotions are separate cards |
