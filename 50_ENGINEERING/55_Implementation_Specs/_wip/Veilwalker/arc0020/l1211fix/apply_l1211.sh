#!/usr/bin/env bash
# ARC-0020 fix L12.11 (second free Eidolon at level 12), applied by Claude after "[fechado] ARC-0020" (OR-11).
#   bash apply_l1211.sh            # from the repository root; game and Toolkit closed
# 1. stops if the game's Data differs from 51 (the dry run was made on 51)  2. backs up (OR-12)
# 3. stats patch  4. sync_data
set -euo pipefail
ROOT="$(pwd)"; HERE="$ROOT/50_ENGINEERING/55_Implementation_Specs/_wip/Veilwalker/arc0020/l1211fix"
G="C:/Program Files (x86)/Steam/steamapps/common/Baldurs Gate 3/Data"
M=AspectClass_9d734fbd-cb67-95c0-e2c9-46f05fe2f8a7
B="$ROOT/90_ARCHIVE/94_Safety_Backups/ARC-0020_2026-12-08_l1211"
FILES=(
  "Public/$M/Stats/Generated/Data/Status_BOOST.txt"
  "Public/$M/Stats/Generated/Data/Passive.txt"
  "Editor/Mods/$M/Stats/StatusData/Status_BOOST.stats"
  "Editor/Mods/$M/Stats/Stats/Passive.stats"
)
for f in "${FILES[@]}"; do
  cmp -s "$G/$f" "$ROOT/50_ENGINEERING/51_Mod_Source/$f" || { echo "STOP: $f differs from 51 - sync and dry-run again"; exit 1; }
done
[ -e "$B" ] && { echo "STOP: $B exists"; exit 1; }
for f in "${FILES[@]}"; do mkdir -p "$B/$(dirname "$f")"; cp -p "$G/$f" "$B/$f"; done
echo "backup: $B"
perl "$ROOT/80_TOOLS_AND_PIPELINE/82_Automation/stats/stats_add.pl" "$HERE/eidolon.patch" --apply
bash "$ROOT/80_TOOLS_AND_PIPELINE/82_Automation/sync_data.sh"
