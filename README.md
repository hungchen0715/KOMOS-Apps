# HSAD x KOMOS — Public App Builds & Iteration Hub

Public build & release repository for **HSAD x KOMOS** cross-platform client apps (iPhone, iPad, macOS, Windows 11, and TouchOSC).

## What's New in `v2.6.0`
- **100% Pure-English All-Ages 3×5 Starter Packs**: Ready-to-play out of the box on iPhone (`/mobile`) and iPad/Desktop (`/`) with **5 Kids Songs**, **5 Family Songs**, and **5 Adult Club Anthems** — plus **Rainbow Toy Piano**, **⭐ Twinkle Star** follow-the-lights game, and 8 playful Kids fun sounds.
- **Real-Time DJ Vinyl Scratch & Physics Engine**: Velocity & direction-sensitive Web Audio scratch (works with or without a track playing!), **Inertia Flywheel**, **High-Speed Backspin**, **Hold-to-Brake**, **3 Mode-Specific Scratch Timbres**, **Neon Laser Needle**, and **🔥 Scratch Combo** arcade scoring.
- **Unified `🎚 DAW` Studio Tab (Plan A)**: Control **Ableton Live (OSC + MIDI)**, **Cubase / Nuendo (MCU 14-bit)**, and **Pro Tools (HUI)** with a 4×4 Live Session Clip & Scene Matrix, 8-Channel Mixing Console, Live Protocol Wire Monitor, and a built-in **4-Stem Multi-Track Jam Engine** (zero conflict with Mixxx Ch 1).
- **iPhone Native Audio & Thumb Ergonomics**: Built-in Web Audio + WAV sampler engine for every Party DJ / Pro DJ button (`🔊 Sound` / `🔇 PA Only` toggle) plus Dynamic Island & gear-button safe clearance.

## Download Latest Built Apps (`Releases`)
Go to **[Releases](https://github.com/hungchen0715/KOMOS-Apps/releases)** to download the latest builds:
- **`HSAD_KOMOS_iPhone_iPad.ipa`** — Native Universal iPhone & iPad App (unsigned arm64, ready to drag directly into **Sideloadly**).
- **`HSAD_KOMOS_Suite.exe`** — Standalone Windows 11 Master Host (DJ Console, DAW Studio, 12-Shader VJ, Party Games, Stage Motion, Media Push to iPhone/iPad).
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
