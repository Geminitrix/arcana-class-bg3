---
id: ARC-0043
title: "Lionheart: the Owner's Toolkit pass after Done (icons, Shelter's movement on the ally)"
type: chore
epic: EPIC_Rework_Subclasses
subclass: lionheart
status: done
owner: Mod Engineer
implementation: owner
priority: should
value: 2
effort: 1
inputs: [the game's Stats and loca (Toolkit save of 2026-12-09, synced to 51), Owner's message of 2026-12-09]
outputs: [80/82_Automation/stats/gen_lionheart.pl, 21.04/Lionheart/DECISIONS.md (LH96), 21.04/Lionheart/DESIGN.md, 23.02/Lionheart/SPL_PounceShelter.md, 05.02/Lionheart.md, 55/SPEC_ARC-0009.md]
blocked_by: []
sprint: S01
created: 2026-12-09
---

# ARC-0043 · Lionheart: the Owner's Toolkit pass after Done

**Goal:** the Owner's Toolkit edits of 2026-12-09 are written down and reproduced by the generator, and *Maiden's
Shelter* says what it now does: the 9 m of movement go to the pulled ally.
**Intent:** the Lionheart's sources (generator, design, spec) keep matching the game after its QA closed.

## What the Owner changed (read from the Toolkit save, 2026-12-09)

| Area | Change |
|---|---|
| *Maiden's Shelter* (all 6 slot levels) | `ApplyStatus(SELF,LIONHEART_SHELTER_STRIDE,100,1)` → `ApplyStatus(LIONHEART_SHELTER_STRIDE,100,1)`: the ally gets the movement. The status ticks at the end of its owner's turn, so it lasts until the end of the ally's next turn. |
| Icons | Every card, side, form, Villain, ward, Pounce, Grip, Seal, Closed Jaws, Stride and Infinity status, and the passives Drawing Steel, The Garland I/II, One Beast, Stand Before the Beast, The Ordeal |
| *Infinity* | Tiger Totem rage cast (animation, prepare and cast effects, sounds), flag `Temporary`, `Sheathing DontChange` |
| *Lion's Claw*, *Rend*, *Fang*, *Judgement* | written out instead of `using Target_MainHandAttack` (dual-wield fields, melee cursor, VFX); *Judgement* gets the Divine Smite cast and radiant VFX |
| Cards | `MemoryCost` removed from the Lionheart's cards (and from the Heartsong's and Kingmaker's drawn spells, which aren't this ticket) |
| `Sheathing` | Seal, Palm, Throw, Strangle, Turn the Blow `Sheathed`; Roar `Melee` |

## The Shelter text (applied by ARC-0044)

In `Mods/AspectClass_9d734fbd-cb67-95c0-e2c9-46f05fe2f8a7/Localization/English/english.xml`, replace the line of
`hbaf3d453gadf6g7be6g0bc7g17a3c85b93a5`:

```xml
  <content contentuid="hbaf3d453gadf6g7be6g0bc7g17a3c85b93a5" version="4">Pull an adjacent ally [1] behind you, out of harm's way. Their movement speed increases by [2] until the end of their next turn.</content>
```

The status text (`h0faaef30…`, "Movement speed increased by [1].") already reads right on the ally.

## Criteria

- [x] `gen_lionheart.pl` reproduces the game: `cmp_gen` shows only the Shelter text (until pasted), trailing `;` the
      Toolkit adds, and the known false positives (Pounce `SpellAnimation`/`AnimationIntentType` via `using`, Roar intent)
- [x] LH96 in DECISIONS; DESIGN, SPL_PounceShelter, SPEC_ARC-0009 and 05.02 say the ally gets the movement
- [x] The Shelter text in the game: handed to **ARC-0044** (Claude applies it under `[fechado] ARC-0044`, at the Owner's request)

## Log

- 2026-12-09 — Opened from the Owner's message ("changed the icons; Shelter's movement bonus now goes to the ally, not
  the Lionheart, so the description must change"). Synced the game to 51 and compared the Toolkit save with the last
  commit field by field. The generator got an `%OWNER` table with every field the Owner changed today (icons, Infinity,
  the written-out weapon attacks, `MemoryCost`), the Shelter change in its code, and two older game edits it still
  lacked: the Throw's `OriginToTarget` (ARC-0042) and the Pounce text without "Opportunity Attacks" (ARC-0041).
  `cmp_gen`: 0 missing; what's left is the list in the first criterion. The Calm's new text (Windborn, ARC-0035 A.12)
  copied into 32.01/Windborn.md.
- 2026-12-09 — The Owner asked Claude to make the text change: moved to ARC-0044 (script ready and tested, waits for `[fechado] ARC-0044`). **Done** here: the Toolkit pass is recorded, the generator follows the game, LH96 propagated, `check_propagation` OK.
