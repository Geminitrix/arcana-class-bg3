# 2026-12-07 · ARC-0038 — Subclass names everywhere and the Toolkit ordered by subclass

**Asked:** before going back to the Lionheart, the Owner asked for (1) a script that sorts every Stats file into one
block per subclass (VEILWALKER, STARCHILD, WINDBORN, PALERIDER, HEARTSONG, KINGMAKER, LIONHEART), spells by level, the
Awakening inside each subclass instead of a block at the end; (2) a case-sensitive find and replace over the game files,
Osiris goals included: Deceiver→Veilwalker, Unbound→Windborn, Eternal→Palerider, Resonant→Heartsong, Spinner→Kingmaker,
Titan→Lionheart, CAPS too. Answers: only `Resonant` (Resonance is the Temperance Tier I name); "Palerider" everywhere;
game + tools + live documents, history as written; the Awakening at the end of each block.

**Done:** `rename_words.pl` (dry run, then apply) and `sort_stats.pl` v3, both dry-run read-only first. Under
`[fechado] ARC-0038`: backup (585 files), swap applied (108 files, 16 goals and 20 class icons renamed), sort applied,
then re-applied after two sorter fixes (the Heartsong's two reactions On Guard and Shoulder to Shoulder sat under
WINDBORN). `check_osiris` 0 errors. Tools and tests follow; `gen_emotion_alchemy` keeps its loca keys (no handle
changes, 340/340). 176 live files and folders renamed with `git mv`, 2,140 swaps in the live documents, notes like
"(internal: Deceiver)" removed by hand. ADR-0011 (amends ADR-0002), OR-59 names the subclass words. 51 synced,
catalogs and test guides regenerated, `QA_ARC-0038` written. ARC-0038 → `in_qa`.

**Next:** the Owner compiles the Story, opens the Toolkit (blocks and order), runs `!arcanatest`, checks the class and
subclass icons, and runs `/sync-test-guides` so the Test Guides page loads the renamed folders; QA_ARC-0037 is still
pending too. Then the Lionheart (ARC-0009): ids in v2, the balance pass, the stats in the mod.
