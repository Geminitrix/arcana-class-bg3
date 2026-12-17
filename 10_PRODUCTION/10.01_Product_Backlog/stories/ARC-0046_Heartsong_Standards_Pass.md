---
id: ARC-0046
title: "Heartsong standards pass: the audit from the game, the level map v2, the Awakening model, then the build and a new QA"
type: rework
epic: EPIC_Rework_Subclasses
subclass: resonant
status: spec_ready
owner: Lead Class Designer
implementation: owner
priority: must
value: 5
effort: 4
inputs: [21.04/_SUBCLASS_STANDARD.md, 21.04/_SUBCLASS_REFINING.md, 21.04/Heartsong/DESIGN.md, 21.04/Heartsong/DECISIONS.md, 05.00, 05.02/Heartsong.md, ARC-0017 (closed, superseded), game files via 51 (Progressions dump, Stats, Story goals), DECISIONS of Windborn WB16, Veilwalker DV35/DV45, Lionheart LH77/LH78/LH85/LH88, Starchild SC37/SC43]
outputs: [21.04/Heartsong/REFINE_Heartsong_2026-12-15.md, 21.04/Heartsong/DECISIONS.md (R70+), then DESIGN.md, 25, 21.03/Heartsong.md, 55/SPEC_ARC-0046.md, 61.02/Heartsong/QA_ARC-0046.md, 05.02/Heartsong.md]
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
- [x] Design gate and Narrative gate (R84, 2026-12-15)
- [x] `SPEC_ARC-0046` in implementation order (OR-5); `QA_ARC-0046` level by level, before the build (2026-12-15: 9 features, stages 0–5; 49 tests) — no `TOOLKIT_ARC-0046` (the Owner, 2026-12-15: Claude builds through the generator; OR-3 entry in the log)
- [ ] Build applied by Claude through `gen_emotion_alchemy.pl`, one `[fechado] ARC-0046` message per stage; `QA_ARC-0046` played levels 1–12
- [ ] Close: `05` updated, patch-notes line, `/fechar-ticket`

## Gates

- [x] Design gate (`21.04/_SUBCLASS_STANDARD.md` §15) — answers below; passed 2026-12-15 (Owner, R84), which approves the ids of `DESIGN.md` §13.3
- [x] Narrative gate (`32.04/ARC-0046_Heartsong.md`) — N1–N14, no vanilla collision; passed 2026-12-15 (Owner, R84)

### Design gate — answers (2026-12-15)

The standards pass changes where things arrive and how they show, not what they do; the answers cover the subclass as
`DESIGN.md` now stands (R1–R83).

| # | Question | Answer |
|---|---|---|
| 1 | Pillar and fantasy (no `21.01` yet: fantasy only) | The empath who plays the room (§2.4): Iris pours the emotions, Temperance mixes them. Every arrival keeps that story — the wheel fills by level 5, blends widen at 6 / 7 / 9, the feeling spreads at 10, one heart at 11, the golden ewer poured at 12 |
| 2 | Role, no duplicate (`21.08`) | Control and support through emotions; one card buffs or debuffs by target. No other subclass reacts states into states. `21.08` row checked, unchanged |
| 3 | Resource and recharge (`26`) | *Weave Surge* uses the Arcana's slot (one more target per slot level), refunded once per turn by a reaction; Emotional Overload is free but needs a full Overload meter (fills by peaks and reactions, settles to half after a fight; Tier III fills it); Temper a Bonus Action (PC: 1 Thread); Shared Heart once per long rest. Unchanged by ARC-0046 (`26.01/Heartsong.md`) |
| 4 | Power on the curve (`22`) | In band except the two watches of `22.05/Heartsong.md` (Emotional Overload frequency, Harmony). ARC-0046 moves each growth step one level earlier (4 and 8, same sizes): levels 4 and 8 sit slightly above the old curve, on feat levels that had nothing. Goals 3 / 5 / 8 wake Harmony about a turn earlier: the Harmony watch gets one more turn of a free Surge per fight — `QA_ARC-0046` measures it |
| 5 | One tooltip read; complexity budget (§11) | Each new piece is one line: the UI passives name what arrived, *Deeper Feelings* says "grow stronger". **X1** 8 buttons by level 12 (Weave Surge, Heartstring, Temper, Emotional Overload, Emotional Contagion, Ready: Compassion, Shared Heart, The Two Cups) — the eight emotions sit inside one container. **X2** two counters: the Overload meter (status, %) and the Awakening progress (status, counts down). **X3** the signature is Emotional Overload, named on the hotbar from level 1. **J4** new concepts per level 5 · 2 · 3 · 1 · 2 · 1 · 2 · 1 · 2 · 2 · 1 · 1 — level 1 carries the mechanic, every later level 1–3, none empty |
| 6 | Interactions (§10.3) | Concentration: Emotional Contagion only. Bonus Action: Temper and Emotional Overload compete for it (a choice, by design). Stacking: each feeling its own StackId, one mood at a time, additive dice (R47). Loops: the refund is once per turn; Overload has no self-refill except Tier III's one fill; Overwhelm once per creature per fight. ARC-0046 adds no loop — the UI passives have no Boosts and no functors |
| 7 | 1–12 works without 13–20 | Yes; 13–20 reserved (`21.07`) |
| 8 | Intent in one sentence | *The Heartsong now gains something at every level — stronger feelings at 4 and 8, each new emotion and rank named as it arrives — and awakens one tier a turn in a typical fight, up to The Golden Ewer.* |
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
- 2026-12-15 — The Owner confirmed the UI passives for the ranks at 5 and 9 (noted in R83). Vanilla collision check of
  the new ids and names: none (`Shared` / `Gustav` Stats and `english.loca`). Design gate answered (above) and
  Narrative gate opened (`32.04/ARC-0046_Heartsong.md`, N1–N14); both wait for the Owner. Nothing in the game changed.
