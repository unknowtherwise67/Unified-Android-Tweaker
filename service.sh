#!/system/bin/sh
MODDIR="${0%/*}"
MODPATH="$MODDIR"

# Apply-on-Boot Delays.
until [ "$(getprop sys.boot_completed)" = "1" ] && [ -d "/sdcard/Android" ]; do
    sleep 1
done

# Android Device/Kernel ZRAM Swap Virtual Memory Modifications.
ZRAM_PERCENT=100
ZRAM_ALGO=""
case "$0" in
    */*) MODDIR="${0%/*}" ;;
    *)   MODDIR="." ;;
esac
ZRAM_DEV="/dev/block/zram0"
ZRAM_SYS="/sys/block/zram0"
if [ ! -b "$ZRAM_DEV" ] || [ ! -d "$ZRAM_SYS" ]; then
    for dev in /dev/block/zram*; do
        [ -b "$dev" ] || continue
        name="${dev##*/}"
        if [ -d "/sys/block/$name" ]; then
            ZRAM_DEV="$dev"
            ZRAM_SYS="/sys/block/$name"
            break
        fi
    done
fi
if [ ! -b "$ZRAM_DEV" ] || [ ! -d "$ZRAM_SYS" ]; then
    exit 0
fi
case "$ZRAM_PERCENT" in
    ''|*[!0-9]*) ZRAM_PERCENT=100 ;;
esac
if [ -r /proc/swaps ] && grep -q "^${ZRAM_DEV}[[:space:]]" /proc/swaps; then
    swapoff "$ZRAM_DEV" >/dev/null 2>&1 || true
fi
if [ -w "$ZRAM_SYS/reset" ]; then
    echo 1 > "$ZRAM_SYS/reset" 2>/dev/null || true
fi
if [ "$ZRAM_PERCENT" -eq 0 ]; then
    if [ -w "$ZRAM_SYS/disksize" ]; then
        echo 0 > "$ZRAM_SYS/disksize" 2>/dev/null || true
    fi
    exit 0
fi
MEM_TOTAL_KB=""
if [ -r /proc/meminfo ]; then
    while IFS=': ' read -r key val _rest; do
        if [ "$key" = "MemTotal" ]; then
            MEM_TOTAL_KB="$val"
            break
        fi
    done < /proc/meminfo
fi
case "$MEM_TOTAL_KB" in
    ''|*[!0-9]*) exit 1 ;;
esac
if [ "$MEM_TOTAL_KB" -le 0 ]; then
    exit 1
fi
TARGET_KB=$(( (MEM_TOTAL_KB * ZRAM_PERCENT) / 100 ))
ZRAM_BYTES=$(( TARGET_KB * 1024 ))
if [ -n "$ZRAM_ALGO" ] && [ -f "$ZRAM_SYS/comp_algorithm" ] && [ -w "$ZRAM_SYS/comp_algorithm" ]; then
    AVAIL_ALGOS=$(cat "$ZRAM_SYS/comp_algorithm" 2>/dev/null)
    CLEAN_ALGOS=$(printf '%s\n' "$AVAIL_ALGOS" | tr -d '[]')
    MATCHED_ALGO=""
    for algo in $CLEAN_ALGOS; do
        if [ "$algo" = "$ZRAM_ALGO" ]; then
            MATCHED_ALGO="$algo"
            break
        fi
    done
    if [ -z "$MATCHED_ALGO" ]; then
        for algo in $CLEAN_ALGOS; do
            MATCHED_ALGO="$algo"
            break
        done
    fi
    if [ -n "$MATCHED_ALGO" ]; then
        printf '%s\n' "$MATCHED_ALGO" > "$ZRAM_SYS/comp_algorithm" 2>/dev/null || true
    fi
fi
if [ -w "$ZRAM_SYS/disksize" ]; then
    printf '%s\n' "$ZRAM_BYTES" > "$ZRAM_SYS/disksize" 2>/dev/null || exit 1
