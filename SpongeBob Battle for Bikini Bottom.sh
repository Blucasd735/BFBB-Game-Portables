#!/bin/sh
# PortMaster launcher for SpongeBob SquarePants: Battle for Bikini Bottom (R36S / ARM64)

if [ -z "${BASH_VERSION:-}" ] && command -v bash >/dev/null 2>&1; then
  exec bash +o posix "$0" "$@"
fi

XDG_DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"

controlfolder=""
for cf in   "$XDG_DATA_HOME/PortMaster"   "/opt/system/Tools/PortMaster"   "/opt/tools/PortMaster"   "/mnt/mmc/MUOS/PortMaster"   "/mnt/sdcard/MUOS/PortMaster"   "/mnt/union/MUOS/PortMaster"   "/roms/ports/PortMaster"; do
  if [ -f "$cf/control.txt" ]; then
    controlfolder="$cf"
    break
  fi
done

if [ -z "$controlfolder" ]; then
  echo "PortMaster controlfolder not found" >&2
  exit 1
fi

set +e
. "$controlfolder/control.txt"
[ -f "${controlfolder}/mod_${CFW_NAME}.txt" ] && . "${controlfolder}/mod_${CFW_NAME}.txt"
get_controls

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
GAMEDIR=""
for cand in   "$SCRIPT_DIR/bfbb"   "/${directory:-roms}/ports/bfbb"   "/roms/ports/bfbb"   "/roms2/ports/bfbb"   "/mnt/union/ports/bfbb"   "/mnt/sdcard/ports/bfbb"   "/mnt/mmc/ports/bfbb"; do
  if [ -f "$cand/bfbb" ]; then
    GAMEDIR="$cand"
    break
  fi
done

if [ -z "$GAMEDIR" ]; then
  echo "BFBB GAMEDIR not found" >&2
  exit 1
fi

cd "$GAMEDIR" || exit 1
if grep -qx "logs=1" "$GAMEDIR/config/r36s_options.txt" 2>/dev/null; then
  : > "$GAMEDIR/log.txt"
  exec > >(tee "$GAMEDIR/log.txt") 2>&1
fi

mkdir -p "$GAMEDIR/cache/mesa" "$GAMEDIR/cache/progbin" "$GAMEDIR/config" "$GAMEDIR/gamedata"

export XDG_CACHE_HOME="$GAMEDIR/cache"
export MESA_SHADER_CACHE_DIR="$GAMEDIR/cache/mesa"
export RECOMP_PROG_CACHE="$GAMEDIR/cache/progcache.bin"
export SDL_GAMECONTROLLERCONFIG="$sdl_controllerconfig"
[ -n "${DISPLAY_WIDTH:-}" ] && export DISPLAY_WIDTH
[ -n "${DISPLAY_HEIGHT:-}" ] && export DISPLAY_HEIGHT

find_bfbb_assets() {
  for adir in "$GAMEDIR/disc/files" "$GAMEDIR/gamedata/files" "$GAMEDIR/gamedata" "$GAMEDIR/disc"; do
    if [ -f "$adir/boot.HIP" ] || [ -f "$adir/BOOT.HIP" ] || [ -f "$adir/font.HIP" ] || [ -f "$adir/FONT.HIP" ]; then
      printf "%s" "$adir"
      return 0
    fi
  done
  return 1
}

if [ -z "${BFBB_ASSETS:-}" ]; then
  BFBB_ASSETS="$(find_bfbb_assets || true)"
  export BFBB_ASSETS
fi

if [ -z "${BFBB_ASSETS:-}" ]; then
  EXTRACT_BIN="$GAMEDIR/runtime/nxextract/bfbb-extract"
  UI_BIN="$GAMEDIR/runtime/nxextract/nxextract-ui"
  if [ ! -f "$EXTRACT_BIN" ]; then
    pm_message "Missing game data in $GAMEDIR/gamedata and extractor not found."
    sleep 5
    pm_finish
    exit 1
  fi
  if [ ! -x "$EXTRACT_BIN" ]; then
    cp "$EXTRACT_BIN" /tmp/bfbb-extract && chmod +x /tmp/bfbb-extract && EXTRACT_BIN="/tmp/bfbb-extract"
  fi
  if [ -f "$UI_BIN" ] && [ ! -x "$UI_BIN" ]; then
    cp "$UI_BIN" /tmp/bfbb-nxextract-ui && chmod +x /tmp/bfbb-nxextract-ui && UI_BIN="/tmp/bfbb-nxextract-ui"
  fi

  if [ -f "$UI_BIN" ]; then
    "$EXTRACT_BIN" --game-dir "$GAMEDIR" --ui "$UI_BIN" --title "Battle for Bikini Bottom" --version "v1.0"
  else
    "$EXTRACT_BIN" --game-dir "$GAMEDIR" --title "Battle for Bikini Bottom" --version "v1.0"
  fi

  BFBB_ASSETS="$(find_bfbb_assets || true)"
  export BFBB_ASSETS
  if [ -z "${BFBB_ASSETS:-}" ]; then
    pm_message "Extraction failed. Place GQPE78/Xbox ISO in gamedata/ and check log.txt."
    sleep 5
    pm_finish
    exit 1
  fi
fi

GOV_FILE="/sys/devices/system/cpu/cpu0/cpufreq/scaling_governor"
PREV_GOV=""
if [ -w "$GOV_FILE" ]; then
  PREV_GOV="$(cat "$GOV_FILE" 2>/dev/null || true)"
  echo performance > "$GOV_FILE" 2>/dev/null || true
fi

BIN="$GAMEDIR/bfbb"
if [ ! -x "$BIN" ]; then
  cp "$BIN" /tmp/bfbb_r36s && chmod +x /tmp/bfbb_r36s && BIN="/tmp/bfbb_r36s"
fi

$GPTOKEYB "bfbb" &
pm_platform_helper "$BIN"
"$BIN"
RET=$?

if [ -n "$PREV_GOV" ] && [ -w "$GOV_FILE" ]; then
  echo "$PREV_GOV" > "$GOV_FILE" 2>/dev/null || true
fi

pm_finish
exit $RET
