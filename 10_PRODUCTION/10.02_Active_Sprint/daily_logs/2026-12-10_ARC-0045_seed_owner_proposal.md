# 2026-12-10 · ARC-0045 opened: only the Veilwalker's own spells burst her Seed

**Asked:** from the ARC-0025 session (the Owner's rule: other subclasses' spells must not burst the SEED) — investigate
and propose, without writing to the game (gate open).

**Done:**
- **Cause found:** the Seed's owner test reads `context.Source`, which in a status's `RemoveConditions` is the Seed's
  source (vanilla `ENTROPIC_WARD` / `IsInflicterEqualToSource`, `MAG_ARCANIC_DEFENSE`), so it never filters: any
  Arcana's card bursts it, and on a bound target (Binding Falsehood) any damage at all. To confirm in game (P1).
- **ARC-0045** (`in_review`): findings, options A/B/C, A recommended (`IsSeedOwnerHit()`, the damage's inflicter is her
  or her Double, plus the four out-of-subclass `ARCANA_IS_SPELL` marks out), probes P1–P5.
- **Patch ready:** `55/_wip/Veilwalker/arc0045/` (`make_patch.pl`, `10_seed_owner.patch`, `20_marks_out.patch`), built
  read-only from the live files; nothing written in `Data`.
- **DV47** logged (the Owner's rule).

**Next:** the Owner picks an option; P1 before the patch; apply under `[fechado] ARC-0045`.
