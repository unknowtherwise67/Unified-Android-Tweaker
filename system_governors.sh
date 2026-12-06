# USER CONFIGURATION (SPACE-SEPARATED BY ORDER / PRIORITY).
# Leave empty ("") to skip or leave the configurations, system parts untouched.
CPU_GOVERNORS=""
GPU_GOVERNORS=""
IO_SCHEDULERS="none noop mq-deadline deadline kyber bfq cfq"
TCP_CONGESTION=""
UFS_GOVERNORS="performance"
NAND_GOVERNORS="performance"
STORAGE_GOVERNORS="performance"

# Write to OS System/Device and Hardware Files.
write_node() {
    node="$1"
    val="$2"
    [ -e "$node" ] && [ -w "$node" ] && chmod 0644 "$node" 2>/dev/null && echo "$val" > "$node" 2>/dev/null
}
is_io_excluded() {
    dev_name="$1"
    case "$dev_name" in
        loop*|dm-*|zram*|ram*|sr*|md*|mtdblock*|ubi*)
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
    avail_clean=" $(echo "$avail_raw" | tr -d '[]' | tr '\n' ' ') "
    for item in $candidates; do
        case "$avail_clean" in
            *" $item "*)
                echo "$item"
                return 0
                ;;
        esac
    done
    return 1
}

# Sync Data.
sync

# Executions.
if [ -n "$CPU_GOVERNORS" ]; then
    for cpu_dir in /sys/devices/system/cpu/cpu*/cpufreq; do
        [ -d "$cpu_dir" ] || continue
        gov_node="$cpu_dir/scaling_governor"
        avail_node="$cpu_dir/scaling_available_governors"
        [ -f "$gov_node" ] && [ -f "$avail_node" ] || continue
        chosen=$(get_available "$CPU_GOVERNORS" "$(cat "$avail_node" 2>/dev/null)")
        [ -n "$chosen" ] && write_node "$gov_node" "$chosen"
    done
fi

if [ -n "$GPU_GOVERNORS" ]; then
    gpu_gov_paths=""
    for p in \
        /sys/class/kgsl/kgsl-3d0/devfreq/governor \
        /sys/class/devfreq/*gpu*/governor \
        /sys/class/devfreq/*mali*/governor \
        /sys/class/devfreq/*kgsl*/governor \
        /sys/devices/platform/*mali*/devfreq/governor \
        /sys/devices/platform/*gpu*/devfreq/governor
    do
        [ -f "$p" ] && gpu_gov_paths="$gpu_gov_paths $p"
    done
    for gov_node in $gpu_gov_paths; do
        gpu_dir=$(dirname "$gov_node")
        avail_node="$gpu_dir/available_governors"
        [ -f "$avail_node" ] || continue
        chosen=$(get_available "$GPU_GOVERNORS" "$(cat "$avail_node" 2>/dev/null)")
        [ -n "$chosen" ] && write_node "$gov_node" "$chosen"
    done
fi

if [ -n "$IO_SCHEDULERS" ]; then
    for blk_dir in /sys/block/*; do
        [ -d "$blk_dir" ] || continue
        dev_name=$(basename "$blk_dir")
        is_io_excluded "$dev_name" && continue
        sched_node="$blk_dir/queue/scheduler"
        [ -f "$sched_node" ] || continue
        avail_scheds=$(cat "$sched_node" 2>/dev/null)
        chosen=$(get_available "$IO_SCHEDULERS" "$avail_scheds")
        [ -n "$chosen" ] && write_node "$sched_node" "$chosen"
    done
fi

if [ -n "$TCP_CONGESTION" ]; then
    tcp_node="/proc/sys/net/ipv4/tcp_congestion_control"
    tcp_avail_node="/proc/sys/net/ipv4/tcp_available_congestion_control"
    if [ -f "$tcp_node" ] && [ -f "$tcp_avail_node" ]; then
        chosen=$(get_available "$TCP_CONGESTION" "$(cat "$tcp_avail_node" 2>/dev/null)")
        [ -n "$chosen" ] && write_node "$tcp_node" "$chosen"
    fi
fi
if [ -n "$UFS_GOVERNORS" ]; then
    ufs_gov_paths=""
    for p in \
        /sys/class/devfreq/*ufs*/governor \
        /sys/devices/platform/*ufshc*/devfreq/governor \
        /sys/devices/platform/*ufshc*/*/devfreq/governor
    do
        [ -f "$p" ] && ufs_gov_paths="$ufs_gov_paths $p"
    done
    for gov_node in $ufs_gov_paths; do
        ufs_dir=$(dirname "$gov_node")
        avail_node="$ufs_dir/available_governors"
        [ -f "$avail_node" ] || continue
        chosen=$(get_available "$UFS_GOVERNORS" "$(cat "$avail_node" 2>/dev/null)")
        [ -n "$chosen" ] && write_node "$gov_node" "$chosen"
    done
fi

if [ -n "$NAND_GOVERNORS" ]; then
    nand_gov_paths=""
    for p in \
        /sys/class/devfreq/*nand*/governor \
        /sys/class/devfreq/*mtd*/governor \
        /sys/devices/platform/*nand*/devfreq/governor \
        /sys/devices/platform/*nand*/governor \
        /sys/class/mtd/mtd*/governor
    do
        [ -f "$p" ] && nand_gov_paths="$nand_gov_paths $p"
    done
    for gov_node in $nand_gov_paths; do
        nand_dir=$(dirname "$gov_node")
        avail_node="$nand_dir/available_governors"
        [ -f "$avail_node" ] || continue
        chosen=$(get_available "$NAND_GOVERNORS" "$(cat "$avail_node" 2>/dev/null)")
        [ -n "$chosen" ] && write_node "$gov_node" "$chosen"
    done
fi

if [ -n "$STORAGE_GOVERNORS" ]; then
    storage_gov_paths=""
    for p in \
        /sys/class/devfreq/*mmc*/governor \
        /sys/class/devfreq/*nvme*/governor \
        /sys/class/devfreq/*storage*/governor \
        /sys/class/mmc_host/mmc*/clk_scaling/governor \
        /sys/class/mmc_host/mmc*/devfreq/governor
    do
        [ -f "$p" ] && storage_gov_paths="$storage_gov_paths $p"
    done
    for gov_node in $storage_gov_paths; do
        storage_dir=$(dirname "$gov_node")
        avail_node="$storage_dir/available_governors"
        [ -f "$avail_node" ] || continue
        chosen=$(get_available "$STORAGE_GOVERNORS" "$(cat "$avail_node" 2>/dev/null)")
        [ -n "$chosen" ] && write_node "$gov_node" "$chosen"
    done
fi