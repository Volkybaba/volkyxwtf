#!/bin/bash
# PORTMASTER: volkyxwtf.zip, VolkyXwTf.sh
# VolkyXwTf - OpenXvT (Star Wars: X-Wing vs. TIE Fighter 1997, BASE GAME - no Balance of Power) for PortMaster
# Native aarch64, Vulkan, no Box64. Original game data is NOT included:
# copy your original X-Wing vs. TIE Fighter installation (BASE GAME, no BoP)
# into gamedata/ so that gamedata/strings.txt etc. are DIRECTLY under gamedata/.
# Engine (XVT_BASE_GAME) reads game data directly from the gamedata root.
# PortMaster version: based on the device-tested v13 script + v14 engine.
# The script sets up the game data on first run (pilot, fronttxt fix,
# CAMPAIGN folder, mission lists, battle list, campawds placeholder).
XDG_DATA_HOME=${XDG_DATA_HOME:-$HOME/.local/share}

if [ -d "/opt/system/Tools/PortMaster/" ]; then
  controlfolder="/opt/system/Tools/PortMaster"
elif [ -d "/opt/tools/PortMaster/" ]; then
  controlfolder="/opt/tools/PortMaster"
elif [ -d "$XDG_DATA_HOME/PortMaster/" ]; then
  controlfolder="$XDG_DATA_HOME/PortMaster"
else
  controlfolder="/roms/ports/PortMaster"
fi

source $controlfolder/control.txt
[ -f "${controlfolder}/mod_${CFW_NAME}.txt" ] && source "${controlfolder}/mod_${CFW_NAME}.txt"
get_controls

# GAMEDIR: $directory is the CFW default; also check /roms and /mnt/mmc (MUOS) — use the folder with the game.
for _cand in "/$directory/ports/volkyxwtf" "/roms2/ports/volkyxwtf" "/roms/ports/volkyxwtf" "/mnt/mmc/ports/volkyxwtf"; do
  if [ -f "$_cand/openxwtf" ]; then
    GAMEDIR="$_cand/"
    break
  fi
done
unset _cand
GAMEDIR=${GAMEDIR:-/$directory/ports/volkyxwtf/}
CONFDIR="$GAMEDIR/conf/"
mkdir -p "$GAMEDIR/conf" "$GAMEDIR/gamedata"
cd $GAMEDIR

# Log: all output to log.txt (also shown on screen)
> "$GAMEDIR/log.txt" && exec > >(tee "$GAMEDIR/log.txt") 2>&1
echo "VolkyXwTf - $(date)"
echo "GAMEDIR=$GAMEDIR"

# OpenXvT user config goes to conf/
export XDG_DATA_HOME="$CONFDIR"

# zram swap (2GB RAM + GPU memory; avoid OOM-kill)
if ! swapon --show=NAME --noheadings 2>/dev/null | grep -q '^/dev/zram0'; then
  [ -e /sys/block/zram0 ] || $ESUDO modprobe zram num_devices=1 2>/dev/null
  if [ -e /sys/block/zram0 ]; then
    $ESUDO sh -c 'echo 1 > /sys/block/zram0/reset' 2>/dev/null
    $ESUDO sh -c 'echo zstd > /sys/block/zram0/comp_algorithm' 2>/dev/null || \
      $ESUDO sh -c 'echo lz4 > /sys/block/zram0/comp_algorithm' 2>/dev/null
    $ESUDO sh -c 'echo 1536M > /sys/block/zram0/disksize' 2>/dev/null
    $ESUDO mkswap /dev/zram0 >/dev/null 2>&1
    $ESUDO swapon -p 100 /dev/zram0 2>/dev/null
    $ESUDO sysctl -w vm.swappiness=100 vm.page-cluster=0 >/dev/null 2>&1
  else
    echo "zram0 not available (no zram support/module in kernel)"
  fi
fi

