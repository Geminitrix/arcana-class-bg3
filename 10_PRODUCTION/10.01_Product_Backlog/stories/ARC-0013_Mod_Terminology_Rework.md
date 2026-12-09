---
id: ARC-0013
title: Mod terminology: rewrite the glossary for the rework
type: chore
epic: EPIC_Rework_Subclasses
subclass: class
status: done
owner: Lore Writer
implementation: claude
priority: should
value: 3
effort: 2
inputs: [33.03/MOD_TERMINOLOGY.md, 05.05]
outputs: [33.03/MOD_TERMINOLOGY.md]
blocked_by: []
sprint:
created: 2026-10-15
---

# ARC-0013 · Mod terminology: rewrite the glossary for the rework

**Goal:** replace the pre-rework sections (Arcane Cards, Arcane Shards) of `MOD_TERMINOLOGY.md` with the current terms of the class and every subclass, in English. *(The per-language columns moved to each subclass's localization ticket: Owner, 2026-12-09.)*
**Intent:** translators and agents use one current glossary.

## Acceptance criteria
- [x] No pre-rework term left without a "retired" mark
- [x] Each subclass dossier's terms present (the Resonant's are)

## Log

- 2026-10-15 — created by the Producer from the Resonant propagation (ARC-0002, 00.08).
- 2026-12-09 — **Done** (Owner: "corrigir o ARC-0013"; scope: English only, translations in each subclass's
  localization ticket, ARC-0031 for the Windborn). `MOD_TERMINOLOGY.md` rewritten: a new section, *The class*, covers
  the resources, deck words, the Weaver Hand list, the utilities and the items; the subclass names table has the
  Arcanum, the Aspect and the old names for all seven subclasses; new Palerider section; Windborn ★ removed (every row
  is in the game); Lionheart marked built; the Heartsong's ★ rows now point to its audit; the pre-rework note and the
  `GLOSSARY.md` pointers removed (that file is a stray in `Data`, ARC-0039). Retired, with a mark: Arcane Cards, Arcane
  Shards, *Arcane Spells: The <Subclass>*, *Immortal Card / Deck*, Arcane Overflow / Mastery / Veil / Avatar,
  *3 - The Empress*. Checked against the English loca: the old resource strings exist but no entry uses them (orphans,
  ARC-0039). The per-language tables (PT-BR, FR, DE, RU) were dropped: the loca files hold the words in use today.
