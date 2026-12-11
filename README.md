# LG Velvet 5G (`caymanlm` / `LM-G900EM`) — LG Dual Screen & Exclusives for Custom ROMs (Magisk / KernelSU)

A **Magisk / KernelSU** module and patch set enabling **LG Dual Screen (`LM-G905N`)** and **LG 3D Sound** on AOSP-based Custom ROMs (tested on **LineageOS 23.2 / Android 16** on **LG Velvet 5G `LM-G900EM` / `caymanlm`**).

> [!WARNING]
> **Very early release (WIP / Early Alpha):** This project is still in a very early stage and has known bugs — including **screen sleep / wake-up quirks** when closing or folding the case, plus several other rough edges. Even so, it is **already very usable for daily dual-screen multitasking**.

> [!IMPORTANT]
> The prebuilt `dist/lg_velvet_aio_ksu.zip` archive is **~197.5 MB** (above GitHub's 100 MB single-file Git limit), so downloadable `.zip` builds are published under [**GitHub Releases**](https://github.com/vilementar/lg-dual-screen-magisk-module/releases).

---

## Features

1. **Custom Launcher Choice on the Dual Screen (Missing in Stock LG UX!):**
   - Unlike the stock LG software, which locked the second screen to LG's own launcher, this module lets you **pick and permanently use any launcher on the Dual Screen** (`CoverDisplayHome` or any 3rd-party launcher from Google Play such as **Lawnchair**, **Nova Launcher**, **Niagara**, etc.).
   - Open the launcher picker anytime from the **`LG Dual Screen → Choose launcher`** notification action or via the **3-dots (`⋮`)** button next to the search icon in `CoverDisplayHome`.
2. **Native LG Dual Screen HALs & System Bridge (`dualscreen-bridge.dex`):**
   - Extracted LG Velvet vendor HALs (`dualscreen@1.1`, `coverdisplay@1.0`, `accessory@1.1`, `touch@1.1`, `display.brightness@1.2`, `display.uevent@1.0`, `usb@1.0`), `libusbhost.so`, VINTF manifest fragments, and touch/input configs (`Vendor_1004_Product_637a.idc` / `.kl`).
   - Supervised by [ds2_supervise.sh](lg_velvet_aio_ksu/ds2_supervise.sh) running `DualScreenBridgeDaemon` (`CoverDisplayPowerBridge`, `Ds2PanelPower`, `ScreenWakeWatcher`, `Ds2TouchSync`).
3. **Hinge Wake/Sleep & Touch Keep-Awake:**
   - **Opening the case** wakes both displays.
   - **Closing the case (`0°`)** puts both displays to sleep.
   - **Folding the case back (`360°`)** checks the proximity sensor (`TYPE_PROXIMITY` in `Ds2TouchSync.sleepMainOnHingeClose`) to turn off **only the second display** while keeping the main display awake.
   - **Touch keep-awake:** Touching the Dual Screen (`/dev/input/event8`, `LGE LMG905N`) forwards `IPowerManager.userActivity(0, ...)` to the main display so the Dual Screen does not turn off when the main screen's inactivity timeout expires.
4. **Stock-like Dual Screen UI (`CoverDisplayHome` + `Launcher3QuickStep`):**
   - **Patched `CoverDisplayHome.apk`:** Removed red `userdebug` watermark, fixed Android 16 crashes (`isExternalAsec`, `UserManager.isDual`, `lgPrivateFlags`, `MathUtils.dist` in `DragController`), hid the 6-dot white app drawer button (`View.GONE`), adjusted bottom icon spacing (`36 px` in `DeviceProfile.updateInsets`), and wired the **3-dots (`⋮`)** overflow button to open the Dual Screen launcher picker.
   - **Patched `Launcher3QuickStep.apk`:** Disabled the desktop taskbar on the second display (`TaskbarManagerImpl.isTaskbarEnabled`) and fixed `getSecondaryHomeIntent()`.
5. **Gesture Navigation, Bottom Pill & Non-Intrusive Notification Controls (`DS2Pill.apk`):**
   - Slim bottom gesture pill (`DS2GesturePill`) rendered on the Dual Screen.
   - **Back:** Swipe inward from the left or right edge of the Dual Screen.
   - **Home:** Quick swipe up from the bottom pill.
   - **Recents:** Swipe up from the bottom pill and hold briefly to open the Dual Screen app switcher overlay.
   - **Persistent `LG Dual Screen` notification** (shown only when the case is attached) with **`Turn off DS2` / `Turn on DS2`** (power toggle) and **`Choose launcher`** actions.
6. **LG 3D Sound & Media:**
   - `libaisound.so`, `libaise_core.so`, `aisound_tune.xml`, `liblgeffectwrapper.so`, `libasphere.so`, `libshoebox.so` with dynamic `audio_effects.xml` injection in [post-fs-data.sh](lg_velvet_aio_ksu/post-fs-data.sh), LG Velvet ringtones/sounds/fonts, and `LGEqualizerSetting` / `LGMusicController` / `LGMusicPicker`.

---

## Package Contents (`lg_velvet_aio_ksu.zip`)

Unpacked `lg_velvet_aio_ksu/` is **~287.5 MB** (**197.5 MB** compressed `.zip`). Heavy live wallpapers (e.g. `SeamlessWallpaper_Circular_Reactive_Space_Cayman`, ~173 MB) are intentionally excluded.

### Active Files Mounted by the Module (`system/` — 140.23 MB + `lge-res.apk` — 35.49 MB)
- **`system/product/media/` (59.74 MB):** Stock ringtones, alarms, notifications, UI sounds, `.ivt` haptic waveforms, and `audio/factory/ORT_test.ogg` (`6.48 MB`).
- **`lge-res.apk` (35.49 MB):** LG framework resources in the module root (copied by `post-fs-data.sh` to `/data/local/tmp/lge-res.apk` for `CoverDisplayHome`).
- **`system/product/fonts/` (22.95 MB):** LG Velvet system fonts.
- **`system/vendor/lib64/` + `lib/` (18.57 MB):** **LG 3D Sound** libraries (`libaise_core.so`, `libaisound.so`, `liblgeffectwrapper.so`, `libasphere.so`, `libshoebox.so`), Dual Screen HAL libraries (`vendor.lge.hardware.*`), `libusbhost.so`, and LG camera components (`camera/components/`).
- **`system/system_ext/priv-app/` (17.41 MB):** Patched `Launcher3QuickStep.apk` (`17.38 MB`) + `DS2Pill.apk` (`0.02 MB`).
- **`system/product/app/` (13.62 MB):** Patched `CoverDisplayHome.apk` (`13.62 MB`).
- **`system/system_ext/app/` (5.64 MB):** `LGMusicPicker` (`3.53 MB`), `LGEqualizerSetting`, `LGMusicController`.
- **`system/system_ext/framework/` + `lib*` + `vendor/bin/` + `overlay/` (~2.26 MB):** HAL binaries, helper jars (`com.lge.sui.jar`, `audiosphere.jar`, `com.lge.camerasolution.jar`), `DS2DesktopFix.apk`, and `dualscreen-bridge.dex` (`0.20 MB`).

### Bundled for Future Implementation (`optional_system_signed_apks/` — 111.43 MB + `reference/` — 0.19 MB)
These files are included in the archive as a base for future porting, **but are not currently mounted or active on the ROM**:
- **`GamePad.apk` (`33.99 MB`)** — LG Dual Screen virtual gamepad (requires platform signing / LG framework porting).
- **`LGPenPrime.apk` (`10.51 MB`)** — Wacom AES active stylus & pen menu.
- **`LGDSManager.apk` (`5.06 MB`)** — Stock LG Dual Screen Manager (requires `android.uid.system`).
- **`LGGameRecorder.apk` (`4.26 MB`), `GameTuner.apk` (`2.91 MB`), `GameTools.apk` (`2.50 MB`)** — LG gaming suite.
- **`CoverDisplayTools.apk` (`1.37 MB`)** & **`DualScreenFirmware.apk` (`0.15 MB`)** — Front cover display tools & firmware updater.
- **`LGCameraSolution.apk` (`0.80 MB`)** & **`com.lge.sui.widget.apk` (`0.77 MB`)** — Additional LG UI/camera libraries.
- **`optional_system_signed_apks/lge-res.apk` (`35.49 MB`)** & **`optional_system_signed_apks/CoverDisplayHome.apk` (`13.62 MB`)** — Backup copies inside the optional directory.
- **`reference/` (`0.19 MB`)** & **`fonts/` (`0.01 MB`)** — Reference audio XML configs (`audio_effects.conf`, `audio_effects.xml`, `mixer_paths.xml`) and LG Smart UI clock fonts (`font_lg_smart_ui_*.ttf`) not wired up yet.
- **`system/vendor/lib*/camera/components/`** — Stock LG camera libraries kept in `/vendor` for future camera porting.

---

## Installation

1. If using **KernelSU**, install an overlay metamodule first (e.g. `meta-overlayfs` or `Magic Mount`). **Magisk** works out of the box.
2. Download `lg_velvet_aio_ksu.zip` from [**Releases**](https://github.com/vilementar/lg-dual-screen-magisk-module/releases) and flash it in **Magisk / KernelSU Manager**.
3. **Important before rebooting:** Remove the phone from the Dual Screen case before tapping **Reboot**, then insert it back into the case after Android has fully booted (see Known Issues below).
4. Check startup logs via:
   ```sh
   adb shell su -c "cat /data/local/tmp/cayman_aio.log"
   ```

---

## Known Issues & Limitations

- **Screen sleep / wake-up quirks:**
  - Hinge-based sleep/wake (`SmartCoverCallback` + `ScreenWakeWatcher` + `TYPE_PROXIMITY` check) can occasionally miss a state transition, take a couple of seconds to wake the second screen after unlocking, or behave inconsistently depending on hinge angle / ambient light. You can always manually toggle the second display via the **`LG Dual Screen`** notification (**`Turn off DS2` / `Turn on DS2`**).
- **Front small OLED cover display — UNTESTED:**
  - The Dual Screen case used for development has a **physically damaged front small OLED display**, so it was impossible to test whether clock/notifications render properly on that outer screen (`coverdisplay@1.0-service` and `CoverDisplayPowerBridge` are running, but outer display output is completely unverified).
- **Rebooting while inserted in the case (`No DP handler found`):**
  - On an unpatched LineageOS kernel, booting while the phone is already inside the case can hit a kernel driver race in `lge_usb_ds3` (`ds_dp_config: No DP handler found`), leaving `Display 2` off and USB stuck in host mode (no USB ADB).
  - **Workaround:** Reboot outside the case and insert after boot, **or** compile the kernel with [caymanlm_0001-lge_ds3-retry-ds_dp_config-on-ENODEV.patch](kernel_patch/caymanlm_0001-lge_ds3-retry-ds_dp_config-on-ENODEV.patch) / [lineage_boot/build_lineage_kernel.sh](lineage_boot/build_lineage_kernel.sh).
- **Lock screen on Dual Screen:**
  - When locked, `SystemUI` only renders a basic small clock `KeyguardPresentation` on `Display 2`. Android 16's lock screen widgets (`GlanceableHub` / `CommunalScene`) are tied exclusively to `Display 0`.
- **`Trebuchet` (`com.android.launcher3`) does not work on the Dual Screen:**
  - `QuickstepLauncher` uses `singleTask` bound to `Display 0`, and LineageOS's built-in `SecondaryDisplayLauncher` renders a blank black screen, so `com.android.launcher3` is filtered out of the DS2 launcher picker. Use `CoverDisplayHome` or any 3rd-party launcher (Lawnchair, Nova, Niagara, etc.) instead.
- **3rd-party launchers with `singleTask`:**
  - Avoid setting the exact same 3rd-party launcher on both `Display 0` and `Display 2` if it uses `singleTask`, as Android may move its single instance between displays. Using e.g. Trebuchet on `Display 0` and Lawnchair / `CoverDisplayHome` on `Display 2` works cleanly.
- **Removed crashing stock LG apps:**
  - `LGCameraApp`, `LGMusic`, `LGHiFiRecorder`, and `GameLauncher` were removed from the AIO build because they crash on Android 16 due to missing LG framework classes (`com.lge.sysprop.ExportedVendorProperties`, `com.lge.os.Build$LGUI_VERSION`).
- **APK signing key (`work/cdh.jks`):**
  - Ignored via `.gitignore`. To rebuild `CoverDisplayHome_patched.apk` or `DS2Pill.apk` locally, generate your own `work/cdh.jks` keystore with `keytool`.

---

## Repository Structure

- `lg_velvet_aio_ksu/` — Main All-in-One Magisk/KSU module.
- `lg_velvet_dualscreen_ksu/` & `lg_velvet_exclusives_ksu/` — Split module variants.
- `work/Ds2TouchSync.java`, `work/ds2pill/` — Touch sync, gestures, pill overlay, launcher picker, and notification controls.
- `work/build_cdh_shim.ps1`, `work/build_cdh_smali_apk.ps1`, `work/build_ds2pill.ps1`, `work/patch_launcher3.ps1` — APK build and smali patching scripts.
- `kernel_patch/` & `lineage_boot/` — `lge_ds3` cold-boot kernel patch and LineageOS + KernelSU-Next build workflow.
