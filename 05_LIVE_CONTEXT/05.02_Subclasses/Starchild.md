---
source: 51 (Progressions, Lists, Stats, Story goals ARCANA_Starchild_* and ARCANA_Aspect_Star, CardDB.lua) · 21.04/Starchild/DESIGN.md · DECISIONS.md (SC0–SC53) · SPEC_ARC-0025
synced_at: 2026-12-15 (ARC-0025 built and played: QA_ARC-0025 89 / 89; the Owner's Toolkit edits synced; the playtests' cooldowns come back with 220_hymn_cooldown.patch)
state: synced
reviewed: 2026-12-15 ARC-0025 — rewritten for the built rework (DoD); the 3.1 kit this file described has left the game
---

# 🌟 The Starchild — XVII · The Star · Aspect of Hope

**Implemented — done (levels 1–12, ARC-0025, 2026-12-15):** the Owner played `61.02/Starchild/QA_ARC-0025.md` whole
(87 pass, 2 skipped). English only. Not in the published 3.1.0.28, which still carries the 3.1 kit.
The Arcana who **heals**. Each long rest she sings a **Hymn** — Stars (focused), Sun (radiant, spills to the party) or
Moon (a tide over turns) — and every card has one child per Hymn. An ally below ½ HP falls into **Dusk**, below ¼ into
**Nightfall** (from level 4); her heal on a marked ally **answers** it and heals more, a Nightfall answered is a
**Dawn**. Her question each turn is **Timing**. Casts with INT, secondary WIS. Design: `21.04/Starchild/DESIGN.md`;
progression as designed: `21.03/Starchild.md`. Progression `464a3bfd-859a-43d5-a20d-d6a9270ce6eb`.

## Chassis
Saves WIS, CON · Light and Medium armour, Shields · Clubs, Daggers, Javelins, Maces, Quarterstaffs, Sickles, Spears ·
skill list *The Shaman* (4 + 2 Expertise) · preset STR 8 DEX 13 CON 15 INT 10 WIS 15 CHA 10 · Druid sound set.

## Progression in the game

| Level | Gained (list "Starchild Level N" or passive) |
|---|---|
| 1 | *Sing a Hymn* (Stars · Sun · Moon; *Unsung* until she sings) · *Dusk* · *Comet* · *Outpouring* rank I |
| 2 | *Lantern* · *Hesperus* |
| 3 | *17 - The Star: Awakening* · Tier I *First Star* (*Undying Hope*, creates *The Great Star*) · *Cleansing Rain* |
| 4 | *Nightfall* (Outpouring rank II, Dawn) |
| 5 | *Rekindle* |
| 6 | *Halo* · *Guiding Light* |
| 7 | Tier II *Starfall* · *Elpis' Jar* (ultimate, once per combat) |
| 8 | *Light in the Dark* (Outpouring rank III) |
| 9 | *Tether* · *Stillness* |
| 10 | *Long Twilight* · *Flare* (once per combat) |
| 11 | *Dawnbringer* (capstone, once per long rest) |
| 12 | Tier III *Eclipse* (Starfall one turn longer) |

## How it works in the game
- **Hymns** — `Target_Arcana_Util_Gen_SingAHymn` (once per long rest; a bonus action in combat while *Unsung*);
  `STARCHILD_HYMN_STARS / _SUN / _MOON` lock the children of the other two lights (goal `ARCANA_Starchild_Hymns`).
- **Marks** — `STARCHILD_DUSK`, `STARCHILD_NIGHTFALL` (one stack), read by goal `ARCANA_Starchild_Dusk` on every HP
  change, in and out of combat, for the whole party; a line reached counts; a mark ends by rising above the line or
  being Downed, not by an answer. `STARCHILD_DAWN` shows on the ally while her heal on them is a Dawn.
- **Answers** — the heals read the mark in Stats; riders, spills and bursts run in one goal per feature (Outpouring,
  Comet, Hesperus, Cleansing Rain, Rekindle, Guiding Light, Light in the Dark, Long Twilight, Dawnbringer, The Great
  Star) and the Awakening in `ARCANA_Aspect_Star` (the first heal of her turn carries the Tier II / III riders).
- **Awakening** — answered marks (Dusk 1, Nightfall 2), goals 3 / 5 / 8; First Star (*Undying Hope*: the first ally who
  would fall stays at 1 HP with the deepest mark she knows; *The Great Star* card), Starfall (the healed ally's next
  hit Dazzles / Burns / Undertows by Hymn), Eclipse (the three shapes and conditions at once).
- **Cards** — every card a container with a Stars / Sun / Moon child (Target containers, as `Target_Arcana_Drawn_Gen_Comet`), the Hymn's child
  unlocked; upcast `_N` variants by slot level. Sizes: `25_Master_Data` (`*_Starchild_*`).

## Open
- The other 15 languages still carry the 3.1 strings; the loca pass and the English polish come with ARC-0006.
