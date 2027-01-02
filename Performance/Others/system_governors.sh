# User Configurable
CPU_GOVERNORS="performance schedutil interactive ondemand sched conservative"
GPU_GOVERNORS="performance"
IO_SCHEDULERS="none noop mq-deadline deadline kyber bfq cfq"
UFS_GOVERNORS="performance"
NAND_GOVERNORS="performance"
STORAGE_GOVERNORS="performance"

# Write to OS System/Device and Hardware Files.
write() {
    node="$1"
    val="$2"
    [ -e "$node" ] && [ -w "$node" ] || return 1
    raw=$(cat "$node" 2>/dev/null)
    case "$raw" in
        *\[*\]*)
            current=$(printf '%s' "$raw" | sed -n 's/.*\[\([^]]*\)\].*/\1/p' | head -n 1)
            ;;
        *)
            current=$(printf '%s' "$raw" | tr -s '[:space:]' ' ' | sed 's/^ //; s/ $//')
            ;;
    esac
    if [ "$current" = "$val" ]; then
        return 0
    fi
    printf '%s\n' "$val" > "$node" 2>/dev/null
}

is_io_exclusion() {
    dev_name="$1"
    case "$dev_name" in
        loop*|ram*|fd*|sr*|md*|dm-*|zram*|mtd*|ubi*|ubiblock*|nbd*|rbd*|drbd*|pktcdvd*|vhost*|virtio*)
            return 0
            ;;
        *)
            return 1
            ;;
    esac
}

get_available() {
    candidates="$1"
    avail_raw="$2"
    [ -n "$candidates" ] && [ -n "$avail_raw" ] || return 1
    avail_clean=" $(printf '%s' "$avail_raw" | tr -d '[]' | tr '\r\n\t' '   ' | tr -s ' ') "
    for item in $candidates; do
        case "$avail_clean" in
            *" $item "*)
                printf '%s\n' "$item"
                return 0
                ;;
        esac
    done
    return 1
}

set_governor() {
    candidates="$1"
    gov_node="$2"
    avail_node="$3"
    [ -f "$gov_node" ] || return 0
    [ -n "$candidates" ] || return 0

    if [ -z "$avail_node" ]; then
        avail_node="$(dirname "$gov_node")/available_governors"
    fi

    if [ -f "$avail_node" ]; then
        avail_val=$(cat "$avail_node" 2>/dev/null)
        chosen=$(get_available "$candidates" "$avail_val")
    else
        set -- $candidates
        chosen="$1"
    fi

    [ -n "$chosen" ] && write "$gov_node" "$chosen"
}

if [ -n "$CPU_GOVERNORS" ]; then
    for cpu_dir in /sys/devices/system/cpu/cpu[0-9]*/cpufreq; do
        [ -d "$cpu_dir" ] || continue
        set_governor \
            "$CPU_GOVERNORS" \
            "$cpu_dir/scaling_governor" \
            "$cpu_dir/scaling_available_governors"
    done
fi

if [ -n "$GPU_GOVERNORS" ]; then
    seen_gpu=" "
    for p in \
        /sys/class/kgsl/kgsl-3d0/devfreq/governor \
        /sys/class/devfreq/*gpu*/governor \
        /sys/class/devfreq/*mali*/governor \
        /sys/class/devfreq/*kgsl*/governor \
        /sys/devices/platform/*mali*/devfreq/governor \
        /sys/devices/platform/*mali*/*/devfreq/governor \
        /sys/devices/platform/*gpu*/devfreq/governor \
        /sys/devices/platform/*gpu*/*/devfreq/governor
    do
        [ -f "$p" ] || continue
        case "$seen_gpu" in
            *" $p "*) continue ;;
        esac
        seen_gpu="${seen_gpu}${p} "
        set_governor "$GPU_GOVERNORS" "$p" ""
    done
fi

if [ -n "$IO_SCHEDULERS" ]; then
    for blk_dir in /sys/block/*; do
        [ -d "$blk_dir" ] || continue
        dev_name=$(basename "$blk_dir")
        is_io_exclusion "$dev_name" && continue
        sched_node="$blk_dir/queue/scheduler"
        [ -f "$sched_node" ] || continue
        avail_scheds=$(cat "$sched_node" 2>/dev/null)
        chosen=$(get_available "$IO_SCHEDULERS" "$avail_scheds")
        [ -n "$chosen" ] && write "$sched_node" "$chosen"
    done
fi

if [ -n "$UFS_GOVERNORS" ]; then
    seen_ufs=" "
    for p in \
        /sys/class/devfreq/*ufs*/governor \
        /sys/devices/platform/*ufshc*/devfreq/governor \
        /sys/devices/platform/*ufshc*/*/devfreq/governor
    do
        [ -f "$p" ] || continue
        case "$seen_ufs" in
            *" $p "*) continue ;;
        esac
        seen_ufs="${seen_ufs}${p} "
        set_governor "$UFS_GOVERNORS" "$p" ""
    done
fi

if [ -n "$NAND_GOVERNORS" ]; then
    seen_nand=" "
    for p in \
        /sys/class/devfreq/*nand*/governor \
        /sys/class/devfreq/*mtd*/governor \
        /sys/devices/platform/*nand*/devfreq/governor \
        /sys/devices/platform/*nand*/*/devfreq/governor \
        /sys/class/mtd/mtd[0-9]*/governor
    do
        [ -f "$p" ] || continue
        case "$seen_nand" in
            *" $p "*) continue ;;
        esac
        seen_nand="${seen_nand}${p} "
        set_governor "$NAND_GOVERNORS" "$p" ""
    done
fi

if [ -n "$STORAGE_GOVERNORS" ]; then
    seen_storage=" "
    for p in \
        /sys/class/devfreq/*mmc*/governor \
        /sys/class/devfreq/*nvme*/governor \
        /sys/class/devfreq/*storage*/governor \
        /sys/class/mmc_host/mmc*/clk_scaling/governor \
        /sys/class/mmc_host/mmc*/devfreq/governor
    do
        [ -f "$p" ] || continue
        case "$seen_storage" in
            *" $p "*) continue ;;
        esac
        seen_storage="${seen_storage}${p} "
        base_dir=$(dirname "$p")
        avail_file="$base_dir/available_governors"
        if [ ! -f "$avail_file" ] && [ -f "$(dirname "$base_dir")/devfreq/available_governors" ]; then
            avail_file="$(dirname "$base_dir")/devfreq/available_governors"
        fi
        set_governor "$STORAGE_GOVERNORS" "$p" "$avail_file"
    done
fi