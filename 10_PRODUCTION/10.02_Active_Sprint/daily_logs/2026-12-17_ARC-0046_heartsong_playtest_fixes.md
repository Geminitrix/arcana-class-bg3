# 2026-12-17 · ARC-0046: the Heartsong playtest, fixes R86–R89 ready

**Asked:** the Arcana Test Guides page had no Heartsong tests; then the Owner's playtest — LSTags on Mental Fatigue,
Overloaded, Weave Surge and mood; a status explaining emotion, mood, reaction and feeling; every missing tag in the
subclass; a status that says what Overloaded does and how long; Joy gives no Advantage; Emotional Overload could not be
cast on the wolf. Gate open: the game was not touched.

**Done:**
- **Test Guides** republished from the repo: `QA_ARC-0046` (49 tests) was missing from the page; no
  new results.
- **Causes, from the Toolkit osirislog:** Overloaded was applied for level × 6 s at the end of the Heartsong's turn and
  removed at their next turn start, so at level 1 Emotional Overload (which needs it) never had a turn. Joy's contagion
  reached the Heartsong standing nearby, never the Joyful ally: an aura skips its bearer, even with `Self()`.
- **Decisions R86–R89** (DECISIONS): Overloaded lasts level + 1 turns and says so; Joy's contagion through
  `OnApplyFunctors`; the Owner's Toolkit edits kept (Overload a spell, slot 5 area 3 m, Surge targets 2/2/3/3/4,
  Heartstring a bonus action); four glossary statuses `HEARTSONG_TERM_*` and the first mention of each term tagged.
- **Generator** (`gen_emotion_alchemy.pl`, stage 5) and `gen_awakening_progress.pl` test-first: 424/424 and 48/48 (the
  progress test 1 still expected the old Temperance goals 3 / 6 / 15). Stages 0–4 byte-identical.
- **Checked on a scratch copy of 51** after `sync_data` (the gate blocks copying from the game): +4 entries, 40
  descriptions retagged, Joy's OnApply, no Owner edit reverted; loca 40 changed / 8 new / 0 lost, words unchanged but for
  Overloaded's new sentence; `check_osiris` OK, `--compare` only R86.
- **Found on the way:** the level 9 passive *Emotional Overload III* announced 9 m, but level 9 gets the slot 5 variant,
  which the Owner set to 3 m; it now says 3 m.
- **Docs:** DESIGN (§5 Joy, §6.1, §6.2, §7.1, §7.2, §11 glossary), 25 (Overload duration, Heartstring cost, rank III radii),
  SPEC_ARC-0046 (stage 4 section), QA_ARC-0046 (L1.3 FAIL; L1.13–L1.16, L5.7; L9.2 at 3 m).
- **Memory:** an aura skips its bearer; an N-turn status applied in the bearer's own turn loses one at their next turn.

## Later the same day — applied

- `[fechado] ARC-0046`: backup, the three patches (the dry run and the apply printed the same as the scratch run),
  `sort_stats` (its lost line break before `</stat_objects>` restored), the Overload goal. The game equals the scratch
  result; every check OK; 51 synced; 32.01 regenerated from the game (the ARC-0046 drafts leave it).

**Next:** the Owner compiles the Story and replays L1.3, L1.13–L1.16, L5.7 and L9.2. Open: should slot 6 keep 9 m, or
also go to 3 m?
