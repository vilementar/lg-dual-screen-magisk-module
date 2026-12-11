#!/system/bin/sh
SKIPUNZIP=0

ui_print "===================================================="
ui_print "  LG Velvet (caymanlm) All-in-One Magisk/KSU"
ui_print "  Dual Screen + LG 3D Sound + Exclusives + Media"
ui_print "===================================================="

DEV=$(getprop ro.product.device)
HW=$(getprop ro.boot.hardware)
SDK=$(getprop ro.build.version.sdk)
ui_print "- Device: $DEV (hw=$HW), Android SDK=$SDK"

if [ "$DEV" != "caymanlm" ] && [ "$HW" != "caymanlm" ]; then
  ui_print "! WARNING: Module built for LG Velvet 5G (caymanlm)."
  ui_print "! Detected: $DEV / $HW — installing anyway."
fi

if [ "$KSU" = "true" ]; then
  ui_print "- KernelSU detected (ver=$KSU_VER / $KSU_VER_CODE)."
  ui_print "- NOTE: KernelSU requires an overlay metamodule (e.g. meta-overlayfs"
  ui_print "  or Magic Mount) to mount /system and /vendor overlays!"
fi

# 1. Check Dual Screen kernel support
DS_KERNEL_OK=0
if [ -d /sys/class/dualscreen/ds2 ] || [ -d /sys/devices/platform/soc/soc:lge_usb_ds3 ]; then
  DS_KERNEL_OK=1
elif [ -r /proc/config.gz ] && zcat /proc/config.gz 2>/dev/null | grep -q "CONFIG_LGE_DUAL_SCREEN=y"; then
  DS_KERNEL_OK=1
fi

if [ "$DS_KERNEL_OK" -eq 1 ]; then
  ui_print "- OK: Kernel supports Dual Screen (lge_usb_ds3 / ds2)."
else
  ui_print "! WARNING: Current kernel lacks /sys/class/dualscreen/ds2 and CONFIG_LGE_DUAL_SCREEN=y!"
fi

# 2. Safe mode on GSI / stock /vendor (skip when upgrading this module)
SELF_VENDOR_MOUNTED=0
if [ -d /data/adb/modules/lg_velvet_aio_ksu/system/vendor ] || [ -d /data/adb/modules/lg_velvet_dualscreen_ksu/system/vendor ]; then
  SELF_VENDOR_MOUNTED=1
fi

if [ "$SELF_VENDOR_MOUNTED" -eq 0 ] && [ -x /vendor/bin/hw/vendor.lge.hardware.dualscreen@1.1-service ]; then
  ui_print "- Stock Dual Screen HALs detected in /vendor (GSI/stock) — keeping existing."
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
  ui_print "- Stock LG 3D Sound libraries detected in /vendor — keeping existing."
  rm -rf "$MODPATH/system/vendor/lib/soundfx" \
         "$MODPATH/system/vendor/lib64/soundfx" \
         "$MODPATH/system/vendor/lib/libaise_core.so" \
         "$MODPATH/system/vendor/lib64/libaise_core.so" \
         "$MODPATH/system/vendor/etc/aisound_tune.xml"
fi

# 3. RRO DS2DesktopFix applies to Android 15/16+ (SDK >= 35)
if [ -n "$SDK" ] && [ "$SDK" -lt 35 ]; then
  ui_print "- Android SDK=$SDK (<15): skipping RRO DS2DesktopFix."
  rm -f "$MODPATH/system/product/overlay/DS2DesktopFix.apk"
fi

# 4. File permissions & cache cleanup
rm -rf /data/system/package_cache/*Launcher3* /data/system/package_cache/*DS2Pill* /data/system/package_cache/*CoverDisplayHome* 2>/dev/null
set_perm_recursive "$MODPATH" 0 0 0755 0644
[ -d "$MODPATH/system/vendor/bin" ] && set_perm_recursive "$MODPATH/system/vendor/bin" 0 2000 0755 0755
set_perm "$MODPATH/post-fs-data.sh" 0 0 0755
set_perm "$MODPATH/service.sh" 0 0 0755
set_perm "$MODPATH/ds2_supervise.sh" 0 0 0755

ui_print "- Done! Remove phone from Dual Screen case before rebooting."
ui_print "- Boot log: /data/local/tmp/cayman_aio.log"
