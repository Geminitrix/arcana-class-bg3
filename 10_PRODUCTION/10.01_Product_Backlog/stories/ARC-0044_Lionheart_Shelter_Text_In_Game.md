---
id: ARC-0044
title: "Lionheart: Maiden's Shelter's new text in the game (LH96)"
type: chore
epic: EPIC_Rework_Subclasses
subclass: lionheart
status: done
owner: Mod Engineer
implementation: claude
priority: should
value: 2
effort: 1
inputs: [ARC-0043 (the Owner's Toolkit pass; the text and why), 21.04/Lionheart/DECISIONS.md LH96, 80/82_Automation/stats/gen_lionheart.pl (LH_SHELTER_DESC)]
outputs: [game loca (Mods/…/Localization/English/english.xml, one line), 55/_wip/Lionheart/arc0044/apply_shelter_text.pl, 94_Safety_Backups/ARC-0044_2026-12-09/]
blocked_by: []
sprint: S01
created: 2026-12-09
---

# ARC-0044 · Lionheart: Maiden's Shelter's new text in the game

**Goal:** the English text of *Maiden's Shelter* says that the pulled ally gets the 9 m of movement, as the game does
since the Owner's Toolkit change (LH96).
**Intent:** the tooltip stops promising the Lionheart a movement bonus it no longer gets.

## The change

One line of `Mods/AspectClass_9d734fbd-cb67-95c0-e2c9-46f05fe2f8a7/Localization/English/english.xml`, handle
`hbaf3d453gadf6g7be6g0bc7g17a3c85b93a5`, version 3 → 4:

| | Text |
|---|---|
| Now | Pull an adjacent ally [1] behind you, out of harm's way, and gain [2] of movement. |
| After | Pull an adjacent ally [1] behind you, out of harm's way. Their movement speed increases by [2] until the end of their next turn. |

English only (ARC-0013 decision: translations go with each subclass's localization ticket). The status text
(`h0faaef30…`, "Movement speed increased by [1].") already reads right on the ally and stays.

## How (Claude, OR-11)

1. The Owner sends a message starting with **`[fechado] ARC-0044`**, with the game **and the Toolkit** closed (an open
   Toolkit keeps the loca in memory; its next save would bring the old text back).
2. `perl 50_ENGINEERING/55_Implementation_Specs/_wip/Lionheart/arc0044/apply_shelter_text.pl --apply` — checks the
   handle is there once with the old text, backs the file up to `94_Safety_Backups/ARC-0044_2026-12-09/`, writes the
   one line. Run again: "already applied".
3. `sync_data.sh`; `cmp_gen` on `gen_lionheart.pl --out <dir>` no longer lists `LH_SHELTER_DESC`.
4. The Owner opens the game and reads the tooltip (the Toolkit builds the `.loca` when it packs).

## Criteria

- [x] Script written and tested: dry run on the game shows the one line; `--apply` on a scratch copy of 51 changes
      that line only, keeps ASCII and CRLF, backup identical to the original, second run "already applied"
- [x] Applied under `[fechado] ARC-0044`; backup in `94_Safety_Backups/ARC-0044_2026-12-09/`
- [x] `sync_data` run; `cmp_gen` without `LH_SHELTER_DESC`
- [x] The Owner sees the new text on *Maiden's Shelter* in game

## Log

- 2026-12-09 — Created at the Owner's request ("do the changes yourself, make a ticket for you to do them"). Takes over
  ARC-0043's last criterion. The game was open (no `[fechado]`), so only the script and its test are done: dry run on
  the game copy (read only) and an `--apply` on a scratch copy of 51 (test backup removed afterwards). → `ready`, waiting
  for `[fechado] ARC-0044`.
- 2026-12-09 — `[fechado] ARC-0044`: applied (version 3 → 4); second run "already applied"; backup in `94_Safety_Backups/ARC-0044_2026-12-09/english.xml`. `sync_data`: 1 file changed (the English loca). `cmp_gen`: missing 0, no `LH_SHELTER_DESC`; the 15 differences left are the trailing `;` the Toolkit adds (Shelter, Throw) and the known false positives (Pounce `SpellAnimation`/`AnimationIntentType` via `using`, Roar intent). → `in_qa`: the Owner reads the tooltip in game.
- 2026-12-09 — The Owner read the tooltip in game: "Texto certo, fechar". **Done.**
