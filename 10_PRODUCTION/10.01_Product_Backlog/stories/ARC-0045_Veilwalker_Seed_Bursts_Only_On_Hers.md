---
id: ARC-0045
title: "Veilwalker: only her own spells burst her Seed (another Arcana's never do)"
type: bug
epic: EPIC_Rework_Subclasses
subclass: deceiver
status: in_qa
owner: Mod Engineer
implementation: owner
priority: should
value: 3
effort: 2
inputs: [21.04/Veilwalker/DESIGN.md §4.4, 21.04/Veilwalker/DECISIONS.md DV47, ARC-0025 log 2026-12-10 (the Owner's rule), game Status_BOOST.txt/.stats SEED, ArcanaHelpers.khn (IsArcanaSpell, IsMirroredSelfSpell), ARCANA_Veilwalker_SeedOfDoubt.txt, 82/stats/check_cards.pl, vanilla Shared.pak (SharedDev Status_BOOST.txt, CommonConditions.khn)]
outputs: [ 61.02/Veilwalker/QA_ARC-0045.md, game files (8, both copies: Status_BOOST, Spell_Projectile, Spell_Target, ArcanaHelpers.khn, the SeedOfDoubt goal comment), 94_Safety_Backups/ARC-0045_2026-12-10/, 57.03/KHONSU.md, 05.02/Veilwalker.md, 55/_wip/Veilwalker/arc0045/ (make_patch.pl, 10_seed_owner.patch, 20_marks_out.patch), 21.04/Veilwalker/DECISIONS.md DV47]
blocked_by: []
sprint: S01
created: 2026-12-10
---

# ARC-0045 · Veilwalker: only her own spells burst her Seed

**Goal:** the *Seed* (status `SEED`) bursts only on Arcane damage from the Veilwalker it was laid for or from one of
her Doubles — never on another Arcana's spell, also in a party with two Arcanas (DV47).
**Intent:** a second Arcana in the party no longer spends the Veilwalker's Seed for her.

## Findings

1. **What bursts a Seed today.** `SEED`'s `RemoveConditions` (both copies) is
   `(IsArcanaSpell() or HasAnyStatus({BINDING_FALSEHOOD…})) and (HasStatus('SEED', context.Target, context.Source) or HasStatus('SEED', context.Target, GetSummoner(context.Source)))`,
   on `OnDamage;OnStatusApplied`. `IsArcanaSpell()` is true for every card (`ARCANA_IS_CARD`, every subclass) and every
   spell marked `ARCANA_IS_SPELL`.
2. **The owner test does not filter (root cause).** The second half was written to let only the Seed's owner (or her
   Double) burst it (comment in `ARCANA_Veilwalker_SeedOfDoubt.txt`), assuming `context.Source` is whoever deals the
   damage. In a status's `RemoveConditions`, vanilla reads `context.Source` as **the status's source**:
   `ENTROPIC_WARD` (SharedDev `Status_BOOST.txt`) asks "did the ward's source hit me?" with `IsInflicterEqualToSource()`,
   which `CommonConditions.khn` defines as `context.HitDescription.InflicterObject == context.Source`; `MAG_ARCANIC_DEFENSE`
   (`OnAttacked`) tests `IsConcentrating(context.Source)`, the wearer's own concentration. The Seed's source is always
   the Veilwalker (the goal applies it with `_Owner` / `_Caster` = her), so the test is always true: **any Arcana's card
   bursts it**. Strong evidence, not yet seen in game — probe P1 confirms it.
3. **Binding Falsehood branch.** It exists because *Binding Falsehood*'s damage comes from its status
   (`OnApplyFunctors` / `TickFunctors`, no spell). With the owner test always true, **any damage from anyone** (even a
   weapon) bursts a Seed on a bound target.
4. **Who reads `IsArcanaSpell()`** — three places only: the `SEED` (above), `IsMirroredSelfSpell` (passive
   `Arcana_Passive_MirroredSelf`, Veilwalker level 10) and `DEBUG_INFINITE_SPELLS` (debug: zero-cost variants).
   Nothing in Osiris, Lua or other Stats.
5. **The four marked spells outside the Veilwalker** — Gale Deflection (Windborn L6 list), Rend Throw landing + `_2`…`_6`
   (Lionheart), Emotional Overload (Heartsong L1 list), Dead Whispers (Palerider L1 list). Each sits only in its own
   subclass's lists, so a Veilwalker never casts them: their mark matters to the Seed only through finding 2, never to
   Mirrored Self. Taking it out changes one thing besides the Seed: `DEBUG_INFINITE_SPELLS` no longer makes them free.
   Gale Deflection's `TargetConditions` is only the mark (always true), so the field goes whole — no condition is the
   same condition.

## Options

| | Change | Fixes the two-Arcana case | Cost / risk |
|---|---|---|---|
| **A** *(recommended)* | New Khonsu helper `IsSeedOwnerHit()` — the damage's inflicter is the Seed's source, or a summon of hers (a Double) — added to the Seed's whole trigger: `(IsArcanaSpell() or HasAnyStatus(BF…)) and IsSeedOwnerHit() and (…old test…)`. Plus the four marks out (finding 5) | Yes, by **who deals the damage**, whatever spell it is; also closes finding 3 | 1 status line × 2 copies + 1 helper; one unverified call: `GetSummoner` inside a `.khn` (P3) |
| B | A Veilwalker-only marker (`ARCANA_IS_VEIL`) on her damage spells; the Seed reads it instead of `IsArcanaSpell()` | Only for subclass spells: a shared ARCANA-block card cast by the other Arcana still bursts; finding 3 stays | Every Veilwalker damage entry and the Doubles' spells change; a new spell must remember the marker |
| C | Only the four marks out | **No** — every card of every Arcana (`ARCANA_IS_CARD`) still bursts it | Smallest; leaves the bug |

The old owner test stays in A on purpose: if P1 showed that `context.Source` is the damage dealer after all, the old
test filters as intended and `IsSeedOwnerHit()` is still true for her — A is right either way.

## The patch (option A)

`55/_wip/Veilwalker/arc0045/make_patch.pl` builds it from the live files (read only) and refuses to run if any anchor
is not found exactly once:

- `10_seed_owner.patch` — `SEED` `RemoveConditions` (`Status_BOOST.txt` + `Status_BOOST.stats`): ` and IsSeedOwnerHit()`
  after the trigger group; `ArcanaHelpers.khn`: the new `IsSeedOwnerHit` section (after `IsArcanaSpell`), one comment
  line; `ARCANA_Veilwalker_SeedOfDoubt.txt`: the header comment only (no rule changes: no Story compile needed).
- `20_marks_out.patch` — `not HasPassive('ARCANA_IS_SPELL', context.Source)` out of the 9 entries, both copies
  (`Spell_Projectile.txt` / `Projectile.stats`: Gale Deflection, Rend Throw landing and `_2`…`_6`; `Spell_Target.txt` /
  `Target.stats`: Emotional Overload, Dead Whispers). After it, the copies keep 14 marks (7 entries: Veilwalker and ARCANA
  blocks), and `check_cards` loses its four warnings.

```lua
function IsSeedOwnerHit()
    local inflicter = context.HitDescription.InflicterObject
    if inflicter == context.Source then
        return ConditionResult(true)
    end
    return ConditionResult(GetSummoner(inflicter) == context.Source)
end
```

Checked: the patch applies cleanly to the current game files (`patch --dry-run`, before the last refinement; the
builder's exact-once anchors guard the rest), the three patched `.stats` parse as XML, the new condition's parentheses
balance. **Plan B** if P4 fails (Binding Falsehood stops bursting): gate only the spell branch —
`((IsArcanaSpell() and IsSeedOwnerHit()) or HasAnyStatus({…}))`; finding 3 then stays open.

**Apply (under `[fechado] ARC-0045`):** rerun `make_patch.pl` first (other tickets keep changing these files) → OR-12 backup of the 8 files to `94_Safety_Backups/ARC-0045_<date>/` →
`patch -p1 --binary` from `Data` (part 1, then part 2) → Toolkit *Reload Stats* → `check_cards` → `sync_data`. Or the
Owner types the two lines in the Toolkit and Claude applies the rest.

## Probes (for `QA_ARC-0020`, Seed section, once approved)

- **P1 (before the patch)** — a second Arcana in the party (a respecced companion, not a Veilwalker): the Veilwalker
  Seeds an enemy; the other Arcana hits it with a card → today it **bursts** (confirms finding 2).
- **P2** — after: the same hit **does not** burst; the Veilwalker's own card then bursts it.
- **P3** — a Double's *Reflected Seed* / *Reflected Falsehood* on her Seeded enemy bursts it (the `GetSummoner` path).
- **P4** — *Binding Falsehood* on a Seeded enemy still bursts it; a weapon hit from a companion on a bound, Seeded enemy
  **does not**.
- **P5** — *Veilstep*'s explosion bursts it; a *Splinter* still never does (unchanged).

## Acceptance criteria

- [x] The Owner picks an option: **A**, both parts (2026-12-10).
- [ ] ~~P1 run before the patch~~ — skipped: the Owner sent `[fechado]` with option A before P1 (OR-3); P2 now carries the proof.
- [x] Patch applied under `[fechado]`, both copies, backup, `check_cards` OK with no warnings, `sync_data`.
- [ ] P2–P5 pass.
- [x] Propagation: `57.03/KHONSU.md` helper table (`IsSeedOwnerHit`, `IsArcanaSpell` row), `05_LIVE_CONTEXT`
      Veilwalker page; `check_propagation` OK.

## Gates

- [ ] DoD (`00.03`)

## Log

- 2026-12-10 — created from the Owner's rule logged in ARC-0025 (DV47 now). Investigation, options and patch above;
  waiting for the Owner's choice. Nothing written in `Data`.
- 2026-12-10 — **`[fechado] ARC-0045`, option A (Owner).** `make_patch.pl` rerun on the live files (only line offsets moved:
  ARC-0025 entries); the 8 files backed up in `94_Safety_Backups/ARC-0045_2026-12-10/`; both patches applied with
  `patch -p1 --binary` (dry run first). Checked in the game copy: `IsSeedOwnerHit()` in both SEED copies and the helper;
  `ARCANA_IS_SPELL` left on 7 entries × 2 copies (Veilwalker + ARCANA blocks); the three `.stats` parse as XML;
  `check_cards` OK with no warnings; `sync_data` (5 files). Story: comment only, no compile needed. P1 skipped (OR-3).
  Propagated: `57.03/KHONSU.md`, `05.02/Veilwalker.md`. **Now `in_qa`:** the Owner reloads the Stats (Toolkit
  *Reload Stats* or a fresh game load) and plays P2–P5.
- 2026-12-10 — Propagation (DV47): `DESIGN.md` §4.4 (one sentence); `QA_ARC-0045` written (A.1–A.5 = P2–P5, `playtests.pl check` OK);
  `reviewed:` refreshed, no change: 21.03, 21.08, 23.02 SPL_SeedOfDoubt, 25.01 SPL_Veilwalker_SeedOfDoubt.yaml, 22.05, 26.01, 31.02,
  32.01, 33.03 MOD_TERMINOLOGY, 42.04. `check_propagation Veilwalker`: OK.
