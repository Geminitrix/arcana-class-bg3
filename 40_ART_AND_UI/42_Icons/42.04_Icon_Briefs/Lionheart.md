---
id: 42.04/Lionheart
owner: Icon Artist
source: 21.04/Lionheart/DESIGN.md §2, §6–§8, §11; 31.02/Lionheart.md
reviewed: 2026-10-17 ARC-0027 — created (propagation, 00.08); 2026-12-07 ARC-0009 — LH77 (level map v2) checked, no change; 2026-12-07 ARC-0009 — LH78 (card levels, upcast) checked, no change; 2026-12-09 ARC-0040 — LH88: the Awakening uses the standard Action_Mag_SpellSlotRestoration icons in the game; tier names in the Awakening row; 2026-12-09 ARC-0041 — LH92 (every side enters its form; Shelter's movement is a status) checked, no change; 2026-12-09 ARC-0042 — LH93 (Strangle grants Second Edge at once, the Lion reduces throws, Turn the Blow cast by the Lionheart, Grip one entry, Wear the Hide on a hook) checked, no change; 2026-12-09 ARC-0042 — LH94 (One Beast, Palm holds the jaws shut, Fang 5d8, Judgement 10d8) and LH95 (Palm single-target, Wear the Hide to the next turn; QA_ARC-0009 passed, done) checked, no change; 2026-12-09 ARC-0043 — LH96: the Owner picked vanilla icons for the whole kit in the Toolkit (list in ARC-0043); these briefs for custom art stand; 2026-12-09 ARC-0044 — the Shelter text script in _wip (LH96, no new decision) checked, no change
---

# 42.04 · Icon briefs — The Lionheart

**State today:** not built. The game's subclass icon is `Lionheart.DDS` (matching the ClassDescription `Name` *Lionheart*, which
stays, LH1); whether that art fits the Lionheart is the Owner's call. No spell has an icon yet — at the build each card
borrows a vanilla icon unless these exist.

**Family style:** the Strength card — a woman's open hand and a lion's head, a garland of flowers, the lemniscate — in Heart
Crimson `#d7263d` / `#ff5a6e`. Lion sides: steel and claws; Maiden sides: an open hand on the same subject.
Pipeline: source `42.01` → PNG `42.02/features/the lionheart/` → DDS BC7 `42.03`; origin in `00.06/ASSET_ORIGIN_REGISTER.md`.

| Icon | For | Subject · symbol | Palette | Priority |
|---|---|---|---|---|
| ICO_Lionheart_Subclass | Subclass (4 ClassIcons sizes) | The woman closing the lion's jaw, the lemniscate above | Crimson + gold | **1** |
| ICO_Lionheart_Villain · Courage | Statuses Villain and Courage | A crimson mark over a beast's head · a heart with a lion's mane | Crimson | **1** |
| ICO_Lionheart_Lion · Maiden | Form statuses | A drawn blade · an open hand | Crimson / ivory | **1** |
| ICO_Lionheart_StrangleTheLion | Ultimate | Two hands closing a lion's jaw | Crimson, gold | **1** |
| ICO_Lionheart_Awakening | 8 - Strength: Awakening and its tiers (Wear the Hide, Many Heads, The Twelfth Labour; in the game now: `Action_Mag_SpellSlotRestoration`, `_1`–`_3`, the Awakening standard) | The Strength card glowing, one Labour per tier (lion hide, hydra heads, a gate to Hades) | Gold + crimson | 2 |
| ICO_Lionheart_Infinity | Aspect card | The lemniscate binding a hand and a claw — card art style | Gold | 2 |
| ICO_Lionheart_LionsJudgement | Capstone | A blade falling like a sentence, scales behind | Crimson + steel | 2 |
| ICO_Lionheart_ClawGrip · PounceShelter · RendThrow · RoarSeal · FangPalm | The five containers and their sides | Lion side / Maiden side on one subject: claw / gripped leg · leap / sheltering arm · rending blade / throw · roar / sealed mouth · fang / open palm on a wrist | Crimson / ivory | 3 |
| ICO_Lionheart_Passives | Stand Before the Beast, Drawing Steel, The Garland I · II, Second Edge, The Ordeal | Feet planted before a beast · a half-drawn sword · a garland · a second blade · a fallen ally and a raised blade | Crimson | 3 |

Priority 1 = what the player reads every turn (the Villain, Courage, the form) and the subclass icon.
