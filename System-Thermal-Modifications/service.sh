#!/system/bin/sh
MODDIR="${0%/*}"
MODPATH="$MODDIR"

# Apply-on-Boot Delays.
until [ "$(getprop sys.boot_completed)" = "1" ] && [ -d "/sdcard/Android" ]; do
    sleep 1
done

# System Thermal Modifications Modifications.
write /sys/module/msm_thermal/core_control/enabled 0
write /sys/module/msm_thermal/vdd_restriction/enabled 0
write /sys/module/msm_thermal/vdd_mx/enabled 0
write /sys/module/msm_thermal/parameters/enabled N