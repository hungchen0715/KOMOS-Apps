# HSAD x KOMOS — Public App Builds & Iteration Hub

Public build & release repository for **HSAD x KOMOS** cross-platform client apps (iPhone, iPad, macOS, Windows 11, and TouchOSC).

## Download Latest Built Apps (`Releases`)
Go to **[Releases](https://github.com/hungchen0715/KOMOS-Apps/releases)** to download the latest builds:
- **`HSAD_KOMOS_iPhone_iPad.ipa`** — Native Universal iPhone & iPad App (unsigned arm64, ready to drag directly into **Sideloadly**).
- **`HSAD_KOMOS_Suite.exe`** — Standalone Windows 11 Master Host (DJ Console, 12-Shader VJ, Party Games, Stage Motion, Media Push to iPhone/iPad).
- **`HSAD_KOMOS_Suite_macOS.zip`** — Native macOS `.app` bundle + one-click installer (`Apple Silicon & Intel`).
- **`HSAD_KOMOS_iPhone.mobileconfig` / `HSAD_KOMOS_iPad.mobileconfig`** — Instant no-expiry iOS Home Screen app installers.
- **`HSAD_KOMOS_TouchOSC_Complete.tosc` / `HSAD_KOMOS_Simple_Party.tosc`** — Official 1:1 Mixxx 2.5+ TouchOSC templates.

## Installing `.ipa` with Sideloadly (iPhone & iPad)
1. Download **`HSAD_KOMOS_iPhone_iPad.ipa`** from the latest Release.
2. Open **Sideloadly** on Windows 11 or MacBook and connect your iPhone / iPad via USB.
3. Drag `HSAD_KOMOS_iPhone_iPad.ipa` into Sideloadly -> enter Apple ID -> click **Start**.
4. On iPhone/iPad: **Settings -> General -> VPN & Device Management -> Trust Developer**.
5. Launch **HSAD KOMOS** — tap the top-right golden gear icon anytime to set your Windows 11 PC IP.

## Iterating New Versions
- Any push to `main` (or tag `v*`) automatically triggers `.github/workflows/release-apps.yml` on Apple `macos-15` to recompile `HSAD_KOMOS_iPhone_iPad.ipa` and `HSAD_KOMOS_Suite_macOS.zip` and update the GitHub Release!
