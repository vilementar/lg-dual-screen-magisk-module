#!/system/bin/sh
MODDIR="${1:?missing MODDIR}"
LOG=/data/local/tmp/cayman_aio.log
BRIDGE_CLASS=com.android.server.display.DualScreenBridgeDaemon
BRIDGE_DEX="$MODDIR/dualscreen-bridge.dex"

HAL_ACCESSORY=/vendor/bin/hw/vendor.lge.hardware.accessory@1.1-service
HAL_COVERDISP=/vendor/bin/hw/vendor.lge.hardware.coverdisplay@1.0-service
HAL_DUALSCREEN=/vendor/bin/hw/vendor.lge.hardware.dualscreen@1.1-service
HAL_TOUCH=/vendor/bin/hw/vendor.lge.hardware.touch@1.1-service
HAL_BRIGHTNESS=/vendor/bin/hw/vendor.lge.hardware.display.brightness@1.2-service
HAL_LPWG=/vendor/bin/hw/vendor.lge.hardware.lpwg@1.4-service

log() { echo "$(date '+%Y-%m-%d %H:%M:%S') $*" >> "$LOG"; }

shutting_down() {
	[ -n "$(getprop sys.shutdown.requested)" ] && return 0
	[ -n "$(getprop sys.powerctl)" ] && return 0
	return 1
}

running() { pgrep -f "^$1" > /dev/null 2>&1; }

[ -f "$LOG" ] && [ "$(stat -c %s "$LOG" 2>/dev/null || echo 0)" -gt 262144 ] && rm -f "$LOG"
log "=== LG Velvet All-in-One Supervisor Start ==="

i=0
while [ "$(getprop sys.boot_completed)" != "1" ] && [ $i -lt 180 ]; do
	sleep 1
	i=$((i + 1))
done
log "sys.boot_completed=$(getprop sys.boot_completed) po ${i}s"
sleep 4

# Aktywacja paska gestow i nawigacji DS2 (DS2Pill)
pm enable com.android.launcher3/com.android.launcher3.secondarydisplay.SecondaryDisplayLauncher 2>/dev/null
if pm path com.lgvelvet.ds2pill > /dev/null 2>&1; then
	pm grant com.lgvelvet.ds2pill android.permission.POST_NOTIFICATIONS 2>/dev/null
	appops set com.lgvelvet.ds2pill SYSTEM_ALERT_WINDOW allow 2>/dev/null
	appops set com.lgvelvet.ds2pill GET_USAGE_STATS allow 2>/dev/null
	cur_acc=$(settings get secure enabled_accessibility_services 2>/dev/null)
	case "$cur_acc" in
		*com.lgvelvet.ds2pill*) ;;
		""|null) settings put secure enabled_accessibility_services "com.lgvelvet.ds2pill/com.lgvelvet.ds2pill.PillService" ;;
		*) settings put secure enabled_accessibility_services "${cur_acc}:com.lgvelvet.ds2pill/com.lgvelvet.ds2pill.PillService" ;;
	esac
	settings put secure accessibility_enabled 1 2>/dev/null
	log "[OK] DS2Pill (pasek gestow + nawigacja DS2) aktywne."
fi

# Weryfikacja 3D Sound
if [ -f /vendor/lib64/soundfx/libaisound.so ]; then
	log "[OK] LG 3D Sound (libaisound.so) aktywne w /vendor/lib64/soundfx/."
else
	log "[WARN] Brak libaisound.so w /vendor/lib64/soundfx/ — sprawdź metamoduł KSU (meta-overlayfs)."
fi

# Weryfikacja sterownika kernela Dual Screen
if [ ! -d /sys/class/dualscreen/ds2 ] && [ ! -d /sys/devices/platform/soc/soc:lge_usb_ds3 ]; then
	log "[ERR] Brak sterownika kernela lge_usb_ds3 (/sys/class/dualscreen/ds2)."
	exit 0
fi
log "[OK] Wykryto sterownik kernela lge_usb_ds3."

for path in \
  /sys/devices/virtual/input/lge_touch/ds_update_state \
  /sys/devices/virtual/ice40_i2c/coverdisplay/FILE_ICE40_POLL \
  /sys/class/smartcover/coverdisplay/state \
  /sys/class/dualscreen/ds2/ds2_hal_ready \
  /sys/class/dualscreen/ds2/ds2_pd; do
	[ -e "$path" ] && chmod 0664 "$path" 2>/dev/null
done

supervise() {
	label="$1"; bin="$2"; shift 2
	[ ! -x "$bin" ] && { log "SKIP $label ($bin brak/+x)"; return 1; }
	(
		fails=0
		while true; do
			shutting_down && { log "$label: zamykanie systemu, kończę"; exit 0; }
			if ! running "$bin"; then
				log "START $label"
				start_ts=$(date +%s)
				"$bin" "$@" >> "$LOG" 2>&1
				run=$(( $(date +%s) - start_ts ))
				if [ "$run" -lt 5 ]; then
					fails=$((fails + 1))
					log "$label padł po ${run}s (błąd $fails/5)"
					[ "$fails" -ge 5 ] && exit 1
					sleep $((fails * 5))
				else
					fails=0
				fi
			fi
			sleep 5
		done
	) &
}

wait_up() {
	label="$1"; bin="$2"; n=0
	while [ $n -lt 20 ] && ! running "$bin"; do sleep 1; n=$((n + 1)); done
	running "$bin" && log "OK $label działa (pid $(pgrep -f "^$bin" | head -1))" || log "WARN $label nie wstał"
}

supervise "dualscreen HAL"   "$HAL_DUALSCREEN"
wait_up   "dualscreen HAL"   "$HAL_DUALSCREEN"
supervise "accessory HAL"    "$HAL_ACCESSORY"
wait_up   "accessory HAL"    "$HAL_ACCESSORY"
supervise "coverdisplay HAL" "$HAL_COVERDISP"
wait_up   "coverdisplay HAL" "$HAL_COVERDISP"
supervise "touch HAL"        "$HAL_TOUCH"
supervise "brightness HAL"   "$HAL_BRIGHTNESS"
supervise "lpwg HAL"         "$HAL_LPWG"

sleep 3

if [ -f "$BRIDGE_DEX" ]; then
	(
		fails=0
		while true; do
			shutting_down && { log "bridge: zamykanie systemu, kończę"; exit 0; }
			if ! pgrep -f "$BRIDGE_CLASS" > /dev/null 2>&1; then
				log "START DualScreenBridgeDaemon"
				start_ts=$(date +%s)
				CLASSPATH="$BRIDGE_DEX" /system/bin/app_process64 \
					/system/bin "$BRIDGE_CLASS" >> "$LOG" 2>&1
				run=$(( $(date +%s) - start_ts ))
				if [ "$run" -lt 5 ]; then
					fails=$((fails + 1))
					log "bridge padł po ${run}s (błąd $fails/5)"
					[ "$fails" -ge 5 ] && exit 1
					sleep $((fails * 5))
				else
					fails=0
				fi
			fi
			sleep 5
		done
	) &
else
	log "WARN: Brak $BRIDGE_DEX"
fi

log "Supervisor AIO uruchomiony."
wait
