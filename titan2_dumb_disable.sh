#!/usr/bin/env bash
set -euo pipefail

TARGETS=(
  # Toolbox / extras
  com.agui.toolbox
  com.agold.cyclocomputer
  com.agold.autopoweronoff
  com.agui.game
  com.agui.rotationcontrol
  com.agui.shortcutsettings
  com.agui.aguigrabageclear

  # Focus/locking features
  com.agui.studentmodel
  com.agui.appblock
  com.agui.applock
  com.agui.privatespace

  # Features you likely don't want
  com.agui.callrecord
  com.agui.nfc

  # Diagnostics (optional)
  com.agui.batterystatsdumper
  com.agui.app.memtester

  # Pedometer (optional)
  com.agui.providers.pedometer

  # Subscreen (optional but common dumb-phone mod)
  com.agui.subdisplay.launcher
)

exists () { adb shell pm list packages | grep -q "^package:$1$"; }

for p in "${TARGETS[@]}"; do
  if exists "$p"; then
    echo "Disabling: $p"
    adb shell pm disable-user --user 0 "$p" >/dev/null || true
  else
    echo "Not found: $p"
  fi
done

echo "Done. Reboot recommended."
