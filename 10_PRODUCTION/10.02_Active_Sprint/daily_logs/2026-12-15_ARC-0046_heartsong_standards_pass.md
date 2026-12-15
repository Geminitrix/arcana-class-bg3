# 2026-12-15 · ARC-0046 opened: the Heartsong standards pass

**Asked:** an audit of the Heartsong to finish it like the Starchild, Windborn, Veilwalker, Kingmaker and Lionheart —
above all the spread of its features over levels 1–12. Gate open: read only in `Data`.

**Done:**
- **Audit from the game** (`dump_progression.pl`, Stats and Story goals of 51) against the finished subclasses:
  `21.04/Heartsong/REFINE_Heartsong_2026-12-15.md`, findings F1–F10 and level map options A/B/C.
- **The Owner's verdicts logged as R70–R78:** level map A (Emotional Overload II at 4, III at 8), ranks by level (T2),
  the level-up announces what arrives, the Tier III goal goes down from 15, the Awakening to §7.1 with a Tier III name of
  its own, one goal per feature (the refund leaves the Overload's goal), `CompassionTrust` → `Inner`, documents follow
  the game, a new `QA_ARC-0046` level by level. **F4 not adopted** (R73): a card's level is its power / Thread cost; a
  spell-level audit comes later.
- **ARC-0046** (`in_progress`) created.

**Next:** the open questions, one per message — Tier III goal size, Tier III name, the level-up mechanism, the ranks'
technique; then `DESIGN.md` and propagation.

## Later the same day — open questions, DESIGN and propagation

**Done:**
- **R79–R83** answered one per message: Awakening goals 3 / 5 / 8 (Tier III on turn 4 of the reference fight); Tier III
  *The Golden Ewer* (Iris's ewer, Hesiod); UI-only passives that name each arrival on the level-up screen; Emotional
  Overload stays one button with upcast variants (no container, no `ModifyNumberOfTargets` — the Owner); final level
  map R83 — growth at 4 and 8, ranks II / III at 5 / 9 with their slots, Emotional Contagion at 10.
- **`DESIGN.md`** rewritten to the result and **propagated** through `00.08` (21.03, 25, 32.01, 05.00, 05.02, 21.08,
  22.05, 23.02, 26.01, 31.02, 33.03, 42.04, QA_ARC-0017). `check_propagation` OK; generator tests 340/340.
- **Found:** `32.01` and `05.02` still described the game before ARC-0017; both now follow the game (32.01 regenerated
  with `dossier_texts.pl`). Emotional Contagion's text still says *every creature* (R35: the target's allies) — fixed in
  the ARC-0046 build.

**Next:** Design gate and Narrative gate (Owner), then `SPEC_ARC-0046`, `TOOLKIT_ARC-0046`, `QA_ARC-0046`. Vanilla clash
check of the new ids (`RESONANCE`, `HARMONY`, `THE_GOLDEN_EWER`) before the build.

## Later — gates prepared

- The Owner confirmed the UI passives that announce Emotional Overload II / III (R83 note).
- Vanilla collision check (Divine: `Shared` / `Gustav` Status_* and Passive, `english.loca`): no clash for
  `RESONANCE`, `HARMONY`, `THE_GOLDEN_EWER`, the UI passives, the `_4` / `_8` bands, or the new names.
- Design gate answers in the ticket; Narrative gate `32.04/ARC-0046_Heartsong.md` (N1–N14). Both wait for the Owner.

**Next:** the Owner's verdict on both gates, then `SPEC_ARC-0046`, `TOOLKIT_ARC-0046`, `QA_ARC-0046`.

## Later — gates passed, build kit

- The Owner approved both gates (R84) and chose the build path: Claude through the generator, no `TOOLKIT_ARC-0046`
  (OR-3 entry in the ticket).
- `SPEC_ARC-0046` written (growth 4 / 8, Contagion text, UI passives, Awakening §7.1, Compassion helper, lists and
  progression, Osiris split, loca, close) and `QA_ARC-0046` (49 tests, level by level, `ready`; exported with
  `playtests.pl sync`).

**Next:** stage 0 — the generator changes, test-first; then `[fechado] ARC-0046` for stages 1–3.

## Later — stage 0

- Generator stage 5 written test-first (54 new assertions; 394 green); stages 0 and 4 write byte for byte what they wrote
  before. Temperance moved to the §7.1 model in `gen_awakening_progress.pl` (48 green). Progression script + test (29 green).
- Findings kept in `SPEC_ARC-0046` (“Stage 0 — what it found”): the Overload count never read the reaction table; Grudge and
  Shared Heart need no header change; an Inner helper gets no card-family row; N1's last line follows the model.
- Nothing in the game changed.

**Next:** `[fechado] ARC-0046` — stage 1.

## Later — stage 1 (`[fechado] ARC-0046`)

- Applied: Stats patch, Temperance progress texts, five level maps; backup in `94_Safety_Backups/ARC-0046_2026-12-15_stage1`.
- The first apply wrote over four Toolkit edits of the Owner; found by a field-by-field diff against the backup, put back,
  and the generator taught them (test-first). Details in `SPEC_ARC-0046` (“Stage 1 — what it found”).
- `sort_stats.pl` learned *The Great Star*. Upcast regeneration not run (it would touch other subclasses).

**Next:** `[fechado] ARC-0046` — stage 2. Do not play the Heartsong until stage 2: the progression still grants Deeper
Feelings 5 and 9, which are gone.

- R85 (Owner): Awe does not stack; recorded in DECISIONS, DESIGN, STA_Feelings. No game change.

## Later — stage 2 (`[fechado] ARC-0046`)

- Progression and lists applied; `dump_progression` equals DESIGN §10; Stats reordered (order only).

**Next:** `[fechado] ARC-0046` — stage 3 (goals). Do not play the Heartsong until then: the Overload goal still names the
old riders.

## Later — stage 3 (`[fechado] ARC-0046`)

- Goals applied after comparing each with the generator's stage-4 output (no Owner edits this time); check_osiris OK.

**Next:** the Owner compiles the Story (Toolkit), then plays `QA_ARC-0046` level by level.
