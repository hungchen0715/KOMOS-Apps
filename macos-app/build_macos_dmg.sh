#!/bin/bash
set -e
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
APP_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
cd "$APP_ROOT"

VENV_DIR="$APP_ROOT/.venv-macos"
if [ ! -x "$VENV_DIR/bin/pyinstaller" ]; then
  "$VENV_DIR/bin/pip" install --quiet pyinstaller
fi

"$VENV_DIR/bin/pyinstaller" --noconfirm --windowed --name "HSAD_KOMOS_Suite"   --icon "$SCRIPT_DIR/HSAD_KOMOS_Suite.app/Contents/Resources/AppIcon.icns"   --hidden-import aiohttp --hidden-import mido --hidden-import mido.backends.rtmidi --hidden-import qrcode   "$APP_ROOT/launcher/hsad_komos_suite.py"

hdiutil create -volname "HSAD KOMOS Suite" -srcfolder "dist/HSAD_KOMOS_Suite.app" -ov -format UDZO "$SCRIPT_DIR/HSAD_KOMOS_Suite_macOS.dmg"
echo "[OK] Built $SCRIPT_DIR/HSAD_KOMOS_Suite_macOS.dmg"