# Pilot: real-format pilot (created in-game, "qeeeeeeeeeq" -> "VolkyTolky").
# .pl2 = full modern PilotData (296238 B); .plt = base record (253754 B).
# The game finds the pilot via .plt and loads full data from .pl2; both needed.
# If no .plt exists in conf, the script creates both from the embedded template.
PILOT_CONFDIR="$GAMEDIR/conf/TotallyOpen/OpenXvT"
mkdir -p "$PILOT_CONFDIR"
if ! ls "$PILOT_CONFDIR"/*.plt >/dev/null 2>&1; then
  echo "No .plt found, creating real-format pilot: VolkyTolky"
  echo "H4sIAOnU7moC/+3bQQpAUBAGYJzkncEN7C3lArwVsVNOT7JQUkpS6vsWs3iLf6a3nJp67Lu52kpyIU0AAAAAAAAAAOD/sg97FU0M+dCGMk6x9/UAAAAAAHBSH7etYX/Z7lnvdvnLyVvTyJX7RS4AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAADyxAgGix2E63wMA" | base64 -d | gunzip > "$PILOT_CONFDIR/VolkyTolky0.plt"
  echo "H4sIAOnU7moC/+3bMQrCMBQG4NYzeICcwdHNXbfSvdS4WCoUK3h6pTgopVAHCRa+b8iQwJ/weFuS8tKc78UwZBPyDJavfHd5OFRtf6rqa9/FbvvlOgAAAAAArBLutatj2LTHsI+32Cg9AAAAAACwaJ8v9l8zw1+VubuXx8ivTiNXbopcAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAACAf7BWAgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABJ7AlLKi/EuhQQA" | base64 -d | gunzip > "$PILOT_CONFDIR/VolkyTolky0.pl2"
  if [ -s "$PILOT_CONFDIR/VolkyTolky0.plt" ] && [ -s "$PILOT_CONFDIR/VolkyTolky0.pl2" ]; then
    echo "VolkyTolky pilot created (.plt + .pl2)"
  else
    echo "WARNING: VolkyTolky pilot could not be created"
  fi
fi

# BASE GAME: .txt files live at the gamedata/ ROOT (no BoP folder).
# Convert uppercase .TXT to lowercase (for lookup).
for _txt in "$GAMEDIR/gamedata"/*.TXT; do
  [ -f "$_txt" ] || continue
  [ -L "$_txt" ] && continue
  _base=$(basename "$_txt")
  _lower=$(printf '%s' "${_base%.*}" | tr 'A-Z' 'a-z').txt
  if [ "$_base" != "$_lower" ]; then
    mv "$_txt" "$GAMEDIR/gamedata/$_lower" 2>/dev/null && echo "lowercased: $_base -> $_lower"
  fi
done
unset _txt _base _lower

# Fixed fronttxt.txt (enum-ordered, 830 lines). The original fronttxt.txt
# is in !STR_...! key order, so the engine shows "No text." for some
# headings (Pilot Awards, Campaign Medals). If the file is already in
# fixed form (830 lines, no !STR_), it is left untouched.
FRONTTXT_B64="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"
_BOPFRONT="$GAMEDIR/gamedata/fronttxt.txt"
if [ -f "$_BOPFRONT" ]; then
  if grep -q '^!STR_' "$_BOPFRONT" 2>/dev/null || grep -q 'Placeholder' "$_BOPFRONT" 2>/dev/null || [ "$(wc -l < "$_BOPFRONT" 2>/dev/null | tr -d ' ')" != "830" ]; then
    printf '%s' "$FRONTTXT_B64" | base64 -d | gunzip > "$_BOPFRONT.tmp" && mv "$_BOPFRONT.tmp" "$_BOPFRONT" && echo "fronttxt.txt fixed (enum-ordered 830 lines)"
  fi
else
  printf '%s' "$FRONTTXT_B64" | base64 -d | gunzip > "$_BOPFRONT" && echo "fronttxt.txt written (enum-ordered 830 lines)"
fi
unset FRONTTXT_B64 _BOPFRONT

# CAMPAIGN folder (uppercase) if missing; the game looks for
# campaign/rebel.lst and campaign/imperial.lst but the original has
# neither folder nor lists. VFS is case-insensitive so CAMPAIGN is found.
# Lists are written from the script (CRLF); .tie files copied from combat/.
BOPDIR="$GAMEDIR/gamedata"
if [ -d "$BOPDIR/CAMPAIGN" ]; then
  CAMPAIGNDIR="$BOPDIR/CAMPAIGN"
elif [ -d "$BOPDIR/campaign" ]; then
  CAMPAIGNDIR="$BOPDIR/campaign"
else
  CAMPAIGNDIR="$BOPDIR/CAMPAIGN"
  mkdir -p "$CAMPAIGNDIR" && echo "CAMPAIGN folder created"
fi
for _tie in "$BOPDIR/combat/"*.TIE "$BOPDIR/combat/"*.tie; do
  [ -f "$_tie" ] || continue
  cp -n "$_tie" "$CAMPAIGNDIR/" 2>/dev/null
done
unset _tie
# Mission lists are generated from the .tie files for every mission folder.
# (CAMPAIGN alone was not enough; train/combat/melee/tourn stayed empty.)
# _gen_mission_lst <dir> [force]: writes rebel/imperial/mission.lst
# (same content; description = filename; no star = always open).
# force=1 overwrites existing (CAMPAIGN); otherwise only missing is written.
_gen_mission_lst() {
  _dir="$1"; _force="${2:-0}"
  _cnt=0
  for _f in "$_dir"/*.tie "$_dir"/*.TIE; do [ -f "$_f" ] && _cnt=$((_cnt+1)); done
  [ "$_cnt" -gt 0 ] || { unset _dir _force _cnt _f; return 0; }
  for _name in rebel.lst imperial.lst mission.lst; do
    if [ "$_force" = "1" ] || [ ! -f "$_dir/$_name" ]; then
      {
        echo "[Missions]"
        echo "//"
        _n=0
        for _f in "$_dir"/*.tie "$_dir"/*.TIE; do
          [ -f "$_f" ] || continue
          _b=$(basename "$_f")
          printf '%s\n%s\n%s\n' "$_n" "$_b" "$_b"
          _n=$((_n+1))
        done
      } > "$_dir/$_name"
      sed -i 's/$/\r/' "$_dir/$_name" && echo "$_dir/$_name written ($_n missions)"
    fi
  done
  unset _dir _force _cnt _f _n _b _name
}
_gen_mission_lst "$BOPDIR/train" 1
_gen_mission_lst "$BOPDIR/combat" 0
_gen_mission_lst "$BOPDIR/melee" 0
_gen_mission_lst "$BOPDIR/tourn" 0
_gen_mission_lst "$CAMPAIGNDIR" 1
# BATTLES reads battle/mission.lst and Fly opens a battle descriptor.
# The list must contain battle DESCRIPTORS (battle1.lst/battle2.lst),
# not single .tie files — otherwise Fly silently does nothing
# (8B01G01 is a combat mission; fly it from COMBAT, not BATTLES).
mkdir -p "$BOPDIR/battle" 2>/dev/null
printf '[Battle]\r\n//\r\n0\r\nbattle1.lst\r\nQuick Strike\r\n1\r\nbattle2.lst\r\nClean Sweep\r\n' > "$BOPDIR/battle/mission.lst" && echo "battle/mission.lst written (2 battles)"
unset _gen_mission_lst

unset BOPDIR CAMPAIGNDIR

# campawds.lst is missing in the base game (and BoP) but the probe looks
# for it; without it the game will not open. Write a "0" placeholder
# under frontres/.
if [ -d "$GAMEDIR/gamedata/frontres" ] && [ ! -f "$GAMEDIR/gamedata/frontres/campawds.lst" ]; then
  printf '0\n' > "$GAMEDIR/gamedata/frontres/campawds.lst" && echo "frontres/campawds.lst placeholder written"
fi

export SDL_VIDEODRIVER=kmsdrm
export SDL_RENDER_DRIVER=vulkan
export LD_LIBRARY_PATH="$GAMEDIR/lib:$LD_LIBRARY_PATH"
export VK_LOADER_DEBUG=error

# conf backup (first launch only): keep a known-good copy next to conf/ so a
# broken config can be restored. Created once, never overwritten.
if [ -d "$GAMEDIR/conf" ] && [ ! -d "$GAMEDIR/conf.bak" ]; then
  mkdir -p "$GAMEDIR/conf.bak"
  cp -r "$GAMEDIR/conf/." "$GAMEDIR/conf.bak/"
  cat > "$GAMEDIR/read.me" <<'CONFBK'
If your game doesn't start, copy the contents of this conf.bak folder into the conf folder and try.
CONFBK
fi

# Fn (guide) is the screenshot key; SDL controller config from PortMaster.
export SDL_GAMECONTROLLERCONFIG="${sdl_controllerconfig%,},guide:b10"
$GPTOKEYB "openxwtf" -c "$GAMEDIR/volkyxvtf.gptk" &
sleep 1
pgrep -a gptokeyb || echo "WARNING: gptokeyb is not running"
GPTOKEYB_PID=$!

pm_platform_helper "$GAMEDIR/openxwtf"

./openxwtf --game-data "$GAMEDIR/gamedata" --skip-intro
EXIT_CODE=$?
echo "openxwtf exit code: $EXIT_CODE"

kill $GPTOKEYB_PID 2>/dev/null
pm_finish
exit $EXIT_CODE
