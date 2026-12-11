# LG Velvet 5G (`caymanlm` / `LM-G900EM`) — Dual Screen & LG Exclusives dla Custom ROM (Magisk / KernelSU)

Kompletny moduł **Magisk / KernelSU** oraz zestaw patchy pozwalający uruchomić etui **LG Dual Screen (`LM-G905N`)** oraz silnik **LG 3D Sound** na Custom ROM-ach (przetestowane na **LineageOS 23.2 / Android 16** na **LG Velvet 5G `LM-G900EM` / `caymanlm`**).

> [!IMPORTANT]
> Paczka `dist/lg_velvet_aio_ksu.zip` ma ok. **197.5 MB** (przekracza limit 100 MB pojedynczego pliku w Git), dlatego gotowe archiwum `.zip` należy publikować w zakładce **GitHub Releases**, a w samym repozytorium znajdują się pliki modułu, źródła patchy oraz skrypty budujące.

---

## Co działa i jakie funkcje zawiera moduł

1. **Natywne HAL-e Dual Screen i mostek systemowy (`dualscreen-bridge.dex`):**
   - HAL-e wyciągnięte ze stocka Velvet: `dualscreen@1.1`, `coverdisplay@1.0`, `accessory@1.1`, `touch@1.1`, `display.brightness@1.2`, `display.uevent@1.0`, `usb@1.0`, `libusbhost.so`, fragment VINTF oraz profile wejścia (`Vendor_1004_Product_637a.idc` / `.kl`).
   - `DualScreenBridgeDaemon` (`CoverDisplayPowerBridge`, `Ds2PanelPower`, `ScreenWakeWatcher`, `Ds2TouchSync`) uruchamiany przez [ds2_supervise.sh](lg_velvet_aio_ksu/ds2_supervise.sh).
2. **Wybudzanie i wygaszanie jak w oryginale:**
   - **Otwarcie klapki** wybudza oba ekrany.
   - **Zamknięcie klapki do przodu (`0°`)** usypia oba ekrany.
   - **Wygięcie etui do tyłu (`360°`)** (rozpoznawane przez czujnik zbliżeniowy `TYPE_PROXIMITY` w `Ds2TouchSync.sleepMainOnHingeClose`) wygasza **tylko drugi ekran**, zostawiając główny ekran włączony.
   - **Podtrzymanie wybudzenia:** dotykanie drugiego ekranu (`/dev/input/event8`, `LGE LMG905N`) wysyła `IPowerManager.userActivity(0, ...)` do głównego ekranu, dzięki czemu DS2 nie wygasa po upływie limitu bezczynności ekranu głównego.
3. **Wygląd i launcher Dual Screen (`CoverDisplayHome` + `Launcher3QuickStep`):**
   - **Spatchowany `CoverDisplayHome.apk`:** usunięty czerwony znak wodny `userdebug`, naprawione crashe na Androidzie 16 (`isExternalAsec`, `UserManager.isDual`, `lgPrivateFlags`, `MathUtils.dist` w `DragController`), ukryta biała ikonka z 6 kropkami (`View.GONE`), dolny odstęp ikon (`36 px` w `DeviceProfile.updateInsets`), a przycisk **3 kropek (`⋮`)** obok lupki otwiera wybór launchera DS2.
   - **Spatchowany `Launcher3QuickStep.apk`:** wyłączony dolny desktopowy pasek zadań (`TaskbarManagerImpl.isTaskbarEnabled`) na drugim ekranie oraz poprawione `getSecondaryHomeIntent()`.
4. **Gesty, belka nawigacji, wybór launchera i sterowanie z powiadomienia (`DS2Pill.apk`):**
   - Cienka dolna belka gestów (`DS2GesturePill`) na drugim ekranie.
   - **Wstecz:** przesunięcie od lewej lub prawej krawędzi DS2 do środka.
   - **Ekran główny (Home):** szybki ruch z dołu ekranu w górę.
   - **Ostatnie aplikacje (Recents):** ruch z dołu ekranu w górę z krótkim przytrzymaniem (otwiera nakładkę ostatnich aplikacji na DS2).
   - **Wybór dowolnego launchera na DS2:** w powiadomieniu **`LG Dual Screen → Wybierz launcher`** lub pod **3 kropkami (`⋮`)** w `CoverDisplayHome` można wybrać `CoverDisplayHome` albo dowolny zewnętrzny launcher ze Sklepu Play (np. **Lawnchair**, **Nova Launcher**, **Niagara**) — wybór jest zapamiętywany trwale dla `Display 2`.
   - **Powiadomienie `LG Dual Screen`:** przyciski **`Wyłącz DS2` / `Włącz DS2`** oraz **`Wybierz launcher`** (widoczne tylko gdy etui jest podpięte).
5. **LG 3D Sound i multimedia:**
   - Biblioteki `libaisound.so`, `libaise_core.so`, `aisound_tune.xml`, `liblgeffectwrapper.so`, `libasphere.so`, `libshoebox.so` wraz z dynamicznym patchem `audio_effects.xml` w [post-fs-data.sh](lg_velvet_aio_ksu/post-fs-data.sh), dzwonki i czcionki LG Velvet oraz usługi `LGEqualizerSetting` / `LGMusicController` / `LGMusicPicker`.

