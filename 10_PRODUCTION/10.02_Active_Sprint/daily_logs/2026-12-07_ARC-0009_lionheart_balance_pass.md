# 2026-12-07 · ARC-0009 — The Lionheart's balance pass

**Asked:** after ARC-0038, the Owner said "Yes, Lionheart": the balance pass of the approved design (LH1–LH78), then
the ids for review, then the Stats into the mod.

**Done:** every *(25)* value computed with `22.06/Arcana_Power_Budget.md` (game-balance). Courage gains ≈ 1.3 / 1.55 /
1.8 a round and overflows the cap from T2, so its riders can be small; a Lion turn at T2 ≈ 15.8 (Fighter ≈ 15,
Barbarian 18–21). The Maiden's control-only sides came out at R 0.3–0.6; the Owner chose small damage (d4 first, then
their own idea, Strength modifier × level), settled as **Strength × slot level used** (Grip by the cantrip steps) and
**crowd control** on Throw and Palm (LH79, LH80). Strangle without a save (LH81), Seal and Palm on Strength (LH82),
reduction 2 / 3 / 4 (LH83). Written: 10 files in `25`, the report `22.05/2026-12-07_ARC-0009_Lionheart_Balance.md`,
`22.05/Lionheart.md` verdicts, DECISIONS, DESIGN, the 23.02 sheets, 21.03, 21.08, 26.01, 05.00, 05.02.

**Next:** the Lionheart's id table in taxonomy v2 (OR-59) for the Owner's review; then the Stats straight into the
mod under `[fechado] ARC-0009`.

**Later the same day — ids and stage 4.** The Owner approved the ids (LH84, DESIGN §12.5). Stage 4 written:
`55/SPEC_ARC-0009.md` (17 features in implementation order, Stats / Osiris fields with vanilla anchors, probes P1–P16 with
plan B, the level grants) and `61.02/Lionheart/QA_ARC-0009.md` (ready, 123 tests level by level). No TOOLKIT file (the
Owner's choice, OR-3 in the ticket log).

**Next:** the Owner's OK on the new ids the SPEC proposes (Pounce, Second Edge, the Throw landing), then the
build under `[fechado] ARC-0009`.

**LH85–LH86.** The Owner corrected the build kit: one Osiris goal per feature (now the studio rule **OR-16**), the
Awakening goal `ARCANA_Aspect_Strength`; the Throw landing on alert with the Owner's idea (helper status → `ForceMoveEnded`
→ `GetPosition` → `CreateExplosionAtPosition`). Every id of the build approved. Next: the build under `[fechado] ARC-0009`.
