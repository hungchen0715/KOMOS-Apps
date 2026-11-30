# HSAD x KOMOS — 4-Device Live Collaboration Playbook (Windows 11 PC / MacBook / iPad / iPhone)

## 1. Live Production Architecture & Role Split

All four devices connect to the **same dedicated Wi-Fi / LAN** (preferably Windows 11 PC wired via Ethernet to the router):

| Device | Live Role | Primary Responsibilities | Audio Policy | URL / App |
|---|---|---|---|---|
| **Windows 11 PC** | **Master Server, PA Audio & Media Hub** | Runs `HSAD_KOMOS_Suite.exe` (`:8080`, `:8090`, `:8100`), Mixxx 2.5 + loopMIDI, HDMI LED Wall (`/visuals`, `:8090/`, `:8100/`), and uploads/pushes new songs & videos to all iOS/Mac devices. | **PA Master ON** *(Only device wired to venue speakers)* | `HSAD_KOMOS_Suite.exe` & `http://localhost:8080/` |
| **MacBook** | **Show Director, VJ & Hot Backup** | Runs Stage 4 Director (`/director`), monitors live 4-device roster, fires 8-segment Run-of-Show cues, controls VJ Shaders & Party Games (`:8090`), and stands by as Hot Backup (`HSAD_KOMOS_Suite.app`). | **Remote Mode (Audio OFF)** *(Prevents venue double-echo)* | `http://<WIN11_IP>:8080/director` & `http://<WIN11_IP>:8080/` |
| **iPad** | **Hands-On Pro DJ & Interactive Booth** | Runs `/` in full-screen Safari PWA (`Mixxx 1:1 Pro` Roland DJ-505 deck + `Party DJ` guest mode) or native TouchOSC (`.tosc`). Receives live Win11 song/video pushes to cue straight onto Deck 1/2. | **Remote Mode (Audio OFF)** *(Optional headphone preview)* | `http://<WIN11_IP>:8080/` (PWA) or TouchOSC Bridge |
| **iPhone** | **Roving Stage MC & Pocket Media Receiver** | Runs `/mobile` portrait PWA in the MC's hand on stage: fires Host SFX, BGM Duck (25%), Stage Videos, and receives instant Song/Video push cards from Windows 11 (Play / Save / Load Deck). | **Remote Control / Personal Preview Only** | `http://<WIN11_IP>:8080/mobile` |

> **Smart Audio Guard**: The console automatically keeps PA Audio **ON** on `localhost` (Windows 11 PC) and defaults remote Wi-Fi clients (MacBook / iPad) to **Remote Mode (Win11 PA)** so there is never accidental double-echo in the ballroom.

---

## 2. Windows 11 PC Setup (Master Host + Media Push)
1. Double-click `HSAD_KOMOS_Suite.exe` to start all 3 embedded servers (`:8080`, `:8090`, `:8100`).
2. **Upload & Push New Songs/Videos to iPhones & iPads**:
   - **Desktop one-click**: Click **`UPLOAD NEW SONGS & VIDEOS -> PUSH TO ALL iPHONES & iPADS`** in the launcher window.
   - **Web drag-and-drop**: Open `http://localhost:8080/` -> **`Media Push`** tab -> drag `.mp3/.wav/.m4a/.mp4/.mov/.webm` files (up to 500 MB each).
   - Songs automatically enter Deck 1 & Deck 2; videos support HTTP 206 Byte-Range streaming on iOS Safari and one-click **Play on VJ Stage** (`/visuals`).

## 3. MacBook Setup (Director / VJ / Hot Backup)
- **As Show Director (Recommended with Win11 PC)**: Open Chrome/Safari on the MacBook to `http://<WIN11_IP>:8080/director` (and `/` in a second tab for VJ/Media monitoring).
- **As Standalone Mac Host / Hot Backup**:
  1. Copy the `KOMOS` folder to the MacBook.
  2. First run: Double-click `macos-app/Install_and_Run_macOS.command` (or run `chmod +x macos-app/Install_and_Run_macOS.command && ./macos-app/Install_and_Run_macOS.command`). It sets up `.venv-macos` and installs `HSAD_KOMOS_Console.midi.xml` into Mixxx automatically.
  3. Subsequent runs: Double-click `macos-app/HSAD_KOMOS_Suite.app`.
  4. Enable macOS built-in **IAC Driver** via **Audio MIDI Setup -> Window -> Show MIDI Studio** to connect Mixxx 2.5 1:1.
  5. Optional `.dmg` build on macOS: `./macos-app/build_macos_dmg.sh`.

## 4. iPad & iPhone Setup (10-Second QR Pairing)
1. Open the **`Media Push`** tab on Windows 11 PC (`http://localhost:8080/`).
2. Scan the **iPhone QR Code** (`/mobile`) with iPhone Camera -> Safari -> **Share -> Add to Home Screen**.
3. Scan the **iPad QR Code** (`/`) with iPad Camera -> Safari -> **Share -> Add to Home Screen** (landscape full-screen PWA).
4. Verify all 4 slots light up **`ONLINE`** in the **4-Device Live Collaboration Roster**.
