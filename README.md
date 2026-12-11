# LG Velvet 5G (`caymanlm` / `LM-G900EM`) — LG Dual Screen & Exclusives for Custom ROMs (Magisk / KernelSU)

A **Magisk / KernelSU** module enabling **LG Dual Screen (`LM-G905N`)** and **LG 3D Sound** on AOSP-based Custom ROMs (tested on **LineageOS 23.2 / Android 16** on **LG Velvet 5G `LM-G900EM` / `caymanlm`**).

> [!WARNING]
> **Very early release (WIP / Early Alpha):** This project is still in an early stage and has known bugs — especially around **hinge sleep/wake behavior** — though it is already very usable for daily dual-screen multitasking.

> [!IMPORTANT]
> The prebuilt `dist/lg_velvet_aio_ksu.zip` archive is **~197.5 MB** (above GitHub's 100 MB single-file Git limit), so downloadable `.zip` builds are published under [**GitHub Releases**](https://github.com/vilementar/lg-dual-screen-magisk-module/releases).

---

## Implemented Features

- **Custom Launcher Support on the Dual Screen (Missing in Stock LG UX):**
  - Unlike stock LG software, you can **choose and permanently use any launcher on the Dual Screen** (`CoverDisplayHome` or any 3rd-party launcher from Google Play such as **Lawnchair**, **Nova Launcher**, **Niagara**, etc.).
  - Accessible anytime via **`LG Dual Screen → Choose launcher`** in the notification or the **3-dots (`⋮`)** button next to search in `CoverDisplayHome`.
- **Full Dual Screen Hardware Bring-up:**
  - Stock LG Dual Screen vendor HALs (`dualscreen@1.1`, `coverdisplay@1.0`, `accessory@1.1`, `touch@1.1`, `display.brightness@1.2`, `display.uevent@1.0`, `usb@1.0`) + `dualscreen-bridge.dex` service.
  - Touch keep-awake: touching the Dual Screen keeps the main display awake so DS2 does not time out during use.
- **Clean Dual Screen UI & Gesture Navigation:**
  - Stock LG `CoverDisplayHome` launcher adapted for AOSP Custom ROMs, with desktop taskbar disabled on the second display.
  - Slim bottom gesture pill with **Back** (left/right edge swipe), **Home** (quick swipe up), and **Recent apps** (swipe up & hold).
  - Persistent **`LG Dual Screen`** notification (when attached) with **`Turn off DS2` / `Turn on DS2`** and **`Choose launcher`** buttons.
  - Localized UI: **English** by default on any non-Polish Android system, **Polish** when system language is Polish.
- **LG 3D Sound & Stock Media:**
  - LG 3D Sound audio effects (`libaisound.so`, `libaise_core.so`, `liblgeffectwrapper.so`, `libasphere.so`, `libshoebox.so`) with dynamic `audio_effects.xml` patching, plus LG Velvet ringtones, notification sounds, and fonts.

---

## Work in Progress (Future Plans)

- **Porting Stock LG Apps:** Several stock LG apps and tools (such as `GamePad`, `LGPenPrime`, `LGDSManager`, `LGCameraApp`, `LGMusic`, `LGHiFiRecorder`, `CoverDisplayTools`, etc.) are bundled in the repo/optional folder for reference, and I am **actively working on porting them as a working module for Custom ROMs**.

---

## Installation

1. If using **KernelSU**, install an overlay metamodule first (e.g. `meta-overlayfs` or `Magic Mount`). **Magisk** works out of the box.
2. Download `lg_velvet_aio_ksu.zip` from [**Releases**](https://github.com/vilementar/lg-dual-screen-magisk-module/releases) and flash it in **Magisk / KernelSU Manager**.
3. **Important before rebooting:** Remove the phone from the Dual Screen case before rebooting, then insert it back after Android finishes booting.
4. Recommended: **Disable "Tap to wake"** in Android display settings to prevent accidental wake-ups inside the closed case.

---

## Known Issues

- **Screen sleep / wake-up quirks:**
  - Folding the Dual Screen **360° backwards** can briefly turn off / flicker the display.
  - When the case is **closed**, the screen can occasionally wake itself back up or fail to turn off — for now, it is safer to **lock/turn off the phone with the power button** and **disable Tap to wake** in settings.
  - You can also toggle the second screen manually anytime via **`LG Dual Screen → Turn off DS2 / Turn on DS2`** in the notification shade.
- **Front small OLED cover display — UNTESTED:**
  - The Dual Screen case used for testing has a **physically damaged outer OLED display**, so clock/notifications on the small front screen could not be verified.
- **Rebooting while inside the case (`No DP handler found`):**
  - On an unpatched LineageOS kernel, booting while already inside the case can hit a kernel USB/DP driver race. Reboot outside the case and attach afterward (or build a kernel with the `lge_ds3` patch in `kernel_patch/`).
- **`Trebuchet` (`com.android.launcher3`) does not work on the Dual Screen:**
  - LineageOS's built-in launcher does not render a usable desktop on `Display 2` and is filtered out from the DS2 picker. Use `CoverDisplayHome` or any 3rd-party launcher instead.
- **Lock screen on Dual Screen:**
  - Displays only the basic small system clock (`KeyguardPresentation`); Android lock screen widgets (`GlanceableHub`) remain on `Display 0`.
