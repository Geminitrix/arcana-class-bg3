#!/usr/bin/env bash
# ARC-0020 part 2 (TOOLKIT_ARC-0020 steps 24-40), applied by Claude after "[fechado] ARC-0020" (OR-11).
#   bash apply_part2.sh            # from the repository root; game and Toolkit closed
# 1. stops if the game's Data differs from 51 (the dry run was made on 51)
# 2. backs up every file it touches (OR-12)  3. stats patch  4. Progressions  5. the goal  6. sync_data
# 7. checks the game's files against the dry run (DRY=<copy of Data the patch was tested on>, optional)
set -euo pipefail
ROOT="$(pwd)"; HERE="$ROOT/50_ENGINEERING/55_Implementation_Specs/_wip/Veilwalker/arc0020"
G="C:/Program Files (x86)/Steam/steamapps/common/Baldurs Gate 3/Data"
M=AspectClass_9d734fbd-cb67-95c0-e2c9-46f05fe2f8a7
B="$ROOT/90_ARCHIVE/94_Safety_Backups/ARC-0020_2026-12-08_part2"
FILES=(
  "Public/$M/Stats/Generated/Data/Status_BOOST.txt"
  "Public/$M/Stats/Generated/Data/Passive.txt"
  "Editor/Mods/$M/Stats/StatusData/Status_BOOST.stats"
  "Editor/Mods/$M/Stats/Stats/Passive.stats"
  "Mods/$M/Localization/English/english.xml"
  "Public/$M/Progressions/Progressions.lsx"
  "Editor/Mods/$M/Progressions/Progressions.tbl"
  "Mods/$M/Story/RawFiles/Goals/ARCANA_Aspect_HighPriestess.txt"
)
for f in "${FILES[@]}"; do
  cmp -s "$G/$f" "$ROOT/50_ENGINEERING/51_Mod_Source/$f" || { echo "STOP: $f differs from 51 - sync and dry-run again"; exit 1; }
done
[ -e "$B" ] && { echo "STOP: $B exists"; exit 1; }
for f in "${FILES[@]}"; do mkdir -p "$B/$(dirname "$f")"; cp -p "$G/$f" "$B/$f"; done
echo "backup: $B"
perl "$ROOT/80_TOOLS_AND_PIPELINE/82_Automation/stats/stats_add.pl" "$HERE/part2.patch" --apply
perl "$HERE/progressions.pl" --apply
cp "$HERE/step40/ARCANA_Aspect_HighPriestess.txt" "$G/Mods/$M/Story/RawFiles/Goals/ARCANA_Aspect_HighPriestess.txt"
bash "$ROOT/80_TOOLS_AND_PIPELINE/82_Automation/sync_data.sh"
if [ -n "${DRY:-}" ]; then
  for f in "${FILES[@]}"; do
    [[ $f == *Goals* ]] && continue
    cmp -s "$G/$f" "$DRY/$f" && echo "same as dry run: $f" || echo "DIFFERS from dry run: $f"
  done
fi
