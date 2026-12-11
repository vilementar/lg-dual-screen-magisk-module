#!/system/bin/sh
MODDIR=${0%/*}
LOG=/data/local/tmp/cayman_exclusives.log
echo "=== LG Exclusives post-fs-data $(date) ===" > "$LOG"

# Właściwości audio LG (LG 3D Sound / Boombox / Ambisonic / Normalizer)
resetprop -n persist.product.lge.sound_enable 1
resetprop -n persist.product.lge.audio.spk_boombox on
resetprop -n persist.product.lge.audio.dual_audio ON
resetprop -n persist.vendor.audio.spv3.enable true
resetprop -n persist.vendor.lge.audio.nsenabled ON
resetprop -n persist.vendor.audio.ambisonic.auto.profile true
resetprop -n persist.vendor.audio.ambisonic.capture true
resetprop -n persist.vendor.audio.apptype.multirec.enabled true
resetprop -n product.lge.normalizer.param "version2.0/false/10/true/13045/0.7/1642/0.5"

# Dynamiczne wstrzyknięcie LG 3D Sound (aisound / audiosphere / shoebox) do audio_effects.xml aktywnego ROM-u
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
  # Wstrzyknij biblioteki przed </libraries>
  if ! grep -q 'name="aisound"' "$DST_XML"; then
    sed -i 's|</libraries>|        <library name="aisound" path="libaisound.so"/>\n        <library name="audiosphere" path="libasphere.so"/>\n        <library name="shoebox" path="libshoebox.so"/>\n        <library name="lgeffectwrapper" path="liblgeffectwrapper.so"/>\n    </libraries>|' "$DST_XML"
  fi
  # Wstrzyknij efekty przed </effects>
  if ! grep -q 'name="aisound_pipeline"' "$DST_XML"; then
    sed -i 's|</effects>|        <effect name="aisound_pipeline" library="aisound" uuid="e1abd756-97b7-11e9-bc42-526af7764f64"/>\n        <effect name="audiosphere" library="audiosphere" uuid="184e62ab-2d19-4364-9d1b-c0a40733866c"/>\n        <effect name="shoebox" library="shoebox" uuid="1eab784c-1a36-4b2a-b7fc-e34c44cab89e"/>\n    </effects>|' "$DST_XML"
  fi
  chmod 0644 "$DST_XML"
  echo "[OK] Spatchowano audio_effects.xml o LG 3D Sound (aisound_pipeline)." >> "$LOG"
else
  echo "[INFO] Pominięto patch audio_effects.xml (już zawiera aisound_pipeline lub brak źródła)." >> "$LOG"
fi
