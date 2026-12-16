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
done

for node in /sys/devices/platform*/*dvfsrc/dvfsrc_req_ddr_opp
do
	printf "0\n" > "$node" 2>/dev/null
done