---
source: 51 Progressions (dump_progression.pl, 2026-10-17) · 21.04/Lionheart/DESIGN.md · DECISIONS.md (LH1–LH78)
synced_at: 2026-10-17 (ARC-0027 propagation); 2026-12-07 ARC-0009 (LH77 level map), LH78 (upcast)
state: synced
---

# 🦁 The Lionheart — VIII · Strength · Aspect of Courage

**Designed, not built** (work flow stage 4: design and balance pass approved, build kit ready — `SPEC_ARC-0009`, `QA_ARC-0009` — 2026-12-07; ARC-0009). Frontline
duellist: the enemy with the highest maximum HP is the **Villain**; standing in its reach builds **Courage**, spent by
cards with a price; every card has a **Lion** side (steel, damage) and a **Maiden** side (open hands, control). Casts with
INT, secondary STR. Design: `21.04/Lionheart/DESIGN.md`; progression as designed: `21.03/Lionheart.md`.

## In the game today
The slot is the progression **Lionheart** (`7643bf5a-62fa-44c4-ab73-572e655554d2`, internal name kept, LH1), levels 1–12.
It grants only a placeholder copy of the **Heartsong level-1 kit** (WIS/CHA saves, light armour, Emotional Alchemy,
Empathic Sight, Weave Surge: Joy / Trust / Fear, Heartstring, Emotional Overload). Not in the published version 3.1.0.28.

## Depth audit (2026-10-15, design; updated 2026-10-17)
Against `21.04/_SUBCLASS_STANDARD.md` §3.

| Question | State | Evidence / what is still due |
|---|---|---|
| I1 fun | ⚠️ | Not played — tests in `61.02/Lionheart/QA_ARC-0009.md` after the build |
| I2–I6 | ✅ | Stand before the beast; the champion archetype; Courage as approach (Rachman); axis Courage (free); names from the card and Heracles' Labours |
| S1–S6 | ✅ | Card read literally; Heracles; Rachman; Garen, Jarvan IV, Seiya / Naruto; aikido |
| W1–W2 | ✅ | Class sentence (LH74); Seal, Garland, Infinity, The Twelfth Labour carry the Weave |
| M1–M6, K1–K6 | ✅ | One rule (Stand Before the Beast); something at every level 1–12, the forms in ranks at 1, 4, 8 (LH77); ultimate Strangle the Lion; cantrip and Bonus Action at 1 |
| B1–B4 | ❌ | Numbers set by the balance pass (2026-12-07): `25` (`FEAT_Lionheart_*`, `SPL_Lionheart_*`), verdicts in `22.05/Lionheart.md`; to confirm in playtest |
| T2 proven | ⚠️ | Vanilla patterns found for most rules (DECISIONS T2 findings); open: Maiden AC in light armour, a status holding `Sheathing`, Turn the Blow into Prone |
| D1 Identity Sheet | ⚠️ | Aspect VFX open |
| D2 sources agree | ⚠️ | Documents propagated 2026-10-17; the game still holds the Lionheart placeholder until the build |

## Open
SPEC_ARC-0009 and the Toolkit guides (the Owner types the build, OR-11) ·
Aspect VFX · the Palerider's rework loses Bleeding / Gaping Wound / Hamstring to the Lionheart's vocabulary.