fi
CUR_SIZE=$(cat "$ZRAM_SYS/disksize" 2>/dev/null)
case "$CUR_SIZE" in
    ''|*[!0-9]*) CUR_SIZE=0 ;;
esac
if [ "$CUR_SIZE" -gt 0 ]; then
    mkswap "$ZRAM_DEV" >/dev/null 2>&1 || exit 1
    swapon "$ZRAM_DEV" >/dev/null 2>&1 || exit 1
fi

# Android Device/Kernel Settings/Parameters Modifications.
[ -f "$MODPATH/system_settings.sh" ] && sh "$MODPATH/system_settings.sh"
[ -f "$MODPATH/system_governors.sh" ] && sh "$MODPATH/system_governors.sh"
[ -f "$MODPATH/system_kernel.sh" ] && sh "$MODPATH/system_kernel.sh"
[ -f "$MODPATH/system_cpu_idle_states.sh" ] && sh "$MODPATH/system_cpu_idle_states.sh"
[ -f "$MODPATH/system_memory_bus_bandwidth.sh" ] && sh "$MODPATH/system_memory_bus_bandwidth.sh"
[ -f "$MODPATH/system_cpu_gpu_power.sh" ] && sh "$MODPATH/system_cpu_gpu_power.sh"

[ -f "$MODPATH/system_settings.sh" ] && sh "$MODPATH/system_settings.sh"
[ -f "$MODPATH/system_governors.sh" ] && sh "$MODPATH/system_governors.sh"
[ -f "$MODPATH/system_kernel.sh" ] && sh "$MODPATH/system_kernel.sh"
[ -f "$MODPATH/system_cpu_idle_states.sh" ] && sh "$MODPATH/system_cpu_idle_states.sh"
[ -f "$MODPATH/system_memory_bus_bandwidth.sh" ] && sh "$MODPATH/system_memory_bus_bandwidth.sh"
[ -f "$MODPATH/system_cpu_gpu_power.sh" ] && sh "$MODPATH/system_cpu_gpu_power.sh"

# OS System SetProps/ResetProps.
set_prop() {
    local prop="$1"
    local val="$2"
    local current
    current="$(resetprop "$prop" 2>/dev/null)"
    if [ "$current" != "$val" ]; then
        case "$prop" in
            ro.*|vendor.*) resetprop -n "$prop" "$val" ;;
            *) resetprop "$prop" "$val" ;;
        esac
        log_msg "set $prop -> $val"
    fi
}

delete_prop() {
    local prop="$1"
    if [ -n "$(resetprop "$prop" 2>/dev/null)" ]; then
        resetprop --delete "$prop"
        log_msg "deleted $prop"
    fi
}

clear_prop() {
    local prop="$1"
    if [ -n "$(getprop "$prop" 2>/dev/null)" ]; then
        resetprop -n -p "$prop" ""
        log_msg "cleared $prop"
    fi
}

if [ -e /sys/fs/selinux/enforce ]; then
    chmod 640 /sys/fs/selinux/enforce 2>/dev/null
fi

if command -v resetprop >/dev/null 2>&1; then
    set_prop init.svc.adb_root "stopped"
    set_prop service.adb.root "0"
    set_prop ro.adb.secure "1"
    set_prop ro.build.tags "release-keys"
    set_prop ro.build.type "user"
    set_prop ro.debuggable "0"
    set_prop ro.secure "1"
    set_prop sys.oem_unlock_allowed "0"
    set_prop ro.boot.flash.locked "1"
    set_prop ro.secureboot.lockstate "locked"
    set_prop ro.boot.realme.lockstate "1"
    set_prop ro.boot.vbmeta.device_state "locked"
    set_prop vendor.boot.vbmeta.device_state "locked"
    set_prop ro.boot.verifiedbootstate "green"
    set_prop vendor.boot.verifiedbootstate "green"
    set_prop ro.boot.warranty_bit "0"
    set_prop ro.warranty_bit "0"
    delete_prop ro.build.selinux
    clear_prop init.svc.adb_root
    clear_prop service.adb.root
fi