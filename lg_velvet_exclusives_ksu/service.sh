#!/system/bin/sh
MODDIR=${0%/*}
LOG=/data/local/tmp/cayman_exclusives.log

until [ "$(getprop sys.boot_completed)" = "1" ]; do
  sleep 2
done

# Weryfikacja załadowania bibliotek efektów przez audioserver
if [ -f /vendor/lib64/soundfx/libaisound.so ]; then
  echo "[OK] libaisound.so (64-bit) dostępne w /vendor/lib64/soundfx/." >> "$LOG"
else
  echo "[WARN] Brak libaisound.so w /vendor/lib64/soundfx/ — sprawdź metamoduł KSU (meta-overlayfs)." >> "$LOG"
fi
