# 2026-12-08 · ARC-0020 — Veilwalker DV38–DV45, the Awakening model, ARC-0039

**Asked:** the Owner's Toolkit edits to the Veilwalker (Eidolon one Double, Telepathy back, *The Veil: Double*) plus
Twice-Told: Eidolon (7, twice at 12), Twice-Told Whispers (8), Veiled with Advantage against the Doubles, Splinter 4 m
with Tier III not widening it; remove what nothing calls; the Awakening on the Windborn's model, Tier III renamed.
Answers: Tier III *Pomegranates*; Doubt's −1 to attacks against her only; cleanup of everything but DEBUG, published
entries included (exception to OR-10, in ARC-0039).

**Done:** `sync_data` (the Owner's edits in 51). DV38–DV45 in `21.04/Veilwalker/DECISIONS.md`, `DESIGN.md` updated;
`_SUBCLASS_STANDARD` §7 tier names + §7.1 the Awakening in the game; 25: Splinter 4 m, Eidolon one Double and free
casts, Whispers free cast. `TOOLKIT_ARC-0020` Part 2 (steps 24–40: Stats only, the Tyche pattern with vanilla `OnTurn`
/ `OnCastResolved`); `QA_ARC-0020` +10 tests (`playtests.pl check` OK). Reference scan of the whole mod →
`ARC-0039` (script in `55/_wip/ARC-0039/`). Bug found: at Tier III every Splinter bursts twice; fixed by step 40.

**Next:** the Owner types Part 2 in the Toolkit; `[fechado] ARC-0020` for the goal change (step 40) and verification;
`/sync-test-guides` to put the new tests on the page; then ARC-0039.
