#!/system/bin/sh
# Natychmiastowe uruchomienie odłączonego nadzorcy przez setsid, żeby nie blokować etapu bootowania KSU/Magisk.
MODDIR=${0%/*}
setsid /system/bin/sh "$MODDIR/ds2_supervise.sh" "$MODDIR" < /dev/null > /dev/null 2>&1 &
exit 0
