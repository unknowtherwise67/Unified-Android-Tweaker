# Write to OS System/Device and Hardware Files.
write() {
	[ -n "$1" ] && [ -e "$1" ] && [ ! -d "$1" ]|| return 1
	chmod +w "$1" 2>/dev/null
	if ! printf '%s\n' "$2" > "$1" 2>/dev/null; then
		return 1
	fi
}

# Manual CPU Cores Online/Offline, CPU/GPU Clocks/Frequencies Speed and Device Charging Power Modification.
# If you dont know about this or how to.
# It's recommended to leave it default
# Since automatic modifications and configuration is Enabled by default.
# If you want to modify, find it below and follow its instructions.
# CPU/GPU Clocks/Frequencies Speed modification may not work and/or supported 
# Due to hardware sources codes limitations from OEMs/Manufactuers.
# For Device Charging Power Modification:
# Be sure to set the value correctly - For example: 1500000 = 1500 mAh = Around 5 and 6 Watt.
# This modification may not/no longer work and/or supported.
# Including newer Android Devices, due to hardware sources codes limitations from OEMs/Manufactuers.

for online in /sys/devices/system/cpu/*/online
do
	write "$online" 1
done

# Generic CPU Clocks and Frequencies
write /sys/devices/system/cpu/cpufreq/policy0/scaling_max_freq 
write /sys/devices/system/cpu/cpufreq/policy4/scaling_max_freq 
write /sys/devices/system/cpu/cpufreq/policy7/scaling_max_freq 
write /sys/devices/system/cpu/cpufreq/policy9/scaling_max_freq 

write /sys/devices/system/cpu/cpu0/cpufreq/scaling_max_freq 
write /sys/devices/system/cpu/cpu4/cpufreq/scaling_max_freq 
write /sys/devices/system/cpu/cpu7/cpufreq/scaling_max_freq 
write /sys/devices/system/cpu/cpu9/cpufreq/scaling_max_freq 

write /sys/devices/system/cpu/cpufreq/policy0/scaling_min_freq 
write /sys/devices/system/cpu/cpufreq/policy4/scaling_min_freq 
write /sys/devices/system/cpu/cpufreq/policy7/scaling_min_freq 
write /sys/devices/system/cpu/cpufreq/policy9/scaling_min_freq 

write /sys/devices/system/cpu/cpu0/cpufreq/scaling_min_freq 
write /sys/devices/system/cpu/cpu4/cpufreq/scaling_min_freq 
write /sys/devices/system/cpu/cpu7/cpufreq/scaling_min_freq 
write /sys/devices/system/cpu/cpu9/cpufreq/scaling_min_freq 

# ADRENO GPU Clocks and Frequencies
write /sys/class/kgsl/kgsl-3d0/devfreq/min_freq 
write /sys/class/kgsl/kgsl-3d0/devfreq/max_freq 

# MEDIATEK GPU Clocks and Frequencies
# 1 = Enable Automatic Configurations
# 0 = Disable Automatic Configurations
CONFIGURE_ENABLED=1
[ "$CONFIGURE_ENABLED" = 1 ] || exit 0
[ "$(id -u)" -eq 0 ] || exit 1
OPP_DUMP="/proc/gpufreq/gpufreq_opp_dump"
OPP_FREQ="/proc/gpufreq/gpufreq_opp_freq"
GED_UPBOUND="/sys/kernel/debug/ged/hal/custom_upbound_gpu_freq"
if [ -r "$OPP_DUMP" ] && [ -w "$OPP_FREQ" ]; then
    MAX_FREQ=0
    while IFS= read -r line; do
        case "$line" in
            *freq*)
                val="${line#*freq}"
                val="${val#*=}"
                val="${val%%,*}"
                val="${val#"${val%%[![:space:]]*}"}"
                val="${val%%[[:space:]]*}"
                case "$val" in
                    ''|*[!0-9]*) ;;
                    *) [ "$val" -gt "$MAX_FREQ" ] && MAX_FREQ="$val" ;;
                esac
                ;;
        esac
    done < "$OPP_DUMP"
    if [ "$MAX_FREQ" -gt 0 ]; then
        echo "$MAX_FREQ" > "$OPP_FREQ" 2>/dev/null
        [ -w "$GED_UPBOUND" ] && echo "$MAX_FREQ" > "$GED_UPBOUND" 2>/dev/null
    fi
    exit 0
fi
OPP_V2="/proc/gpufreqv2/fix_target_opp_index"
if [ -w "$OPP_V2" ]; then
    echo 0 > "$OPP_V2" 2>/dev/null
fi

# ARM MALI GPU Clocks and Frequencies
write /sys/devices/platform/11800000.mali/devfreq/devfreq0/min_freq 
write /sys/devices/platform/11800000.mali/devfreq/devfreq0/max_freq 

# Generic GPU Clocks and Frequencies
write /sys/kernel/gpu/gpu_min_clock 
write /sys/kernel/gpu/gpu_max_clock 
write /sys/kernel/gpu/gpu_clock 

# Other GPU / DRM / V3D / PowerVR Clocks and Frequencies
write /sys/devices/platform/fb000000.gpu/min_freq 
write /sys/devices/platform/fb000000.gpu/max_freq 
write /sys/devices/platform/fb000000.gpu/scaling_min_freq 
write /sys/devices/platform/fb000000.gpu/scaling_max_freq 
write /sys/devices/platform/ffe40000.gpu/min_freq 
write /sys/devices/platform/ffe40000.gpu/max_freq 
write /sys/devices/platform/ffe40000.gpu/scaling_min_freq 
write /sys/devices/platform/ffe40000.gpu/scaling_max_freq 
write /sys/devices/platform/*.gpu/min_freq 
write /sys/devices/platform/*.gpu/max_freq 
write /sys/devices/platform/*.gpu/scaling_min_freq 
write /sys/devices/platform/*.gpu/scaling_max_freq 
write /sys/class/mpgpu/min_freq 
write /sys/class/mpgpu/max_freq 
write /sys/devices/platform/soc/*.v3d/min_freq 
write /sys/devices/platform/soc/*.v3d/max_freq 
write /sys/class/drm/card0/device/min_freq 
write /sys/class/drm/card0/device/max_freq 
write /sys/class/misc/pvrsrvkm/min_freq 
write /sys/class/misc/pvrsrvkm/max_freq 
write /sys/devices/platform/*.pvrsrvkm/min_freq 
write /sys/devices/platform/*.pvrsrvkm/max_freq 
write /sys/devices/platform/*.powervr/min_freq 
write /sys/devices/platform/*.powervr/max_freq 

# Device Charging Current
write /sys/class/power_supply/battery/constant_charge_current_max 

# Automatic CPU/GPU Clocks/Frequencies Speed Modification.
# 1 = Enable Automatic Configurations
# 0 = Disable Automatic Configurations
CONFIGURE_ENABLED=1

# Executions
if [ "${CONFIGURE_ENABLED:-0}" != "1" ]; then
    exit 0
fi
exec >/dev/null 2>&1
write() {
    target="$1"
    val="$2"
    [ -n "$target" ] && [ -n "$val" ] && [ -f "$target" ] && [ ! -L "$target" ] || {
        [ -L "$target" ] && [ -f "$target" ] || return 1
    }
    [ -w "$target" ] || chmod u+w "$target" 2>/dev/null
    [ -w "$target" ] || return 1
    printf '%s\n' "$val" > "$target" 2>/dev/null
}
read_num_file() {
    src="$1"
    [ -r "$src" ] || return 1
    awk '
        {
            for (i = 1; i <= NF; i++) {
                gsub(/\r/, "", $i)
                if ($i ~ /^[0-9]+$/) {
                    print $i + 0
                    found = 1
                    exit
                }
            }
        }
        END {
            if (!found) exit 1
        }
    ' "$src" 2>/dev/null
}
read_minmax_table() {
    src="$1"
    [ -r "$src" ] || return 1
    awk '
        {
            for (i = 1; i <= NF; i++) {
                gsub(/\r/, "", $i)
                if ($i ~ /^[0-9]+$/) {
                    v = $i + 0
                    if (!has_val) {
                        min_v = v
                        max_v = v
                        has_val = 1
                    } else {
                        if (v < min_v) min_v = v
                        if (v > max_v) max_v = v
                    }
                }
            }
        }
        END {
            if (has_val) {
                printf "%d %d\n", min_v, max_v
            } else {
                exit 1
            }
        }
    ' "$src" 2>/dev/null
}
resolve_avail_file() {
    dir="$1"
    if [ -r "$dir/scaling_available_frequencies" ]; then
        printf '%s\n' "$dir/scaling_available_frequencies"
        return 0
    fi
    if [ -r "$dir/available_frequencies" ]; then
        printf '%s\n' "$dir/available_frequencies"
        return 0
    fi
    return 1
}
canon_dir() {
    d="$1"
    [ -d "$d" ] || return 1
    if command -v readlink >/dev/null 2>&1; then
        resolved=$(readlink -f "$d" 2>/dev/null)
        if [ -n "$resolved" ] && [ -d "$resolved" ]; then
            printf '%s\n' "$resolved"
            return 0
        fi
    fi
    (cd "$d" 2>/dev/null && pwd -P)
}
CPU="|"
apply_cpu_dir() {
    raw_dir="$1"
    cdir=$(canon_dir "$raw_dir")
    [ -n "$cdir" ] || return 0
    case "$CPU" in
        *"|$cdir|"*) return 0 ;;
    esac
    CPU="${CPU}${cdir}|"
    avail_file=$(resolve_avail_file "$cdir")
    avail_min=""
    avail_max=""
    if [ -n "$avail_file" ]; then
        minmax=$(read_minmax_table "$avail_file")
        if [ -n "$minmax" ]; then
            avail_min=${minmax%% *}
            avail_max=${minmax##* }
        fi
    fi
    cpu_max=""
    if [ -f "$cdir/cpuinfo_max_freq" ]; then
        cpu_max=$(read_num_file "$cdir/cpuinfo_max_freq" 2>/dev/null)
    fi
    [ -n "$cpu_max" ] || cpu_max="$avail_max"
    cpu_min=""
    if [ -f "$cdir/cpuinfo_min_freq" ]; then
        cpu_min=$(read_num_file "$cdir/cpuinfo_min_freq" 2>/dev/null)
    fi
    [ -n "$cpu_min" ] || cpu_min="$avail_min"
    if [ -n "$cpu_max" ] && [ -f "$cdir/scaling_max_freq" ]; then
        write "$cdir/scaling_max_freq" "$cpu_max"
    fi
    if [ -n "$cpu_min" ] && [ -f "$cdir/scaling_min_freq" ]; then
        write "$cdir/scaling_min_freq" "$cpu_min"
    fi
}
for policy_dir in /sys/devices/system/cpu/cpufreq/policy*; do
    [ -d "$policy_dir" ] && apply_cpu_dir "$policy_dir"
done
for cpu_freq_dir in /sys/devices/system/cpu/cpu*/cpufreq; do
    [ -d "$cpu_freq_dir" ] && apply_cpu_dir "$cpu_freq_dir"
