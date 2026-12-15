---
id: ARC-0046
title: "Heartsong standards pass: the audit from the game, the level map v2, the Awakening model, then the build and a new QA"
type: rework
epic: EPIC_Rework_Subclasses
subclass: resonant
status: in_progress
owner: Lead Class Designer
implementation: owner
priority: must
value: 5
effort: 4
inputs: [21.04/_SUBCLASS_STANDARD.md, 21.04/_SUBCLASS_REFINING.md, 21.04/Heartsong/DESIGN.md, 21.04/Heartsong/DECISIONS.md, 05.00, 05.02/Heartsong.md, ARC-0017 (closed, superseded), game files via 51 (Progressions dump, Stats, Story goals), DECISIONS of Windborn WB16, Veilwalker DV35/DV45, Lionheart LH77/LH78/LH85/LH88, Starchild SC37/SC43]
outputs: [21.04/Heartsong/REFINE_Heartsong_2026-12-15.md, 21.04/Heartsong/DECISIONS.md (R70+), then DESIGN.md, 25, 21.03/Heartsong.md, 55/SPEC_ARC-0046.md, 55/TOOLKIT_ARC-0046.md, 61.02/Heartsong/QA_ARC-0046.md, 05.02/Heartsong.md]
blocked_by: []
sprint: S01
created: 2026-12-15
---

# ARC-0046 · Heartsong standards pass

**Goal:** bring the Heartsong, as it is in the game today, to the standards the four finished subclasses follow (the
level map v2, the Awakening of standard §7.1, one Osiris goal per feature, ids v2), then build it and test it level by
level.
**Intent:** a level-up the player feels at every level 1–12 — something new and announced at each one, no dense
level — and an Awakening whose peak happens in a normal fight.

The Owner's call when closing ARC-0017 (2026-12-09): *"the Heartsong and the Palerider go through a mini rework (audit)
to the new subclass standards; everything related to them can become obsolete, a new QA will be written"*. The audit
starts from the game.

## Acceptance criteria

- [x] Audit from the game: `21.04/Heartsong/REFINE_Heartsong_2026-12-15.md` (findings F1–F10, level map options A/B/C)
- [x] Owner's verdict on every finding logged (R70–R78)
- [x] Open questions answered one per message, each logged as an R line: Tier III goal size (R79, 3 / 5 / 8), Tier III
      name (R80, The Golden Ewer), how the level-up announces (R81, UI-only passives), Emotional Overload one spell with
      its upcast variants (R82), the final level map (R83: growth at 4 and 8, Contagion at 10)
- [x] `DESIGN.md` rewritten to the result; propagation (00.08) — `21.03`, `25`, `32.01`, `05` and every artifact of the map — `check_propagation` OK (2026-12-15)
- [ ] Design gate and Narrative gate
- [ ] `SPEC_ARC-0046` and `TOOLKIT_ARC-0046` in implementation order (OR-5); `QA_ARC-0046` level by level, before the build
- [ ] Build typed by the Owner and verified (OR-11); `QA_ARC-0046` played levels 1–12
- [ ] Close: `05` updated, patch-notes line, `/fechar-ticket`

## Gates

- [ ] Design gate (`21.04/_SUBCLASS_STANDARD.md` §15)
- [ ] Narrative gate (`32.04`)
- [ ] DoD (`00.03`)

## Log

- 2026-12-15 — created. Audit from the game (dump_progression, Stats and Story goals of 51) against the four finished
  subclasses. The Owner answered every finding the same day (R70–R78): level map option A, the level-up announces what
  arrives, the Tier III goal goes down, the Awakening moves to §7.1, one goal per feature, `CompassionTrust` becomes
  `Inner`, documents follow the game, a new QA level by level. **Not adopted:** card level = the slot of the level it
  arrives (F4) — a card's level is its Thread cost on PC and follows its power; a spell-level audit comes later (R73).
- 2026-12-15 — Open questions answered (R79–R83): goals 3 / 5 / 8; Tier III *The Golden Ewer*; UI-only passives announce
  the new emotions and ranks; Emotional Overload stays one spell whose ranks are its upcast variants (the Owner: no
  container, no `ModifyNumberOfTargets`), so the level map was reopened and closed as R83 — growth steps at 4 and 8,
  Emotional Overload II / III at 5 / 9, Emotional Contagion at 10. Next: `DESIGN.md` rewritten to the result, then
  propagation.
- 2026-12-15 — `DESIGN.md` rewritten to the result (R70–R83 marked **(ARC-0046)** where the game still differs) and
  propagated through the whole map: `21.03` rewritten, `25` (`*_arc0046` keys: goals 3 / 5 / 8, bands 1 / 4 / 8),
  `32.01` regenerated from the game with `dossier_texts.pl` (the R49–R68 drafts were already in the game) plus the
  ARC-0046 drafts, `05.02` resynced (its rules sections described R1–R48), `05.00`, `21.08`, `22.05`, `23.02`, `26.01`,
  `31.02`, `33.03`, `42.04`, `QA_ARC-0017`. `check_propagation` OK; generator tests 340/340. Next: Design and Narrative
  gates.
