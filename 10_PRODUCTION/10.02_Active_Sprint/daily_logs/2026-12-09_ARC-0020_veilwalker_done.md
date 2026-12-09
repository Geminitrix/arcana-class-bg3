# 2026-12-09 · ARC-0020 / ARC-0036 — the Veilwalker is done

**Asked:** the Owner finished QA_ARC-0020: read the notes, plan fixes if needed, check the Veilwalker's files for bugs
not seen yet; with nothing left, the Veilwalker is ready to play in English — close it (DoD) and take it off Arcana
Test Guides.

**Done:** results synced (84 pass, 2 skipped, 0 failed; the L12.5 "delay" is the intended pause before the burst). Audit:
51 = Data, validate 0 errors, check_osiris 40 goals, check_cards / castable / enums OK, selftest 1340/1340, every `[n]`
has its parameter, no *Deceiver* in the English loca. Two bugs found by reading the goals, fixed with
`[fechado] ARC-0020` (`auditfix/`): several Doubles going in one frame left a wrong AC layer (the layer is now shown once,
100 ms after the count changes); Mirrored Spell copied the Doubles' spells, which she can't cast (now skipped). New
tests L1.17, L1.18, L10.4 and the replays L1.4, L1.13: all pass — 89 tests, 87 pass, 2 skipped. DV46 logged (Twice-Told:
Eidolon counts on OnCast, the L12.11 fix). Propagation (00.08): DESIGN, 21.03, 21.08, 22.05, 23.02, 25 (no
`pending_build` left), 26.01, 31.02, 32.01 (regenerated from the game), 33.03, 42.04, 05.02; Narrative gate in
`32.04/ARC-0020_Veilwalker.md`; 05.00 and README: Implemented — done, English only. SPEC_ARC-0020, QA_ARC-0020,
QA_ARC-0036, ARC-0020 and ARC-0036 `done`; the Veilwalker leaves the page.

**Next:** other languages (ARC-0013 round), the English polish (ARC-0006), the balance checks V1–V4 (`22.05`),
Mirrored Self from a Double (DV25, deferred); not yet published.
