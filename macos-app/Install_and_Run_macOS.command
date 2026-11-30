#!/bin/bash
set -e
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
APP_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
export KOMOS_ROOT="$APP_ROOT"
cd "$APP_ROOT"

echo "================================================================"
echo "  HSAD x KOMOS | macOS One-Click Setup & Launcher (Apple Silicon / Intel)"
echo "================================================================"

chmod +x "$SCRIPT_DIR/HSAD_KOMOS_Suite.app/Contents/MacOS/HSAD_KOMOS_Suite" "$SCRIPT_DIR/build_macos_dmg.sh" 2>/dev/null || true

SYS_PY="$(command -v python3 || echo /opt/homebrew/bin/python3)"
if [ ! -x "$SYS_PY" ]; then
  echo "[!] Python 3 not found. Installing via Homebrew or please install from https://www.python.org/downloads/macos/"
  exit 1
fi

VENV_DIR="$APP_ROOT/.venv-macos"
if [ ! -x "$VENV_DIR/bin/python3" ]; then
  echo "[1/3] Creating macOS Python venv..."
  "$SYS_PY" -m venv "$VENV_DIR"
fi

echo "[2/3] Installing Python dependencies (aiohttp, mido, python-rtmidi, qrcode, pillow)..."
"$VENV_DIR/bin/pip" install --quiet --upgrade pip
"$VENV_DIR/bin/pip" install --quiet aiohttp mido python-rtmidi qrcode pillow

echo "[3/3] Installing 1:1 Mixxx 2.5 Controller Preset..."
for MIXXX_DIR in   "$HOME/Library/Containers/org.mixxx.mixxx/Data/Library/Application Support/Mixxx/controllers"   "$HOME/Library/Application Support/Mixxx/controllers"; do
  mkdir -p "$MIXXX_DIR"
  cp -f "$APP_ROOT/dj-control/mixxx-mapping/HSAD_KOMOS_Console.midi.xml" "$MIXXX_DIR/"
  cp -f "$APP_ROOT/dj-control/mixxx-mapping/HSAD_KOMOS_Console.scripts.js" "$MIXXX_DIR/"
  echo "  -> Installed to $MIXXX_DIR"
done

echo ""
echo "[OK] Launching HSAD x KOMOS Suite (macOS Edition)..."
exec "$VENV_DIR/bin/python3" "$APP_ROOT/launcher/hsad_komos_suite.py"
