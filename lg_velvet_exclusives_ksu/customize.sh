#!/system/bin/sh
SKIPUNZIP=0

ui_print "================================================"
ui_print "  LG Velvet 3D Sound & Exclusives (caymanlm)"
ui_print "================================================"

if [ "$KSU" = "true" ]; then
  ui_print "- Wykryto KernelSU (ver=$KSU_VER)."
  ui_print "- Wymagany metamoduł overlay (meta-overlayfs / Magic Mount)!"
fi

# Jeśli jesteśmy na GSI / stockowym vendorze, nie nadpisuj istniejących bibliotek soundfx
if [ -f /vendor/lib64/soundfx/libaisound.so ] && [ -f /vendor/etc/aisound_tune.xml ]; then
  ui_print "- Wykryto stockowe biblioteki LG 3D Sound w /vendor (np. GSI)."
  ui_print "- Zachowuję oryginalne pliki audio w /vendor i instaluję warstwy systemowe/app."
  rm -rf "$MODPATH/system/vendor/lib/soundfx" \
         "$MODPATH/system/vendor/lib64/soundfx" \
         "$MODPATH/system/vendor/lib/libaise_core.so" \
         "$MODPATH/system/vendor/lib64/libaise_core.so" \
         "$MODPATH/system/vendor/etc/aisound_tune.xml"
fi

set_perm_recursive "$MODPATH" 0 0 0755 0644
set_perm "$MODPATH/post-fs-data.sh" 0 0 0755
set_perm "$MODPATH/service.sh" 0 0 0755
ui_print "- Zainstalowano LG 3D Sound & Exclusives."
ui_print "- Aplikacje wymagające podpisu systemowego (LGPenPrime, GameTools, DSManager)"
ui_print "  są w katalogu optional_system_signed_apks/ wewnątrz paczki zip."
