# Write to OS System/Device and Hardware Files.
write() {
	[ -n "$1" ] && [ -e "$1" ] && [ ! -d "$1" ] || return 1
	chmod +w "$1" 2>/dev/null
	if ! printf '%s\n' "$2" > "$1" 2>/dev/null; then
		return 1
	fi
}

# Sync Data.
sync

# CPU Cores Online/Offline, CPU/GPU Clocks/Frequencies Speed and Device Charging Power Modification.
# NOTE:
# THIS PARAMETERS IS OPTIONAL.
# DON'T TOUCH/MODIFY THE PARAMETERS IF YOU DON'T KNOW ABOUT IT.
# For CPU/GPU Clocks/Frequencies Speed Modification:
# Most APUs and CPUs clocks and frequencies speed clusters are divided into 2, 3 or more depends on hardware configurations from OEMs/Manufactuers.
# Available CPU Clocks/Frequencies can be located in this paths - /sys/devices/system/cpu/cpu*/cpufreq/ or /sys/devices/system/cpu/cpufreq/policy*.
# Available GPU Clocks/Frequencies can be located in this paths - /sys/class/kgsl/kgsl-3d0/devfreq/.
# System Kernel will and should correct the value itseft if wrong value is detected and only work on CPU Clocks/Frequencies Speed.
# Note that CPU/GPU Clocks/Frequencies Speed modification may not work and/or supported due to hardware sources codes limitations from OEMs/Manufactuers.
# For Device Charging Power Modification:
# Be sure to set the value correctly - For example: 1500000 = 1500 mAh = Around 5 and 6 Watt.
# Note that this modification may not/no longer work and/or supported, including newer Android Devices, due to hardware sources codes limitations from OEMs/Manufactuers.
# Get correct information about the device's max charging current value (Wattage or mAh).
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
write /sys/class/kgsl/kgsl-3d0/devfreq/governor 
write /sys/class/kgsl/kgsl-3d0/devfreq/min_freq 
write /sys/class/kgsl/kgsl-3d0/devfreq/max_freq 

# Generic GPU Clocks and Frequencies
write /sys/kernel/gpu/gpu_min_clock 
write /sys/kernel/gpu/gpu_max_clock 
write /sys/kernel/gpu/gpu_clock 

# ARM MALI GPU Clocks and Frequencies
write /sys/devices/platform/11800000.mali/devfreq/devfreq0/min_freq 
write /sys/devices/platform/11800000.mali/devfreq/devfreq0/max_freq 
write /sys/devices/platform/1c500000.mali/dvfs_min_lock 
write /sys/devices/platform/1c500000.mali/dvfs_max_lock 
write /sys/devices/platform/14000000.mali/dvfs_min_lock 
write /sys/devices/platform/14000000.mali/dvfs_max_lock 
write /sys/class/misc/mali0/device/dvfs_min_lock 
write /sys/class/misc/mali0/device/dvfs_max_lock 
write /sys/devices/platform/*.mali/dvfs_min_lock 
write /sys/devices/platform/*.mali/dvfs_max_lock 
write /sys/devices/platform/*/*.mali/dvfs_min_lock 
write /sys/devices/platform/*/*.mali/dvfs_max_lock 

# MEDIATEK GPU Clocks and Frequencies
write /proc/gpufreq/gpufreq_opp_freq 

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

# Device Charging Current (May be deprecated)
write /sys/class/power_supply/battery/constant_charge_current_max 