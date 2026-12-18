#!/bin/sh
# Run your SoF2MP.exe from the read-only /gamedata under Wine, with configs, logs and the Wine prefix in /sof2.
set -eu
export WINEPREFIX=/sof2/wine WINEARCH=win32 HOME=/sof2
[ -f /gamedata/SoF2MP.exe ] || { echo "Mount your Soldier of Fortune II folder (SoF2MP.exe + base/) at /gamedata." >&2; exit 1; }
mkdir -p /sof2/base
[ -e /sof2/base/server.cfg ] || cp /opt/server.cfg /sof2/base/server.cfg
[ -d "$WINEPREFIX" ] || { xvfb-run -a wineboot --init; wineserver -w; }
cd /gamedata
# The Win32 dedicated server opens a console window, so it needs a (virtual) display.
exec xvfb-run -a -s "-screen 0 640x480x16" wine SoF2MP.exe +set dedicated 2 +set fs_basepath 'Z:\gamedata' \
  +set fs_homepath 'Z:\sof2' +set net_port "$PORT" +set sv_maxclients "$MAXCLIENTS" +set g_gametype "$GAMETYPE" \
  +set sv_hostname "$HOSTNAME" +exec server.cfg ${EXTRA_ARGS} +map "$START_MAP"