- 2026-12-15 — **Design and Narrative gates passed** (Owner: "Aprovo os dois"; R84). The ids of `DESIGN.md` §13.3 are
  approved. Next: the build kit. Nothing in the game changed.
- 2026-12-15 — **OR-3 entry:** the Owner decided that Claude implements the ARC-0046 build through the generator
  (`gen_emotion_alchemy.pl`), as in ARC-0017 and the Starchild (ARC-0025); there is **no `TOOLKIT_ARC-0046`**. Each
  stage that writes the game needs a `[fechado] ARC-0046` message; the Owner reloads the project in the Toolkit before
  saving anything there.
- 2026-12-15 — Build kit written: `SPEC_ARC-0046` (features 1–9 in implementation order, stages 0–5, stage 0 project
  only) and `QA_ARC-0046` (49 tests, levels 1–12, `ready`; the never-played tests of QA_ARC-0017 moved to the R83
  levels). Next: stage 0 (generator test-first), then `[fechado] ARC-0046` for stages 1–3. Nothing in the game changed.
- 2026-12-15 — Stage 0 done (project only): `gen_emotion_alchemy.pl` stage 5 (features 1–5, 7; 54 new assertions, 394
  green; stages 0 and 4 byte-identical to before), `gen_awakening_progress.pl` Temperance on the §7.1 model (48 green),
  `64_progression_arc0046.pl` + test (29 green on a scratch copy), outputs in `55/_wip/Heartsong/arc0046/` (128 entries,
  7 removals, dry runs clean). Next: `[fechado] ARC-0046` for stage 1 (Stats, level maps, loca).
- 2026-12-15 — Stage 1 applied under `[fechado] ARC-0046`: Stats (Passive +5, Status_BOOST +3, 7 removals, 24 strings),
  Temperance's progress texts, the five level maps (4 and 8). Four Toolkit edits of the Owner (`1c6a4522`) the generator
  did not know were put back and the generator now writes them (Weave Surge container animation, no MemoryCost, no
  ARCANA_IS_SPELL on Emotional Overload, no StackType on Awe; 399 green). Checks OK. Open: Awe against R47 (Owner).
  Next: `[fechado] ARC-0046` for stage 2 (lists and progression).
- 2026-12-15 — R85: the Owner keeps Feeling: Awe without stacking (amends R47 for Awe); DESIGN, STA_Feelings, SPEC and the
  generator say so. The game already had it. Next: `[fechado] ARC-0046` for stage 2.
- 2026-12-15 — Stage 2 applied under `[fechado] ARC-0046`: progression and lists (UI passives, Deeper Feelings 4/8,
  Emotional Overload ranks, Contagion + Compassion at 10, the level-9 list gone); `dump_progression` equals DESIGN §10.
  Next: `[fechado] ARC-0046` for stage 3 (goals; the Owner compiles the Story).
- 2026-12-15 — Stage 3 applied under `[fechado] ARC-0046`: the Overload goal (bands 1/4/8, refund out), the new
  ARCANA_Heartsong_EmotionalAlchemy goal, the Temperance goal, Common tiers 5 and 8, the old Card Families row out.
  check_osiris 54 goals OK. Waiting: the Owner compiles the Story, then plays QA_ARC-0046.
- 2026-12-17 — The Owner's playtest. Emotional Overload not clickable: Overloaded ended at level 1's next turn start →
  R86, level + 1 turns. Joy gave no Advantage to the Joyful ally: an aura skips its bearer → R87, OnApplyFunctors. Tags
  and term statuses asked → R89, four glossary statuses `HEARTSONG_TERM_*`, the first mention of each term tagged in
  every Heartsong text. The Owner's Toolkit edits since stage 3 → R88, kept in the generator (the level 9 passive says
  3 m). Generator 424/424, progress 48/48, checked on a scratch copy of 51 after `sync_data`. QA_ARC-0046: L1.3 FAIL,
  tests L1.13–L1.16 and L5.7 added. Next: `[fechado] ARC-0046` to apply; the Owner compiles the Story and replays.
- 2026-12-17 — R86–R89 applied under `[fechado] ARC-0046`: three Stats/loca patches, the Overload goal; the game equals
  the scratch run; check_enums, check_cards, check_castable, selftest, check_osiris OK; 32.01 regenerated. Waiting: the
  Owner compiles the Story and replays L1.3, L1.13–L1.16, L5.7, L9.2.
