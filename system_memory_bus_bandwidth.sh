# Write to OS System/Device and Hardware Files.write() {
write() {
	[ -n "$1" ] && [ -e "$1" ] && [ ! -d "$1" ] || return 1
	chmod +w "$1" 2>/dev/null
	if ! printf '%s\n' "$2" > "$1" 2>/dev/null; then
		return 1
	fi
}

for mem_governor in /sys/devices/system/cpu/bus_dvcs/* /sys/devices/system/cpu/bus_dvcs/*/*qcom* /sys/devices/system/cpu/bus_dvcs/*/memlat* /sys/class/devfreq/soc* /sys/*/devfreq/soc*
do 
	write "$mem_governor/governor" "performance"
done

for sys_mem in /sys/class/devfreq/soc:qcom* /sys/class/devfreq/soc:qcom*/bw_* /sys/devices/system/cpu/bus_dvcs/* /sys/devices/system/cpu/bus_dvcs/*/*qcom* /sys/devices/system/cpu/bus_dvcs/*/memlat*
do
	write "$sys_mem/sample_ms" "10"
	write "$sys_mem/hist_memory" "20"
	write "$sys_mem/hyst_length" "0"
	write "$sys_mem/hyst_trigger_count" "1"
	write "$sys_mem/be_stall_floor" "0"
	write "$sys_mem/fe_stall_floor" "0"
	write "$sys_mem/freq_scale_pct" "100"
	write "$sys_mem/icpm_ceil" "0"
	write "$sys_mem/wb_filer_ipm" "0"
	write "$sys_mem/wb_pct_thres" "0"
	write "$sys_mem/guard_band_mbps" "0"
	write "$sys_mem/decay_rate" "0"
	write "$sys_mem/io_percent" "100"
	write "$sys_mem/bw_step" "0"
	write "$sys_mem/up_scale" "100"
	write "$sys_mem/up_thres" "0"
	write "$sys_mem/down_thres" "0"
	write "$sys_mem/down_count" "1"
	write "$sys_mem/idle_mbps" "0"
    write "$sys_mem/adaptive_high_freq" "0"
    write "$sys_mem/adaptive_low_freq" "0"
done

TARGET_OPP=0
write() {
    if [ -f "$1" ]; then
        echo "$2" > "$1" 2>/dev/null
    fi
}
write "/proc/perfmgr/boost_ctrl/dram_ctrl/ddr" "$TARGET_OPP"
if [ -d "/sys/kernel/helio-dvfsrc" ]; then
    write "/sys/kernel/helio-dvfsrc/dvfsrc_req_ddr_opp" "$TARGET_OPP"
fi
for dvfsrc_dir in /sys/devices/platform/*.dvfsrc/helio-dvfsrc; do
    if [ -d "$dvfsrc_dir" ]; then
        write "$dvfsrc_dir/dvfsrc_req_ddr_opp" "$TARGET_OPP"
    fi
done

TARGETS="
/sys/class/devfreq/*ufshc/max_freq
/sys/class/devfreq/*ufshc/min_freq
/sys/class/devfreq/*cpubw/max_freq
/sys/class/devfreq/*cpubw/min_freq
/sys/class/devfreq/*gpubw/max_freq
/sys/class/devfreq/*gpubw/min_freq
/sys/class/devfreq/*mincpubw/max_freq
/sys/class/devfreq/*mincpubw/min_freq
/sys/class/devfreq/*llccbw/max_freq
/sys/class/devfreq/*llccbw/min_freq
/sys/class/devfreq/*memlat-cpu*/max_freq
/sys/class/devfreq/*memlat-cpu*/min_freq
/sys/class/devfreq/*l3-cdsp/max_freq
/sys/class/devfreq/*l3-cdsp/min_freq
/sys/class/devfreq/*l3-cpu0/max_freq
/sys/class/devfreq/*l3-cpu0/min_freq
/sys/class/devfreq/*l3-cpu4/max_freq
/sys/class/devfreq/*l3-cpu4/min_freq
/sys/devices/system/cpu/bus_dcvs/DDR/boost_freq
/sys/devices/system/cpu/bus_dcvs/DDR/*bwmon-ddr/max_freq
/sys/devices/system/cpu/bus_dcvs/DDR/*bwmon-ddr/min_freq
/sys/devices/system/cpu/bus_dcvs/DDR/*ddr:prime/max_freq
/sys/devices/system/cpu/bus_dcvs/DDR/*ddr:prime/min_freq
/sys/devices/system/cpu/bus_dcvs/DDR/*ddr:prime-latfloor/max_freq
/sys/devices/system/cpu/bus_dcvs/DDR/*ddr:prime-latfloor/min_freq
/sys/devices/system/cpu/bus_dcvs/DDR/*ddr:prime-compute/max_freq
/sys/devices/system/cpu/bus_dcvs/DDR/*ddr:prime-compute/min_freq
/sys/devices/system/cpu/bus_dcvs/DDR/*ddr:gold-compute/max_freq
/sys/devices/system/cpu/bus_dcvs/DDR/*ddr:gold-compute/min_freq
/sys/devices/system/cpu/bus_dcvs/DDR/*ddr:gold-latfloor/max_freq
/sys/devices/system/cpu/bus_dcvs/DDR/*ddr:gold-latfloor/min_freq
/sys/devices/system/cpu/bus_dcvs/DDR/*ddr:gold/max_freq
/sys/devices/system/cpu/bus_dcvs/DDR/*ddr:gold/min_freq
/sys/devices/system/cpu/bus_dcvs/DDR/*ddr:silver/max_freq
/sys/devices/system/cpu/bus_dcvs/DDR/*ddr:silver/min_freq
/sys/devices/system/cpu/bus_dcvs/DDR/*ddr:silver-latfloor/max_freq
/sys/devices/system/cpu/bus_dcvs/DDR/*ddr:silver-latfloor/min_freq
/sys/devices/system/cpu/bus_dcvs/DDR/*ddr:silver-compute/max_freq
/sys/devices/system/cpu/bus_dcvs/DDR/*ddr:silver-compute/min_freq
/sys/devices/system/cpu/bus_dcvs/LLCC/boost_freq
/sys/devices/system/cpu/bus_dcvs/LLCC/*bwmon-llcc/max_freq
/sys/devices/system/cpu/bus_dcvs/LLCC/*bwmon-llcc/min_freq
/sys/devices/system/cpu/bus_dcvs/LLCC/*llcc:gold/max_freq
/sys/devices/system/cpu/bus_dcvs/LLCC/*llcc:gold/min_freq
/sys/devices/system/cpu/bus_dcvs/LLCC/*llcc:gold-compute/max_freq
/sys/devices/system/cpu/bus_dcvs/LLCC/*llcc:gold-compute/min_freq
/sys/devices/system/cpu/bus_dcvs/LLCC/*llcc:silver/max_freq
/sys/devices/system/cpu/bus_dcvs/LLCC/*llcc:silver/min_freq
/sys/devices/system/cpu/bus_dcvs/LLCC/*llcc:silver-compute/max_freq
/sys/devices/system/cpu/bus_dcvs/LLCC/*llcc:silver-compute/min_freq
/sys/devices/system/cpu/bus_dcvs/L3/boost_freq
/sys/devices/system/cpu/bus_dcvs/L3/*l3:prime/max_freq
/sys/devices/system/cpu/bus_dcvs/L3/*l3:prime/min_freq
/sys/devices/system/cpu/bus_dcvs/L3/*l3:prime-compute/max_freq
/sys/devices/system/cpu/bus_dcvs/L3/*l3:prime-compute/min_freq
/sys/devices/system/cpu/bus_dcvs/L3/*l3:prime-latfloor/max_freq
/sys/devices/system/cpu/bus_dcvs/L3/*l3:prime-latfloor/min_freq
/sys/devices/system/cpu/bus_dcvs/L3/*l3:gold/max_freq
/sys/devices/system/cpu/bus_dcvs/L3/*l3:gold/min_freq
/sys/devices/system/cpu/bus_dcvs/L3/*l3:gold-compute/max_freq
/sys/devices/system/cpu/bus_dcvs/L3/*l3:gold-compute/min_freq
/sys/devices/system/cpu/bus_dcvs/L3/*l3:gold-latfloor/max_freq
/sys/devices/system/cpu/bus_dcvs/L3/*l3:gold-latfloor/min_freq
/sys/devices/system/cpu/bus_dcvs/L3/*l3:silver/max_freq
/sys/devices/system/cpu/bus_dcvs/L3/*l3:silver/min_freq
/sys/devices/system/cpu/bus_dcvs/L3/*l3:silver-compute/max_freq
/sys/devices/system/cpu/bus_dcvs/L3/*l3:silver-compute/min_freq
/sys/devices/system/cpu/bus_dcvs/L3/*l3:silver-latfloor/max_freq
/sys/devices/system/cpu/bus_dcvs/L3/*l3:silver-latfloor/min_freq
"
get_freq() {
    freq_file="$1"
    [ -r "$freq_file" ] || return 1
    freq=""
    for token in $(cat "$freq_file" 2>/dev/null); do
        case "$token" in
            *[!A-Za-z_-]*)
                if [ -z "$freq" ]; then
                    freq="$token"
                elif [ "$token" -gt "$freq" ] 2>/dev/null; then
                    freq="$token"
                fi
                ;;
        esac
    done
    [ -n "$freq" ] || return 1
    printf '%s\n' "$freq"
}
get_avail_freq_dir() {
    cand_dir="$1"
    [ -d "$cand_dir" ] || return 1
    for candidate in \
        "$cand_dir/available_frequencies" \
        "$cand_dir/scaling_available_frequencies"
    do
        if [ -r "$candidate" ]; then
            val="$(get_freq "$candidate")"
            if [ -n "$val" ]; then
                printf '%s\n' "$val"
                return 0
            fi
        fi
    done
    return 1
}
resolve_cluster_or_main_freq() {
    node_dir="$1"
    main_dir="$(dirname "$node_dir")"
    node_folder="$(basename "$node_dir")"
    cluster_tag="$node_folder"
    case "$cluster_tag" in
        *:*) cluster_tag="${cluster_tag#*:}" ;;
    esac
    case "$cluster_tag" in
        *-*) cluster_tag="${cluster_tag%%-*}" ;;
    esac
    case "$cluster_tag" in
        *_*) cluster_tag="${cluster_tag%%_*}" ;;
    esac
    if [ -n "$cluster_tag" ] && [ -d "$main_dir" ]; then
        for sub in "$main_dir"/*"$cluster_tag"* "$node_dir"/*"$cluster_tag"*; do
            [ -d "$sub" ] || continue
            val="$(get_avail_freq_dir "$sub")"
            if [ -n "$val" ]; then
                printf '%s\n' "$val"
                return 0
            fi
        done
    fi
    val="$(get_avail_freq_dir "$main_dir")"
    if [ -n "$val" ]; then
        printf '%s\n' "$val"
        return 0
    fi
    val="$(get_avail_freq_dir "$node_dir")"
    if [ -n "$val" ]; then
        printf '%s\n' "$val"
        return 0
    fi
    return 1
}
set_target() {
    target_path="$1"
    [ -e "$target_path" ] || return 0
    [ -w "$target_path" ] || return 0
    node_dir="$(dirname "$target_path")"
    max_clock="$(resolve_cluster_or_main_freq "$node_dir")"
    [ -n "$max_clock" ] || return 0
    printf '%s\n' "$max_clock" >"$target_path" 2>/dev/null || true
}
for pattern in $TARGETS; do
    for matched_path in $pattern; do
        set_target "$matched_path"
    done
done