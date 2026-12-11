#!/system/bin/sh
MODDIR=${0%/*}

# Uprawnienia sysfs wymagane przez HAL-e LG Dual Screen (odtworzone z init.lge.vendor.on_boot.rc i init.lge.display.rc)
for path in \
  /sys/devices/virtual/input/lge_touch/ds_update_state \
  /sys/devices/virtual/ice40_i2c/coverdisplay/FILE_ICE40_POLL \
  /sys/class/smartcover/coverdisplay/state \
  /sys/class/dualscreen/ds2/ds2_hal_ready \
  /sys/class/dualscreen/ds2/ds2_pd \
  /sys/class/dualscreen/ds2/ds2_recovery; do
  if [ -e "$path" ]; then
    chown system:system "$path" 2>/dev/null
    chmod 0664 "$path" 2>/dev/null
  fi
done

# Właściwości systemowe wspomagające obsługę drugiego ekranu / Desktop Experience w AOSP
rm -rf /data/dalvik-cache/arm64/system_ext@priv-app@Launcher3QuickStep@*
rm -rf /data/misc/profiles/ref/com.android.launcher3
resetprop -n persist.wm.debug.desktop_experience_devopts 1
resetprop -n persist.vendor.lge.dd.uart.enable 1
