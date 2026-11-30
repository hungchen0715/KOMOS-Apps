#!/bin/bash
set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$SCRIPT_DIR"

echo "================================================================"
echo "  HSAD x KOMOS | Universal iPhone + iPad (.ipa) Builder for Sideloadly"
echo "================================================================"

if ! command -v xcodebuild >/dev/null 2>&1; then
  echo "[!] Xcode command line tools not found. Please install Xcode from the Mac App Store first."
  exit 1
fi

rm -rf build Payload HSAD_KOMOS_iPhone_iPad.ipa

echo "[1/3] Compiling Universal arm64 iOS/iPadOS App (Release, unsigned for Sideloadly)..."
xcodebuild   -project HSAD_KOMOS.xcodeproj   -scheme HSAD_KOMOS   -configuration Release   -sdk iphoneos   -derivedDataPath build/DerivedData   CODE_SIGN_IDENTITY=""   CODE_SIGNING_REQUIRED=NO   CODE_SIGNING_ALLOWED=NO   clean build

APP_PATH="build/DerivedData/Build/Products/Release-iphoneos/HSAD_KOMOS.app"
if [ ! -d "$APP_PATH" ]; then
  echo "[!] Build finished but $APP_PATH not found."
  exit 1
fi

echo "[2/3] Packaging Payload/HSAD_KOMOS.app -> HSAD_KOMOS_iPhone_iPad.ipa..."
mkdir -p Payload
cp -R "$APP_PATH" Payload/
zip -qr HSAD_KOMOS_iPhone_iPad.ipa Payload
rm -rf Payload

echo "[3/3] DONE!"
ls -lh "$SCRIPT_DIR/HSAD_KOMOS_iPhone_iPad.ipa"
echo ""
echo "Next step: Drag HSAD_KOMOS_iPhone_iPad.ipa into Sideloadly (Windows 11 or MacBook) to install on iPhone & iPad!"
