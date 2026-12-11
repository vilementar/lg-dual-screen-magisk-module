#!/system/bin/sh
MODDIR=${0%/*}
LOG=/data/local/tmp/cayman_aio.log
echo "=== LG Velvet AIO post-fs-data $(date) ===" > "$LOG"

# 1. Uprawnienia sysfs dla Dual Screen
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

# 2. Właściwości Dual Screen + Desktop Experience + LG 3D Sound
for d in "$MODDIR/system/product" "$MODDIR/system/system_ext"; do
  [ -d "$d" ] && chcon -R u:object_r:system_file:s0 "$d" 2>/dev/null
done
if [ -f "$MODDIR/lge-res.apk" ] && [ ! -s /data/local/tmp/lge-res.apk ]; then
  cp "$MODDIR/lge-res.apk" /data/local/tmp/lge-res.apk
  chmod 0644 /data/local/tmp/lge-res.apk
fi
rm -rf /data/dalvik-cache/arm64/system_ext@priv-app@Launcher3QuickStep@*
rm -rf /data/dalvik-cache/arm64/system_ext@priv-app@DS2Pill@*
rm -rf /data/dalvik-cache/arm64/system@product@app@CoverDisplayHome@*
rm -rf /data/dalvik-cache/arm64/product@app@CoverDisplayHome@*
rm -rf /data/misc/profiles/ref/com.android.launcher3
resetprop -n persist.wm.debug.desktop_experience_devopts 1
resetprop -n persist.vendor.lge.dd.uart.enable 1

resetprop -n persist.product.lge.sound_enable 1
resetprop -n persist.product.lge.audio.spk_boombox on
resetprop -n persist.product.lge.audio.dual_audio ON
resetprop -n persist.vendor.audio.spv3.enable true
resetprop -n persist.vendor.lge.audio.nsenabled ON
resetprop -n persist.vendor.audio.ambisonic.auto.profile true
resetprop -n persist.vendor.audio.ambisonic.capture true
resetprop -n persist.vendor.audio.apptype.multirec.enabled true
resetprop -n product.lge.normalizer.param "version2.0/false/10/true/13045/0.7/1642/0.5"

# 3. Dynamiczne wstrzyknięcie LG 3D Sound (aisound / audiosphere / shoebox) do aktywnego audio_effects.xml ROM-u
SRC_XML=""
for cand in /vendor/etc/audio_effects.xml /system/vendor/etc/audio_effects.xml; do
  if [ -f "$cand" ]; then
    SRC_XML="$cand"
    break
  fi
done

DST_DIR="$MODDIR/system/vendor/etc"
DST_XML="$DST_DIR/audio_effects.xml"

if [ -n "$SRC_XML" ] && ! grep -q "aisound_pipeline" "$SRC_XML" 2>/dev/null; then
  mkdir -p "$DST_DIR"
  cp "$SRC_XML" "$DST_XML"
  if ! grep -q 'name="aisound"' "$DST_XML"; then
    sed -i 's|</libraries>|        <library name="aisound" path="libaisound.so"/>\n        <library name="audiosphere" path="libasphere.so"/>\n        <library name="shoebox" path="libshoebox.so"/>\n        <library name="lgeffectwrapper" path="liblgeffectwrapper.so"/>\n    </libraries>|' "$DST_XML"
  fi
  if ! grep -q 'name="aisound_pipeline"' "$DST_XML"; then
    sed -i 's|</effects>|        <effect name="aisound_pipeline" library="aisound" uuid="e1abd756-97b7-11e9-bc42-526af7764f64"/>\n        <effect name="audiosphere" library="audiosphere" uuid="184e62ab-2d19-4364-9d1b-c0a40733866c"/>\n        <effect name="shoebox" library="shoebox" uuid="1eab784c-1a36-4b2a-b7fc-e34c44cab89e"/>\n    </effects>|' "$DST_XML"
  fi
  chmod 0644 "$DST_XML"
  echo "[OK] Wstrzyknięto aisound_pipeline + audiosphere + shoebox do audio_effects.xml" >> "$LOG"
else
  echo "[INFO] Pominięto patch audio_effects.xml (już zawiera aisound_pipeline lub brak źródła)" >> "$LOG"
fi