---

## Zawartość paczki `lg_velvet_aio_ksu.zip` i co ile zajmuje

Cała rozpakowana zawartość `lg_velvet_aio_ksu/` ma **~287.5 MB** (po kompresji ZIP **197.5 MB**). Brak tu ciężkich animowanych tapet LG (np. reaktywna tapeta `SeamlessWallpaper_Circular_Reactive_Space_Cayman` ~173 MB została celowo pominięta).

### Aktywne elementy montowane przez moduł (`system/` — 140.23 MB + `lge-res.apk` — 35.49 MB)
- **`system/product/media/` (59.74 MB):** oryginalne dzwonki, alarmy, powiadomienia, dźwięki UI, pliki haptyczne `.ivt` oraz testowy plik `audio/factory/ORT_test.ogg` (`6.48 MB`).
- **`lge-res.apk` (35.49 MB):** zasoby frameworka LG w katalogu głównym modułu (kopiowane przez `post-fs-data.sh` do `/data/local/tmp/lge-res.apk` dla `CoverDisplayHome`).
- **`system/product/fonts/` (22.95 MB):** czcionki systemowe z LG Velvet.
- **`system/vendor/lib64/` + `lib/` (18.57 MB):** biblioteki **LG 3D Sound** (`libaise_core.so`, `libaisound.so`, `liblgeffectwrapper.so`, `libasphere.so`, `libshoebox.so`), HAL-e Dual Screen (`vendor.lge.hardware.*`), `libusbhost.so` oraz komponenty kamer LG (`camera/components/`).
- **`system/system_ext/priv-app/` (17.41 MB):** spatchowany `Launcher3QuickStep.apk` (`17.38 MB`) + `DS2Pill.apk` (`0.02 MB`).
- **`system/product/app/` (13.62 MB):** spatchowany `CoverDisplayHome.apk` (`13.62 MB`).
- **`system/system_ext/app/` (5.64 MB):** `LGMusicPicker` (`3.53 MB`), `LGEqualizerSetting`, `LGMusicController`.
- **`system/system_ext/framework/` + `lib*` + `vendor/bin/` + `overlay/` (~2.26 MB):** binarki HAL, biblioteki pomocnicze (`com.lge.sui.jar`, `audiosphere.jar`, `com.lge.camerasolution.jar`), `DS2DesktopFix.apk` oraz `dualscreen-bridge.dex` (`0.20 MB`).

### Elementy spakowane w paczce, ale jeszcze niezaimplementowane (`optional_system_signed_apks/` — 111.43 MB + `reference/` — 0.19 MB)
Te pliki znajdują się obecnie w archiwum jako baza do dalszego rozwoju, **ale nie są aktywnie montowane ani używane na Custom ROM-ie** (planowane do ewentualnej implementacji / portowania w przyszłości):
- **`GamePad.apk` (`33.99 MB`)** — wirtualny kontroler LG na drugi ekran (wymaga podpisu platformy / frameworka LG).
- **`LGPenPrime.apk` (`10.51 MB`)** — obsługa aktywnego rysika Wacom AES i menu pióra.
- **`LGDSManager.apk` (`5.06 MB`)** — oryginalny menedżer Dual Screen LG (wymaga `android.uid.system`).
- **`LGGameRecorder.apk` (`4.26 MB`), `GameTuner.apk` (`2.91 MB`), `GameTools.apk` (`2.50 MB`)** — pakiet narzędzi gamingowych LG.
- **`CoverDisplayTools.apk` (`1.37 MB`)** i **`DualScreenFirmware.apk` (`0.15 MB`)** — narzędzia przedniego ekranu i aktualizator firmware etui.
- **`LGCameraSolution.apk` (`0.80 MB`)** i **`com.lge.sui.widget.apk` (`0.77 MB`)** — dodatkowe biblioteki UI/kamery LG.
- **`optional_system_signed_apks/lge-res.apk` (`35.49 MB`)** i **`optional_system_signed_apks/CoverDisplayHome.apk` (`13.62 MB`)** — zapasowe kopie w folderze opcjonalnym (to one wraz z powyższymi APK-ami odpowiadają za 111.43 MB wagi paczki).
- **`reference/` (`0.19 MB`)** i **`fonts/` (`0.01 MB`)** — referencyjne pliki XML audio (`audio_effects.conf`, `audio_effects.xml`, `mixer_paths.xml`) oraz czcionki zegara LG (`font_lg_smart_ui_*.ttf`) niepodpięte jeszcze pod zewnętrzny ekran.
- **`system/vendor/lib*/camera/components/`** — biblioteki kamery LG umieszczone w `/vendor` na wypadek przyszłego portowania aparatu LG.

---

## Instalacja

