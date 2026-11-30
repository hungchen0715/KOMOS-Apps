# HSAD x KOMOS — Native Universal iPhone & iPad App (.ipa for Sideloadly)

This folder contains a **100% pure Swift / SwiftUI + WKWebView Universal iOS & iPadOS App** (`iOS 15.0+`, iPhone + iPad, zero npm/CocoaPods dependencies):

- **Auto Device Routing**: Automatically opens `/mobile` on **iPhone** (portrait MC & Media Inbox) and `/` on **iPad** (landscape 1:1 Hardware Pro DJ Deck).
- **Native Media Download & Share**: Tapping **Save to iPhone / Download** on songs & videos pushed from Windows 11 opens the native iOS Share Sheet (Save to Files / Photos / AirDrop).
- **Screen Always-On**: Keeps iPhone & iPad awake throughout the live party.
- **Built-In Host Settings**: Tap the subtle golden gear button in the top-right corner anytime to change your Windows 11 PC / MacBook IP and test `/api/health`.

## Option A — Build `.ipa` for Sideloadly on Your MacBook (1 Click, ~20 sec)
1. Copy `KOMOS/ios-app/` to your MacBook (with Xcode installed).
2. Double-click **`Build_iOS_IPA_for_Sideloadly.command`** (or run `chmod +x build_ipa_for_sideloadly.sh && ./build_ipa_for_sideloadly.sh`).
3. It outputs **`HSAD_KOMOS_iPhone_iPad.ipa`** right in `ios-app/`.
4. Open **Sideloadly** on Windows 11 or MacBook -> drag **`HSAD_KOMOS_iPhone_iPad.ipa`** -> connect iPhone/iPad -> click **Start**!

## Option B — Build `.ipa` in the Cloud via GitHub Actions (No Mac Required)
1. Push `ios-app/` to any GitHub repository (`.github/workflows/build-ios-ipa.yml` is already included).
2. Go to **GitHub -> Actions -> Build HSAD KOMOS iOS IPA -> Run workflow**.
3. Download **`HSAD_KOMOS_iPhone_iPad_IPA`** artifact and drag the `.ipa` into **Sideloadly**!

## Option C — Instant Install Right Now (No Xcode, No 7-Day Expiry)
- Download `instant-install/HSAD_KOMOS_iPhone.mobileconfig` (or `HSAD_KOMOS_iPad.mobileconfig`) directly on iPhone/iPad from `http://<WIN11_IP>:8080/` (**Media Push** tab) -> **Settings -> Profile Downloaded -> Install**.
