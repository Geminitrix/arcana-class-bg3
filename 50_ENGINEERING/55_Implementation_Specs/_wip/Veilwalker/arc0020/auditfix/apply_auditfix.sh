#!/usr/bin/env bash
# ARC-0020 audit fixes (2026-12-09), applied by Claude after "[fechado] ARC-0020" (OR-11).
#   bash apply_auditfix.sh         # from the repository root; game and Toolkit closed
# 1. The Veil: the AC layer is shown once, 100 ms after the Double count changes (several Doubles going in one frame).
# 2. Mirrored Spell: a Double's spell is never copied.
# Stops if the game's goals differ from 51 (the check was made on 51); backs up (OR-12); copies; sync_data.
set -euo pipefail
ROOT="$(pwd)"; HERE="$ROOT/50_ENGINEERING/55_Implementation_Specs/_wip/Veilwalker/arc0020/auditfix"
G="C:/Program Files (x86)/Steam/steamapps/common/Baldurs Gate 3/Data"
M=AspectClass_9d734fbd-cb67-95c0-e2c9-46f05fe2f8a7
B="$ROOT/90_ARCHIVE/94_Safety_Backups/ARC-0020_2026-12-09_auditfix"
D="Mods/$M/Story/RawFiles/Goals"
FILES=(ARCANA_Veilwalker_TheVeil.txt ARCANA_Veilwalker_MirroredSpell.txt)
for f in "${FILES[@]}"; do
  cmp -s "$G/$D/$f" "$ROOT/50_ENGINEERING/51_Mod_Source/$D/$f" || { echo "STOP: $f differs from 51 - sync and check again"; exit 1; }
done
[ -e "$B" ] && { echo "STOP: $B exists"; exit 1; }
mkdir -p "$B/$D"
for f in "${FILES[@]}"; do cp -p "$G/$D/$f" "$B/$D/$f"; cp "$HERE/$f" "$G/$D/$f"; done
echo "backup: $B"
bash "$ROOT/80_TOOLS_AND_PIPELINE/82_Automation/sync_data.sh"
perl "$ROOT/80_TOOLS_AND_PIPELINE/82_Automation/check_osiris.pl"
