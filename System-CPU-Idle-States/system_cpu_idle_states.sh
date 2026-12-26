# Write to OS System/Device and Hardware Files.
write() {
	[ -n "$1" ] && [ -e "$1" ] && [ ! -d "$1" ] || return 1
	chmod +w "$1" 2>/dev/null
	if ! printf '%s\n' "$2" > "$1" 2>/dev/null; then
		return 1
	fi
}

for c_state in /sys/*/system/cpu/*/cpuidle/state*
do
	write "$c_state/disable" #<1 or 0>
done