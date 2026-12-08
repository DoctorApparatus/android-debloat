#!/usr/bin/env bash
# Debloat a Samsung Galaxy Tab A6 (SM-T585, Android 8.1) over adb.
# Uses `pm uninstall -k --user 0`: reversible, factory reset restores everything.
#
# Usage:
#   ./debloat-t585.sh            remove packages
#   ./debloat-t585.sh restore    reinstall them
#   ./debloat-t585.sh dry-run    show what would happen
#   ADB_SERIAL=<id> ./debloat-t585.sh   target a specific device

set -euo pipefail

PACKAGES=(
  # Third-party preloads
  com.skype.raider
  com.microsoft.office.excel
  com.microsoft.office.word
  com.microsoft.office.powerpoint
  com.microsoft.office.onenote
  com.microsoft.skydrive
  flipboard.boxer.app
  com.hiya.star

  # Samsung apps
  com.sec.android.app.kidshome
  com.samsung.android.app.galaxyfinder
  com.samsung.android.weather
  com.sec.android.daemonapp
  com.samsung.android.app.memo
  com.samsung.android.email.provider
  com.sec.android.app.samsungapps
  com.sec.android.widgetapp.samsungapps
  com.samsung.android.stickercenter
  com.samsung.android.app.camera.sticker.facear.preload
  com.samsung.android.app.camera.sticker.stamp.preload
  com.samsung.storyservice
  com.sec.android.mimage.photoretouching
  com.samsung.android.video
  com.samsung.android.smartmirroring
  com.sec.android.widgetapp.webmanual
  com.samsung.safetyinformation
  com.sec.android.easyMover.Agent
  com.sec.android.app.sbrowser
  com.samsung.android.scloud
  com.enhance.gameservice
  com.samsung.android.beaconmanager
  com.samsung.android.personalpage.service
  com.samsung.knox.securefolder
  com.samsung.knox.securefolder.setuppage
)

mode="${1:-remove}"

command -v adb >/dev/null || { echo "adb not found in PATH" >&2; exit 1; }

adb_cmd=(adb)
[[ -n "${ADB_SERIAL:-}" ]] && adb_cmd+=(-s "$ADB_SERIAL")

"${adb_cmd[@]}" get-state >/dev/null 2>&1 || { echo "No authorized device found (check USB debugging)" >&2; exit 1; }

for pkg in "${PACKAGES[@]}"; do
  printf '%-60s ' "$pkg"
  case "$mode" in
    remove)  "${adb_cmd[@]}" shell pm uninstall -k --user 0 "$pkg" | tr -d '\r' ;;
    restore) "${adb_cmd[@]}" shell cmd package install-existing "$pkg" | tr -d '\r' ;;
    dry-run) echo "(skipped)" ;;
    *) echo "unknown mode: $mode (use remove|restore|dry-run)" >&2; exit 1 ;;
  esac
done
