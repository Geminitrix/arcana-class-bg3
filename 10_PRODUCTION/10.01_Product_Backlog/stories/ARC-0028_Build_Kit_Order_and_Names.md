---
id: ARC-0028
title: Bring the existing SPEC, TOOLKIT_ARC and QA_ARC files to OR-5 (order) and OR-59 (names)
type: chore
epic: EPIC_Rework_Subclasses
subclass: none
status: done
owner: Mod Engineer
implementation: pending
priority: should
value: 4
effort: 4
inputs: [00.01/Operating_Rules.md OR-5 OR-59, 55/SPEC_ARC-0008.md, 55/SPEC_ARC-0017.md, 55/SPEC_ARC-0020.md, 55/SPEC_ARC-0025.md, 55/SPEC_ARC-0026.md, 55/TOOLKIT_ARC-0008.md, 55/TOOLKIT_ARC-0026.md, 61.02/*/QA_ARC-*.md]
outputs: [this ticket (closing audit); ARC-0039 (orphan loca strings and the divider name)]
blocked_by: []
sprint:
created: 2026-10-18
---

# ARC-0028 · Bring the existing SPEC, TOOLKIT_ARC and QA_ARC files to OR-5 (order) and OR-59 (names)

**Goal:** reorder the existing build kits feature by feature and fix every id that breaks the mod's patterns.
**Intent:** the Owner types each feature once, in a logical order, with names the code side reads correctly.

Owner, 2026-10-18: *"Level by level"* is for the tests only. The Toolkit file goes in the best order to implement —
level by level scatters a feature that grows (a passive split across levels, revisited at level 3). And many names in
the SPEC / TOOLKIT / QA files don't follow the project's patterns. **Not to be fixed in the session that wrote the
rules** — this ticket holds the work.

## Found (2026-10-18, not exhaustive)

- `TOOLKIT_ARC-0026.md` and `SPEC_ARC-0026.md` are organised level by level (12 parts); `TOOLKIT_ARC-0008.md` by stage.
- Statuses with an `ARCANA_` prefix in the Windborn kit (already partly in the game, unpublished): `ARCANA_WINDSWEPT`,
  `ARCANA_BAG_OPEN`, `ARCANA_BAG_READY`, `ARCANA_CALM_GUST_1…5`, `ARCANA_WIND_BOREAS/NOTUS/EURUS`,
  `ARCANA_TAILWIND_*`, `ARCANA_HEADWIND_*`, `ARCANA_ZEPHYR_RUSH`, `ARCANA_STORM_RUSH`, `ARCANA_INTO_THE_STORM`.
- Interrupts outside the taxonomy: `Interrupt_Arcana_Aspect_Foreseen` (Kingmaker, in the game) and
  `Interrupt_Arcana_Aspect_FoolsLuck` (Windborn) — the pattern is `Interrupt_Arcana_Reaction_X`.
- To check: `Projectile_Deceiver_Double_SplinterBurst`, `Shout_Deceiver_Double_Shatter` against the clone pattern;
  every id in SPEC_ARC-0017/0020/0025 and in the QA_ARC files; existing shipped statuses such as `ARCANA_WEAVING` and the
  `ARCANA_IS_CARD` marker stay (published, OR-10).

## Acceptance criteria
- [x] *(not needed — superseded)* `TOOLKIT_ARC-0026` and `TOOLKIT_ARC-0008` (and their SPECs) in implementation order, feature by feature; each
      feature complete in one entry; the level grants written once (lists, progressions) — nothing lost
- [x] Every id in SPEC / TOOLKIT / QA files follows OR-59; each rename of an entry already in the game listed with its
      before → after, done in the Toolkit by the Owner or under OR-11, never on a published entry
- [x] *(not applicable: no QA test was renamed)* QA_ARC test ids unchanged where a result exists (results keyed `<ARC>_<test id>`)
- [x] `playtests.pl check`, `validate.pl`, `check_cards.pl` pass

## Log

- 2026-10-18 — created by the Producer (ARC-0027 follow-up) after the Owner's rules OR-5 and OR-59.
- 2026-12-09 — **Done** (Owner: "corrigir o ARC-0028"). Most of the work was done by ARC-0037 (ids v2) and ARC-0038
  (names, Toolkit order); the rest is checked or no longer needed:
  - **Order (criterion 1), superseded:** the Windborn (ARC-0026) and the Kingmaker (ARC-0008) were typed and passed
    their DoD with those kits, which are now history. The kit written since follows OR-5 (`TOOLKIT_ARC-0020`; the
    Lionheart went in through `gen_lionheart.pl`). `SPEC_ARC-0017` goes with the Heartsong audit (Owner, 2026-12-09); the Starchild has no
    TOOLKIT yet and will be written from `_TEMPLATE_TOOLKIT_GUIDE`.
  - **Names (criterion 2):** every spell entry in the game (51 after `sync_data`) reads
    `<Type>_Arcana_<Origin>_<Kind>_`, except the DEBUG tools and the Toolkit dividers. The only status left with
    `ARCANA_` is `ARCANA_WEAVING`, which was published and stays (OR-10). The ids listed under "Found" are gone from the
    game (`ARCANA_BAG_OPEN`, `ARCANA_CALM_GUST_*`, `Interrupt_Arcana_Aspect_*`, `*_Deceiver_Double_*`).
    `SPEC_ARC-0025`, `QA_ARC-0025` and the class QA files: 0 ids off v2.
  - **Checks:** `playtests.pl check` OK, `validate.pl` 0 errors and 0 warnings, `check_cards` OK.
  - **Found on the way, handed to ARC-0039:** (a) the English text `h1e5b5d84…` still links to `ARCANA_WINDSWEPT`
    (the status is `WINDSWEPT` now), but no entry uses that string, so no player sees it; six more orphan strings link
    to ids that no longer exist (`…_GaleDeflection_EX` ×2, `Shout_IND_HowlOfTheDead_EX`,
    `Target_Arcana_Util_Spell_Friends_EX`, `Target_HypnoticGaze(_Maintain)`). (b) 436 English handles that no text file
    of the mod references (LSF templates not searched, so this is an upper bound). (c) The Target divider is
    `KINGMAKER SPELL`; every other divider ends in `SPELLS`. It is cosmetic: `sort_stats` still reads it as a divider.
    Renaming it is a Toolkit edit, plus the anchor in `gen_lionheart.pl`.
