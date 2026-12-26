#!/system/bin/sh
MODDIR="${0%/*}"
MODPATH="$MODDIR"

# Apply-on-Boot Delays.
until [ "$(getprop sys.boot_completed)" = "1" ] && [ -d "/sdcard/Android" ]; do
    sleep 1
done

# Android Device/Kernel Settings/Parameters Modifications.
[ -f "$MODPATH/system_cpu_idle_states.sh" ] && sh "$MODPATH/system_cpu_idle_states.sh"

[ -f "$MODPATH/system_cpu_idle_states.sh" ] && sh "$MODPATH/system_cpu_idle_states.sh"