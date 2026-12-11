#!/system/bin/sh
SKIPUNZIP=0

ui_print "===================================================="
ui_print "  LG Velvet (caymanlm) All-in-One KSU/Magisk"
ui_print "  Dual Screen + LG 3D Sound + Exclusives + Media"
ui_print "===================================================="

DEV=$(getprop ro.product.device)
HW=$(getprop ro.boot.hardware)
SDK=$(getprop ro.build.version.sdk)
ui_print "- Urządzenie: $DEV (hw=$HW), Android SDK=$SDK"

if [ "$DEV" != "caymanlm" ] && [ "$HW" != "caymanlm" ]; then
  ui_print "! UWAGA: Moduł zbudowany pod LG Velvet 5G (caymanlm)."
  ui_print "! Wykryto: $DEV / $HW — instaluję mimo to."
fi

if [ "$KSU" = "true" ]; then
  ui_print "- Wykryto KernelSU (ver=$KSU_VER / $KSU_VER_CODE)."
  ui_print "- PAMIĘTAJ: W KernelSU do montowania /system i /vendor potrzebny jest"
  ui_print "  metamoduł overlay (np. meta-overlayfs lub Magic Mount)!"
fi

# 1. Sprawdź wsparcie Dual Screen w kernelu
DS_KERNEL_OK=0
if [ -d /sys/class/dualscreen/ds2 ] || [ -d /sys/devices/platform/soc/soc:lge_usb_ds3 ]; then
  DS_KERNEL_OK=1
elif [ -r /proc/config.gz ] && zcat /proc/config.gz 2>/dev/null | grep -q "CONFIG_LGE_DUAL_SCREEN=y"; then
  DS_KERNEL_OK=1
fi

if [ "$DS_KERNEL_OK" -eq 1 ]; then
  ui_print "- OK: Kernel obsługuje Dual Screen (lge_usb_ds3 / ds2)."
else
  ui_print "! OSTRZEŻENIE: Obecny kernel nie ma /sys/class/dualscreen/ds2 ani CONFIG_LGE_DUAL_SCREEN=y!"
fi

# 2. Tryb bezpieczny na GSI / stockowym /vendor (pomijaj przy aktualizacji własnego modułu!)
SELF_VENDOR_MOUNTED=0
if [ -d /data/adb/modules/lg_velvet_aio_ksu/system/vendor ] || [ -d /data/adb/modules/lg_velvet_dualscreen_ksu/system/vendor ]; then
  SELF_VENDOR_MOUNTED=1
fi

if [ "$SELF_VENDOR_MOUNTED" -eq 0 ] && [ -x /vendor/bin/hw/vendor.lge.hardware.dualscreen@1.1-service ]; then
  ui_print "- Wykryto stockowe HAL-e Dual Screen w /vendor (GSI/stock) — zachowuję oryginalne."
  rm -rf "$MODPATH/system/vendor/bin" \
         "$MODPATH/system/vendor/etc/init" \
         "$MODPATH/system/vendor/etc/vintf" \
         "$MODPATH/system/vendor/lib/vendor.lge.hardware."* \
         "$MODPATH/system/vendor/lib64/vendor.lge.hardware."* \
         "$MODPATH/system/vendor/lib/hw/vendor.lge.hardware."* \
         "$MODPATH/system/vendor/lib64/hw/vendor.lge.hardware."* \
         "$MODPATH/system/vendor/lib/libusbhost.so" \
         "$MODPATH/system/vendor/lib64/libusbhost.so"
fi

if [ "$SELF_VENDOR_MOUNTED" -eq 0 ] && [ -f /vendor/lib64/soundfx/libaisound.so ] && [ -f /vendor/etc/aisound_tune.xml ]; then
  ui_print "- Wykryto stockowe biblioteki LG 3D Sound w /vendor — zachowuję oryginalne."
  rm -rf "$MODPATH/system/vendor/lib/soundfx" \
         "$MODPATH/system/vendor/lib64/soundfx" \
         "$MODPATH/system/vendor/lib/libaise_core.so" \
         "$MODPATH/system/vendor/lib64/libaise_core.so" \
         "$MODPATH/system/vendor/etc/aisound_tune.xml"
fi

# 3. RRO DS2DesktopFix dotyczy Androida 15/16+ (SDK >= 35)
if [ -n "$SDK" ] && [ "$SDK" -lt 35 ]; then
  ui_print "- Android SDK=$SDK (<15): pomijam RRO DS2DesktopFix."
  rm -f "$MODPATH/system/product/overlay/DS2DesktopFix.apk"
fi

# 4. Uprawnienia plików
rm -rf /data/system/package_cache/*Launcher3* /data/system/package_cache/*DS2Pill* /data/system/package_cache/*CoverDisplayHome* 2>/dev/null
set_perm_recursive "$MODPATH" 0 0 0755 0644
[ -d "$MODPATH/system/vendor/bin" ] && set_perm_recursive "$MODPATH/system/vendor/bin" 0 2000 0755 0755
set_perm "$MODPATH/post-fs-data.sh" 0 0 0755
set_perm "$MODPATH/service.sh" 0 0 0755
set_perm "$MODPATH/ds2_supervise.sh" 0 0 0755

ui_print "- Gotowe! Uruchom ponownie telefon."
ui_print "- Logi po starcie: /data/local/tmp/cayman_aio.log"