1. Jeśli używasz **KernelSU**, zainstaluj najpierw metamoduł overlay (np. `meta-overlayfs` lub `Magic Mount`). W **Magisk** nie jest wymagany.
2. Pobierz `lg_velvet_aio_ksu.zip` (z Releases lub zbuduj lokalnie) i zainstaluj go w **Magisk / KernelSU Manager**.
3. **Ważne przy restarcie:** przed kliknięciem **Uruchom ponownie** wyjmij telefon z etui Dual Screen, a po pełnym uruchomieniu Androida włóż go z powrotem do etui (patrz znane błędy poniżej).
4. Log startowy modułu można sprawdzić poleceniem:
   ```sh
   adb shell su -c "cat /data/local/tmp/cayman_aio.log"
   ```

---

## Znane błędy i ograniczenia

- **Przedni mały ekran OLED (zewnętrzny zegar na klapce) — niezweryfikowany:**
  - Egzemplarz etui użyty podczas testów ma **fizycznie uszkodzony przedni mały wyświetlacz OLED**, więc nie było możliwości sprawdzenia, czy i w jakim zakresie wyświetla on zegar/powiadomienia na Custom ROM-ie (usługa `coverdisplay@1.0-service` i `CoverDisplayPowerBridge` działają w tle, ale sam obraz na małym ekranie nie jest przetestowany).
- **Restart telefonu wpiętego w etui (`No DP handler found`):**
  - Na niezmodyfikowanym kernelu LineageOS start systemu z telefonem włożonym już w etui potrafi trafić na wyścig inicjalizacji sterownika `lge_usb_ds3` (`ds_dp_config: No DP handler found`), przez co `Display 2` nie wstaje i kontroler USB może zostać w trybie hosta (brak ADB po USB).
  - **Obejście:** uruchamiać telefon wyjęty z etui i wkładać go po starcie systemu **albo** zbudować kernel z łatką z katalogu `kernel_patch/` ([caymanlm_0001-lge_ds3-retry-ds_dp_config-on-ENODEV.patch](kernel_patch/caymanlm_0001-lge_ds3-retry-ds_dp_config-on-ENODEV.patch) / skrypt [lineage_boot/build_lineage_kernel.sh](lineage_boot/build_lineage_kernel.sh)).
- **Ekran blokady i zegar na drugim ekranie:**
  - Na zablokowanym telefonie `SystemUI` wyświetla na `Display 2` jedynie podstawową prezentację z małym zegarem (`KeyguardPresentation`). Strona widżetów ekranu blokady (`GlanceableHub` / `CommunalScene`) w Androidzie 16 jest powiązana wyłącznie z `Display 0` i nie przenosi się automatycznie na drugi ekran.
- **`Trebuchet` (`com.android.launcher3`) nie działa na drugim ekranie:**
  - Główna aktywność `QuickstepLauncher` ma `launchMode="singleTask"` przypięte do `Display 0`, a wbudowane `SecondaryDisplayLauncher` w LineageOS renderuje pusty czarny ekran — dlatego `com.android.launcher3` jest odfiltrowane z selektora launchera DS2. Zamiast niego działa `CoverDisplayHome` oraz zewnętrzne launchery (np. Lawnchair, Nova, Niagara).
- **Zewnętrzne launchery z `singleTask`:**
  - Jeśli ten sam zewnętrzny launcher (np. Nova) zostanie ustawiony jednocześnie jako domyślny na ekranie głównym i wybrany dla Dual Screen, Android może przenosić jego pojedynczą instancję między ekranami. Zaleca się używanie innego launchera na głównym ekranie (np. Trebuchet) i innego na DS2 (np. `CoverDisplayHome` lub Lawnchair).
- **Usunięte aplikacje stockowe LG:**
  - `LGCameraApp`, `LGMusic`, `LGHiFiRecorder` i `GameLauncher` zostały usunięte z paczki AIO, ponieważ na Androidzie 16 wywoływały crashe z powodu brakujących klas/zasobów frameworka LG (`com.lge.sysprop.ExportedVendorProperties`, `com.lge.os.Build$LGUI_VERSION`).
- **Prywatny klucz podpisywania APK (`work/cdh.jks`):**
  - Jest ignorowany przez `.gitignore`. Aby lokalnie przebudować `CoverDisplayHome_patched.apk` lub `DS2Pill.apk`, należy wygenerować własny keystore `work/cdh.jks` (`keytool`).

---

## Struktura repozytorium

- `lg_velvet_aio_ksu/` — główny moduł All-in-One KSU/Magisk (skrypty, HAL-e, `dualscreen-bridge.dex`, zmodyfikowane APK-i).
- `lg_velvet_dualscreen_ksu/` i `lg_velvet_exclusives_ksu/` — warianty podzielone na osobne moduły.
- `work/Ds2TouchSync.java`, `work/ds2pill/` — źródła obsługi dotyku, gestów, belki, selektora launchera i powiadomienia `DS2Pill`.
- `work/build_cdh_shim.ps1`, `work/build_cdh_smali_apk.ps1`, `work/build_ds2pill.ps1`, `work/patch_launcher3.ps1` — skrypty budujące i patchujące APK-i.
- `kernel_patch/` i `lineage_boot/` — łatka kernela `lge_ds3` na wyścig cold-boot oraz konfiguracja kompilacji kernela LineageOS + KSU-Next.
