#!/system/bin/sh
SKIPUNZIP=0

ui_print "================================================"
ui_print "  LG Velvet Dual Screen (caymanlm) - KSU/Magisk"
ui_print "================================================"

DEV=$(getprop ro.product.device)
HW=$(getprop ro.boot.hardware)
SDK=$(getprop ro.build.version.sdk)
ui_print "- Urządzenie: $DEV (hw=$HW), Android SDK=$SDK"

if [ "$DEV" != "caymanlm" ] && [ "$HW" != "caymanlm" ]; then
  ui_print "! UWAGA: Ten moduł został zbudowany pod LG Velvet 5G (caymanlm)."
  ui_print "! Wykryto: $DEV / $HW — instaluję mimo to, ale zachowaj ostrożność."
fi

if [ "$KSU" = "true" ]; then
  ui_print "- Wykryto KernelSU (ver=$KSU_VER / $KSU_VER_CODE)."
  ui_print "- PAMIĘTAJ: W KernelSU do montowania /system i /vendor wymagany jest"
  ui_print "  metamoduł overlay (np. meta-overlayfs lub Magic Mount)!"
fi

# Sprawdź warstwę kernela (czy custom kernel ma sterownik lge_ds3 / ds2)
DS_KERNEL_OK=0
if [ -d /sys/class/dualscreen/ds2 ] || [ -d /sys/devices/platform/soc/soc:lge_usb_ds3 ]; then
  DS_KERNEL_OK=1
elif [ -r /proc/config.gz ] && zcat /proc/config.gz 2>/dev/null | grep -q "CONFIG_LGE_DUAL_SCREEN=y"; then
  DS_KERNEL_OK=1
fi

if [ "$DS_KERNEL_OK" -eq 1 ]; then
  ui_print "- OK: Kernel obsługuje LG Dual Screen (lge_ds3 / ds2)."
else
  ui_print "!"
  ui_print "! OSTRZEŻENIE (KERNEL):"
  ui_print "! Obecny kernel nie ma aktywnego /sys/class/dualscreen/ds2"
  ui_print "! ani CONFIG_LGE_DUAL_SCREEN=y!"
  ui_print "!"
fi

# Jeśli stock /vendor (np. na GSI) już ma usługi dualscreen, nie nadpisuj HAL-i z /vendor
if [ -x /vendor/bin/hw/vendor.lge.hardware.dualscreen@1.1-service ]; then
  ui_print "- Wykryto istniejące HAL-e Dual Screen w /vendor (np. GSI/stock)."
  ui_print "- Zachowuję stockowe HAL-e /vendor; instaluję bridge daemon, IDC i overlay."
  rm -rf "$MODPATH/system/vendor/bin" \
         "$MODPATH/system/vendor/lib" \
         "$MODPATH/system/vendor/lib64" \
         "$MODPATH/system/vendor/etc/init" \
         "$MODPATH/system/vendor/etc/vintf"
fi

# Na starszych Androidach (<15) DS2DesktopFix.apk RRO dotyczy głównie A15/16 Taskbar/DesktopMode
if [ -n "$SDK" ] && [ "$SDK" -lt 35 ]; then
  ui_print "- Android SDK=$SDK (<15): usuwam RRO DS2DesktopFix (przeznaczone dla A15/A16)."
  rm -f "$MODPATH/system/product/overlay/DS2DesktopFix.apk"
fi

set_perm_recursive "$MODPATH" 0 0 0755 0644
[ -d "$MODPATH/system/vendor/bin" ] && set_perm_recursive "$MODPATH/system/vendor/bin" 0 2000 0755 0755
set_perm "$MODPATH/post-fs-data.sh" 0 0 0755
set_perm "$MODPATH/service.sh" 0 0 0755
set_perm "$MODPATH/ds2_supervise.sh" 0 0 0755
ui_print "- Gotowe! Uruchom ponownie telefon."