done
GPU="|"
apply_gpu_dir() {
    raw_gdir="$1"
    gdir=$(canon_dir "$raw_gdir")
    [ -n "$gdir" ] || return 0
    case "$GPU" in
        *"|$gdir|"*) return 0 ;;
    esac
    GPU="${GPU}${gdir}|"
    avail_file=$(resolve_avail_file "$gdir")
    [ -n "$avail_file" ] || return 0
    minmax=$(read_minmax_table "$avail_file")
    [ -n "$minmax" ] || return 0
    gpu_min=${minmax%% *}
    gpu_max=${minmax##* }
    [ -n "$gpu_min" ] && [ -n "$gpu_max" ] || return 0
    for min_path in \
        "$gdir/min_freq" \
        "$gdir/scaling_min_freq" \
        "$gdir/gpu_min_clock"
    do
        [ -f "$min_path" ] && write "$min_path" "$gpu_min"
    done
    for max_path in \
        "$gdir/max_freq" \
        "$gdir/scaling_max_freq" \
        "$gdir/gpu_max_clock"
    do
        [ -f "$max_path" ] && write "$max_path" "$gpu_max"
    done
}

for gpu_candidate in \
    /sys/class/kgsl/kgsl-3d0/devfreq \
    /sys/class/kgsl/kgsl-3d0 \
    /sys/kernel/gpu \
    /sys/devices/platform/*.mali/devfreq/devfreq* \
    /sys/devices/platform/*.mali/devfreq \
    /sys/devices/platform/*.mali \
    /sys/devices/platform/*.gpu/devfreq/devfreq* \
    /sys/devices/platform/*.gpu/devfreq \
    /sys/devices/platform/*.gpu \
    /sys/class/mpgpu \
    /sys/devices/platform/soc/*.v3d \
    /sys/class/drm/card*/device \
    /sys/class/misc/pvrsrvkm \
    /sys/devices/platform/*.pvrsrvkm \
    /sys/devices/platform/*.powervr
do
    [ -d "$gpu_candidate" ] && apply_gpu_dir "$gpu_candidate"
done