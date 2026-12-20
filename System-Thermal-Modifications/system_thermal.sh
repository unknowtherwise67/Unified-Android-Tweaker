# Write to OS System/Device and Hardware Files.
write() {
	[ -n "$1" ] && [ -e "$1" ] && [ ! -d "$1" ] || return 1
	chmod +w "$1" 2>/dev/null
	if ! printf '%s\n' "$2" > "$1" 2>/dev/null; then
		return 1
	fi
}

# System Thermal Modifications Modifications.
write /sys/module/msm_thermal/core_control/enabled 0
write /sys/module/msm_thermal/vdd_restriction/enabled 0
write /sys/module/msm_thermal/vdd_mx/enabled 0
write /sys/module/msm_thermal/parameters/enabled N