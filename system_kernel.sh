# Write to OS System/Device and Hardware Files.
write() {
	[ -n "$1" ] && [ -e "$1" ] && [ ! -d "$1" ] || return 1
	chmod +w "$1" 2>/dev/null
	if ! printf '%s\n' "$2" > "$1" 2>/dev/null; then
		return 1
	fi
}

KVER=$(uname -r 2>/dev/null)
K_MAJ=$(printf '%s' "$KVER" | cut -d. -f1 | tr -cd '0-9')
K_MIN=$(printf '%s' "$KVER" | cut -d. -f2 | tr -cd '0-9')
case "$K_MAJ" in ''|*[!0-9]*) K_MAJ=5 ;; esac
case "$K_MIN" in ''|*[!0-9]*) K_MIN=10 ;; esac
K_NUM=$((K_MAJ * 100 + K_MIN))
API_LEVEL=$(getprop ro.build.version.sdk 2>/dev/null)
case "$API_LEVEL" in ''|*[!0-9]*) API_LEVEL=0 ;; esac
NCPU=$(nproc 2>/dev/null)
[ -z "$NCPU" ] && NCPU=$(grep -c '^processor' /proc/cpuinfo 2>/dev/null)
[ -z "$NCPU" ] || [ "$NCPU" -lt 1 ] && NCPU=8
MAX_CPU_IDX=$((NCPU - 1))
ALL_CPU_MASK=1
i=0
while [ "$i" -lt "$NCPU" ]; do
	ALL_CPU_MASK=$((ALL_CPU_MASK * 2))
	i=$((i + 1))
done
ALL_CPU_MASK=$((ALL_CPU_MASK - 1))
[ "$ALL_CPU_MASK" -le 0 ] && ALL_CPU_MASK=255
ALL_CPU_HEX=$(printf '%x' "$ALL_CPU_MASK" 2>/dev/null)
[ -z "$ALL_CPU_HEX" ] && ALL_CPU_HEX="ff"

# Device/Hardware/Kernel/Other
write /sys/kernel/rcu_expedited 1
write /sys/kernel/rcu_normal 0
write /sys/module/rcutree/parameters/rcu_expedited 1
write /sys/module/rcutree/parameters/rcu_normal 0
write /sys/module/rcutree/parameters/rcu_idle_gp_delay 0
write /sys/module/rcutree/parameters/rcu_idle_lazy_gp_delay 0
write /sys/module/rcutree/parameters/kthread_prio 50
write /sys/kernel/printk_devkmsg off
write /proc/sys/kernel/printk "3 4 1 3"
write /proc/sys/kernel/printk_ratelimit 3
write /proc/sys/kernel/printk_ratelimit_burst 5
write /proc/sys/kernel/random/read_wakeup_threshold 64
write /proc/sys/kernel/random/write_wakeup_threshold 128
write /proc/sys/fs/leases-enable 1
write /proc/sys/fs/lease-break-time 2
write /proc/sys/fs/dir-notify-enable 1
write /proc/sys/fs/aio-max-nr 1048576
write /proc/sys/fs/inotify/max_user_watches 524288
write /proc/sys/fs/inotify/max_queued_events 65536
write /proc/sys/fs/file-max 2097152
write /proc/sys/dev/tty/ldisc_autoload 0
write /sys/module/pm2/parameters/idle_sleep_mode Y
write /sys/module/exynos_acme/parameters/enable_suspend_freqs Y
write /sys/module/lpm_levels/parameters/secapp_sleep_disabled N
write /sys/module/lpm_levels/parameters/system_sleep_disabled N
write /sys/module/lpm_levels/parameters/cpu_sleep_disabled N
write /sys/module/lpm_levels/parameters/sleep_disabled N
write /sys/module/qcom_lpm/parameters/sleep_disabled N
write /sys/module/lpm_levels/parameters/lpm_prediction 1
write /proc/cpufreq/cpufreq_power_mode 1
write /sys/devices/system/cpu/sched/hint_enable 1
write /proc/sys/kernel/slide_boost_enabled 1
write /proc/sys/kernel/launcher_boost_enabled 1
write /sys/kernel/fp_boost/enabled 1
write /sys/module/cpu_input_boost/parameters/input_boost_duration 40
write /sys/module/cpu_input_boost/parameters/wake_boost_duration 80
write /sys/module/devfreq_boost/parameters/wake_boost_duration 80
write /sys/module/devfreq_boost/parameters/input_boost_duration 50
write /sys/kernel/perf_boost/enabled 1
write /sys/module/perfmgr/parameters/perfmgr_enable 1
write /sys/kernel/mi_reclaim/enable 1
write /sys/module/oplus_bsp_task_sched/parameters/ux_enable 1
write /sys/module/oplus_bsp_sched_assist/parameters/sched_assist_enabled 1
write /sys/kernel/ems/emstune/req_mode 1
write /sys/kernel/ems/ontime/enabled 1
write /sys/kernel/ems/frt/enabled 1
write /sys/module/workqueue/parameters/power_efficient Y
write /sys/class/mmc_host/mmc0/clk_scaling/enable 1
write /sys/class/mmc_host/mmc1/clk_scaling/enable 1
write /sys/module/mmc_core/parameters/use_spi_crc 0
write /sys/module/mmc_core/parameters/removable N
write /sys/module/mmc_core/parameters/crc 0
write /sys/module/sync/parameters/fsync_enabled 1
write /sys/kernel/dyn_fsync/Dyn_fsync_active 1
write /sys/kernel/oppo_display/LCM_CABC 1
write /sys/kernel/oppo_display/hbm 0
write /sys/kernel/oplus_display/LCM_CABC 1
write /sys/kernel/oplus_display/hbm 0
write /sys/kernel/oplus_display/oplus_display_fod_lhbm_mode 0
write /proc/touchpanel/game_switch_enable 0
write /proc/touchpanel/oplus_tp_direction 1
write /proc/touchpanel/oplus_tp_limit_enable 1
write /proc/touchpanel/oplus_tp_direction_limit 1
write /sys/devices/virtual/touch/touch_dev/bump_sample_rate 0
write /sys/module/synaptics_dsx/parameters/poll_mode 0
write /sys/module/goodix_ts/parameters/touch_boost 1
write /proc/touchpanel/tp_boost 1
write /sys/class/sec/switch/afc_disable 0
write /sys/module/fast_charge/force_fast_charge 0
write /sys/kernel/fast_charge/force_fast_charge 0
write /sys/kernel/gbe/gbe_enable1 1
write /sys/kernel/gbe/gbe_enable2 1
write /sys/kernel/ged/hal/dcs_mode 1
write /sys/module/ged/loading_base_dvfs_step 25
write /sys/module/ged/parameters/cpu_boost_policy 0
write /sys/module/ged/parameters/ged_smart_boost 1
write /sys/module/ged/parameters/gx_fb_dvfs_margin 20
write /sys/module/ged/parameters/gx_tb_dvfs_margin 10
write /sys/module/ged/parameters/target_t_cpu_remained 1000
write /sys/module/ged/parameters/is_GED_KPI_enabled 1
write /sys/module/ged/parameters/gpu_debug_enable 0
write /sys/module/ged/parameters/ged_force_mdp_enable 0
write /sys/module/ged/parameters/ged_log_perf_trace_enable 0
write /sys/module/ged/parameters/ged_log_trace_enable 0
write /sys/module/ged/parameters/ged_monitor_3D_fence_debug 0
write /sys/module/ged/parameters/ged_monitor_3D_fence_disable 0
write /sys/module/ged/parameters/ged_monitor_3D_fence_systrace 0
write /sys/module/ged/parameters/gx_game_mode 0
write /sys/module/ged/parameters/boost_amp 0
write /sys/module/ged/parameters/boost_extra 0
write /sys/module/ged/parameters/boost_gpu_enable 1
write /sys/module/ged/parameters/enable_cpu_boost 1
write /sys/module/ged/parameters/enable_gpu_boost 1
write /sys/module/ged/parameters/gx_frc_mode 1
write /sys/module/ged/parameters/gx_boost_on 0
write /sys/module/ged/parameters/gx_force_cpu_boost 0
write /sys/module/ged/parameters/enable_game_self_frc_detect 1
write /sys/module/ged/parameters/ged_boost_enable 1
write /sys/module/ged/parameters/gx_3D_benchmark_on 0
write /sys/module/ged/parameters/gpu_dvfs_enable 1
write /proc/perfmgr/tchbst/user/usrtch/enable 1
write /proc/perfmgr/tchbst/user/usrtch/touch_boost_opp 0
write /proc/perfmgr/tchbst/user/usrtch/touch_boost_duration 40000000
write /proc/perfmgr/boost_ctrl/cpu_ctrl/cfp_enable 1
write /proc/perfmgr/boost_ctrl/cpu_ctrl/cfp_up_loading 65
write /proc/perfmgr/boost_ctrl/cpu_ctrl/cfp_down_loading 30
write /proc/perfmgr/boost_ctrl/eas_ctrl/perfserv_prefer_idle 1
write /proc/perfmgr/boost_ctrl/eas_ctrl/perfserv_fg_boost 10
write /proc/perfmgr/boost_ctrl/eas_ctrl/perfserv_ta_boost 15
write /proc/perfmgr/boost_ctrl/eas_ctrl/perfserv_bg_boost 0
write /proc/perfmgr/boost_ctrl/eas_ctrl/perfserv_uclamp_min 64
write /proc/perfmgr/boost_ctrl/eas_ctrl/perfserv_fg_uclamp_min 128
write /proc/perfmgr/boost_ctrl/eas_ctrl/perfserv_ta_uclamp_min 192
write /proc/perfmgr/boost_ctrl/eas_ctrl/perfserv_bg_uclamp_min 0
write /proc/perfmgr/boost_ctrl/eas_ctrl/perfserv_uclamp_max 1024
write /proc/perfmgr/boost_ctrl/eas_ctrl/perfserv_fg_uclamp_max 1024
write /proc/perfmgr/boost_ctrl/eas_ctrl/perfserv_ta_uclamp_max 1024

for tr_on in /sys/kernel/tracing/tracing_on /sys/kernel/debug/tracing/tracing_on; do
	write "$tr_on" 0
done
for tr_evt in \
	/sys/kernel/tracing/events/sched/sched_boost_cpu/enable \
	/sys/kernel/debug/tracing/events/sched/sched_boost_cpu/enable \
	/sys/kernel/tracing/events/sched/sched_switch/enable \
	/sys/kernel/debug/tracing/events/sched/sched_switch/enable; do
	write "$tr_evt" 0
done

for ufshc in \
	/sys/devices/platform/soc/*.ufshc \
	/sys/devices/platform/*.ufshc \
	/sys/bus/platform/drivers/ufshcd/* \
	/sys/class/scsi_host/host*/device; do
	[ -d "$ufshc" ] || continue
	write "$ufshc/clkscale_enable" 1
	write "$ufshc/clkgate_enable" 1
	write "$ufshc/hibern8_on_idle_enable" 1
	write "$ufshc/auto_hibern8" 5000
	write "$ufshc/wb_enable" 1
	write "$ufshc/wb_on" 1
done

Path="
/sys/kernel/debug/fpsgo/common/force_onoff
/sys/kernel/debug/fpsgo/common/fpsgo_enable
/sys/kernel/debug/fpsgo/common/fpsgo_status
/sys/kernel/debug/fpsgo/fbt/fbt_enable
/sys/kernel/debug/fpsgo/fst/fst_enable
/sys/kernel/debug/fpsgo/fstb/fstb_enable
/sys/kernel/debug/fpsgo/xgf/xgf_enable
/sys/kernel/fpsgo/common/force_onoff
/sys/kernel/fpsgo/common/fpsgo_enable
/sys/kernel/fpsgo/common/fpsgo_status
/sys/kernel/fpsgo/fbt/fbt_enable
/sys/kernel/fpsgo/fst/fst_enable
/sys/kernel/fpsgo/fstb/fstb_enable
/sys/kernel/fpsgo/xgf/xgf_enable
/sys/module/mtk_fpsgo/parameters/fpsgo_enable
/sys/module/mtk_fpsgo/parameters/fbt_enable
/sys/module/mtk_fpsgo/parameters/fstb_enable
/sys/module/mtk_fpsgo/parameters/xgf_enable
"
for fpsgo in $Path; do
	[ -w "$fpsgo" ] || continue
	printf "1\n" > "$fpsgo" 2>/dev/null
done

PPM_DIR="/proc/ppm"
POLICY_STATUS="$PPM_DIR/policy_status"
PPM_ENABLED="$PPM_DIR/enabled"
policy=""
if [ -r "$POLICY_STATUS" ]; then
	while IFS= read -r line; do
		case "$line" in
			*"["*"]"*"PPM_POLICY_"*)
				idx="${line#*\[}"
				idx="${idx%%\]*}"
				case "$idx" in
					''|*[!0-9]*) ;;
					*) policy="$policy $idx" ;;
				esac
				;;
		esac
	done < "$POLICY_STATUS"
fi
if [ -w "$POLICY_STATUS" ] && [ -n "$policy" ]; then
	for idx in $policy; do
		echo "$idx 1" > "$POLICY_STATUS" 2>/dev/null || true
	done
fi
if [ -e "$PPM_ENABLED" ] && [ -w "$PPM_ENABLED" ]; then
	echo "1" > "$PPM_ENABLED" 2>/dev/null || echo "enable" > "$PPM_ENABLED" 2>/dev/null || true
fi

# Schedulers
for sched in /proc/sys/kernel /sys/kernel/debug /sys/kernel/debug/sched
do
	write /proc/sys/kernel/sched_schedstats 0
	write /proc/sys/kernel/perf_event_paranoid 3
	write "$sched/sched_tunable_scaling" 0
	write "$sched/sched_conservative_pl" 1
	write "$sched/perf_cpu_time_max_percent" 3
	write "$sched/sched_util_clamp_max" 1024
	write "$sched/sched_util_clamp_min" 128
	write "$sched/sched_util_clamp_min_rt_default" 128
	write "$sched/sched_cfs_boost" 0
	write "$sched/schedtune.boost" 0
	write "$sched/sched_stune_task_threshold" 15
	write "$sched/sched_min_task_util_for_boost" 40
	write "$sched/sched_min_task_util_for_boost_colocation" 25
	write "$sched/sched_is_big_little" 1
	write "$sched/sched_use_walt_task_util" 1
	write "$sched/sched_use_walt_cpu_util" 1
	write "$sched/sched_dynamic_ravg_window_enable" 1
	write "$sched/sched_ravg_hist_size" 5
	write "$sched/sched_pelt_multiplier" 1
	write "$sched/sched_window_stats_policy" 2
	write "$sched/sched_ravg_window_nr_ticks" 1
	write "$sched/sched_time_avg" 1000
	write "$sched/sched_time_avg_ms" 100
	write "$sched/sched_shares_window_ns" 10000000
	write "$sched/sched_shares_window" 10000000
	write "$sched/sched_task_unfilter_period" 100000000
	write "$sched/sched_latency_ns" 4000000
	write "$sched/sched_min_granularity_ns" 1000000
	write "$sched/sched_wakeup_granularity_ns" 750000
	write "$sched/sched_short_burst_ns" 3000000
	write "$sched/sched_short_sleep_ns" 1500000
	write "$sched/sched_select_prev_cpu_us" 1000
	write "$sched/sched_wake_to_idle" 1
	write "$sched/sched_child_runs_first" 1
	write "$sched/sched_autogroup_enabled" 1
	write "$sched/sched_prefer_sync_wakee_to_waker" 1
	write "$sched/sched_sync_hint_enable" 1
	write "$sched/sched_user_hint" 1
	write "$sched/sched_isolation_hint" 1
	write "$sched/sched_deadline_period_max_us" 4194304
	write "$sched/sched_deadline_period_min_us" 100
	write "$sched/sched_rt_period_us" 1000000
	write "$sched/sched_rt_runtime_us" 950000
	write "$sched/sched_rr_timeslice_us" 15000
	write "$sched/sched_rr_timeslice_ms" 15
	write "$sched/sched_migration_cost_ns" 250000
	write "$sched/sched_nr_migrate" 16
	write "$sched/sched_spill_load" 80
	write "$sched/sched_spill_nr_run" 2
	write "$sched/sched_asym_cap_sibling_freq_match_pct" 75
	write "$sched/sched_upmigrate" 75
	write "$sched/sched_downmigrate" 55
	write "$sched/sched_group_upmigrate" 80
	write "$sched/sched_group_downmigrate" 60
	write "$sched/sched_grp_upmigrate" 80
	write "$sched/sched_grp_downmigrate" 60
	write "$sched/sched_walt_init_task_load_pct" 35
	write "$sched/sched_init_task_load" 35
	write "$sched/sched_initial_task_util" 192
	write "$sched/sched_many_wakeup_threshold" 16
	write "$sched/sched_walt_cpu_high_irqload" 25
	write "$sched/sched_big_waker_task_load" 25
	write "$sched/sched_small_wakee_task_load" 15
	write "$sched/sched_restrict_cluster_spill" 1
	write "$sched/sched_force_lb_enable" 1
	write "$sched/sched_prefer_spread" 0
	write "$sched/sched_coloc_busy_hyst_ns" 20000000
	write "$sched/sched_coloc_busy_hysteresis_enable_cpus" "$ALL_CPU_MASK"
	write "$sched/sched_coloc_busy_hyst_max_ms" 20
	write "$sched/sched_enable_thread_grouping" 1
	write "$sched/sched_min_task_util_for_colocation" 25
	write "$sched/sched_little_cluster_coloc_fmin_khz" 0
	write "$sched/sched_walt_rotate_big_tasks" 1
	write "$sched/sched_big_task_rotation" 1
	write "$sched/sched_freq_aggregate" 1
	write "$sched/sched_freq_aggregate_threshold" 0
	write "$sched/sched_freq_dec_notify" 1
	write "$sched/sched_freq_inc_notify" 1
	write "$sched/sched_pred_alert_freq" 0
	write "$sched/sched_cstate_aware" 1
	write "$sched/sched_assist_scenes" 255
	write "$sched/sched_assist_enabled" 1
	write "$sched/sched_assist_ux_uclamp_max_enable" 1
	write "$sched/sched_cfs_bandwidth_slice_us" 1000

	if [ "$K_NUM" -ge 600 ]; then
		write "$sched/sched_min_granularity_ns" 750000
		write "$sched/sched_wakeup_granularity_ns" 500000
		write "$sched/sched_migration_cost_ns" 200000
	fi

	if [ "$K_NUM" -ge 606 ]; then
		write "$sched/base_slice_ns" 1800000
		write "$sched/sched_base_slice_ns" 1800000
		write "$sched/sched_nr_migrate" 12
	fi

	if [ "$K_NUM" -ge 612 ]; then
		write "$sched/sched_proxy_exec" 1
	fi
done

for walt_dir in /proc/sys/walt /sys/module/walt/parameters /sys/kernel/walt; do
	[ -d "$walt_dir" ] || continue
	write "$walt_dir/sched_upmigrate" "75 80"
	write "$walt_dir/sched_downmigrate" "55 60"
	write "$walt_dir/sched_group_upmigrate" 80
	write "$walt_dir/sched_group_downmigrate" 60
	write "$walt_dir/sched_walt_init_task_load_pct" 35
	write "$walt_dir/sched_walt_rotate_big_tasks" 1
	write "$walt_dir/sched_coloc_busy_hyst_ns" 20000000
	write "$walt_dir/sched_coloc_busy_hysteresis_enable_cpus" "$ALL_CPU_MASK"
	write "$walt_dir/sched_min_task_util_for_boost" 40
	write "$walt_dir/sched_min_task_util_for_colocation" 25
	write "$walt_dir/sched_conservative_pl" 1
	write "$walt_dir/sched_pipeline_cpus" "$ALL_CPU_MASK"
	write "$walt_dir/sched_asym_cap_sibling_freq_match_pct" 75
	write "$walt_dir/sched_boost" 0
	write "$walt_dir/sched_wake_to_idle" 1
	if [ "$K_NUM" -ge 600 ]; then
		write "$walt_dir/sched_coloc_busy_hyst_max_ms" 20
		write "$walt_dir/sched_big_task_rotation" 1
	fi
done

for cus_dir in \
	/proc/sys/oplus_scheduler/sched_assist \
	/proc/sys/oplus_scheduler \
	/sys/module/oplus_bsp_task_sched/parameters \
	/sys/module/oplus_bsp_sched_assist/parameters \
	/sys/module/mtk_core_pause/parameters \
	/sys/kernel/ems \
	/sys/kernel/ems/ontime \
	/sys/kernel/ems/frt \
	/sys/kernel/ems/emstune \
	/sys/kernel/hmp; do
	[ -d "$cus_dir" ] || continue
	write "$cus_dir/sched_assist_enabled" 1
	write "$cus_dir/sched_assist_scenes" 255
	write "$cus_dir/sched_assist_ux_uclamp_max_enable" 1
	write "$cus_dir/ux_enable" 1
	write "$cus_dir/up_threshold" 75
	write "$cus_dir/down_threshold" 55
	write "$cus_dir/enabled" 1
done

for sf in /sys/kernel/sched_features /sys/kernel/debug/sched_features
do
	[ -w "$sf" ] || continue
	write "$sf" GENTLE_FAIR_SLEEPERS
	write "$sf" NO_HRTICK
	write "$sf" NO_DOUBLE_TICK
	write "$sf" NO_RT_RUNTIME_SHARE
	write "$sf" NEXT_BUDDY
	write "$sf" NO_LAST_BUDDY
	write "$sf" TTWU_QUEUE
	write "$sf" UTIL_EST
	write "$sf" ARCH_CAPACITY
	write "$sf" ARCH_POWER
	write "$sf" START_DEBIT
	write "$sf" CACHE_HOT_BUDDY
	write "$sf" NO_LB_BIAS
	write "$sf" NONTASK_CAPACITY
	write "$sf" RT_PUSH_IPI
	write "$sf" NO_FORCE_SD_OVERLAP
	write "$sf" NO_LB_MIN
	write "$sf" NO_ATTACH_AGE_LOAD
	write "$sf" NO_SIS_AVG_CPU
	write "$sf" NO_MIN_CAPACITY_CAPPING
	write "$sf" NO_FBT_STRICT_ORDER
	write "$sf" EAS_USE_NEED_IDLE
	write "$sf" ENERGY_AWARE
	write "$sf" SCHED_HMP
	write "$sf" SCHED_MTK_EAS
	write "$sf" NO_TTWU_SERIALIZE

	if [ "$K_NUM" -ge 600 ]; then
		write "$sf" RUN_TO_PARITY
		write "$sf" PLACE_LAG
	fi

	if [ "$K_NUM" -ge 606 ]; then
		write "$sf" EEVDF
		write "$sf" WAKEUP_PREEMPTION
		write "$sf" NO_DELAY_DEQUEUE
		write "$sf" NO_DELAY_ZERO
	else
		write "$sf" WAKEUP_PREEMPTION
	fi

	if [ "$K_NUM" -ge 612 ]; then
		write "$sf" PROXY_EXEC
	fi
done

# Memory
# Write to OS System/Device and Hardware Files.
write() {
	[ -n "$1" ] && [ -e "$1" ] && [ ! -d "$1" ] || return 1
	chmod +w "$1" 2>/dev/null
	if ! printf '%s\n' "$2" > "$1" 2>/dev/null; then
		return 1
	fi
}

KVER=$(uname -r 2>/dev/null)
K_MAJ=$(printf '%s' "$KVER" | cut -d. -f1 | tr -cd '0-9')
K_MIN=$(printf '%s' "$KVER" | cut -d. -f2 | tr -cd '0-9')
case "$K_MAJ" in ''|*[!0-9]*) K_MAJ=5 ;; esac
case "$K_MIN" in ''|*[!0-9]*) K_MIN=10 ;; esac
K_NUM=$((K_MAJ * 100 + K_MIN))
API_LEVEL=$(getprop ro.build.version.sdk 2>/dev/null)
case "$API_LEVEL" in ''|*[!0-9]*) API_LEVEL=0 ;; esac
NCPU=$(nproc 2>/dev/null)
[ -z "$NCPU" ] && NCPU=$(grep -c '^processor' /proc/cpuinfo 2>/dev/null)
[ -z "$NCPU" ] || [ "$NCPU" -lt 1 ] && NCPU=8
MAX_CPU_IDX=$((NCPU - 1))
ALL_CPU_MASK=1
i=0
while [ "$i" -lt "$NCPU" ]; do
	ALL_CPU_MASK=$((ALL_CPU_MASK * 2))
	i=$((i + 1))
done
ALL_CPU_MASK=$((ALL_CPU_MASK - 1))
[ "$ALL_CPU_MASK" -le 0 ] && ALL_CPU_MASK=255
ALL_CPU_HEX=$(printf '%x' "$ALL_CPU_MASK" 2>/dev/null)
[ -z "$ALL_CPU_HEX" ] && ALL_CPU_HEX="ff"

# Device/Hardware/Kernel/Other
write /sys/kernel/rcu_expedited 1
write /sys/kernel/rcu_normal 0
write /sys/module/rcutree/parameters/rcu_expedited 1
write /sys/module/rcutree/parameters/rcu_normal 0
write /sys/module/rcutree/parameters/rcu_idle_gp_delay 0
write /sys/module/rcutree/parameters/rcu_idle_lazy_gp_delay 0
write /sys/module/rcutree/parameters/kthread_prio 50
write /sys/kernel/printk_devkmsg off
write /proc/sys/kernel/printk "3 4 1 3"
write /proc/sys/kernel/printk_ratelimit 3
write /proc/sys/kernel/printk_ratelimit_burst 5
write /proc/sys/kernel/random/read_wakeup_threshold 64
write /proc/sys/kernel/random/write_wakeup_threshold 128
write /proc/sys/fs/leases-enable 1
write /proc/sys/fs/lease-break-time 2
write /proc/sys/fs/dir-notify-enable 1
write /proc/sys/fs/aio-max-nr 1048576
write /proc/sys/fs/inotify/max_user_watches 524288
write /proc/sys/fs/inotify/max_queued_events 65536
write /proc/sys/fs/file-max 2097152
write /proc/sys/dev/tty/ldisc_autoload 0
write /sys/module/pm2/parameters/idle_sleep_mode Y
write /sys/module/exynos_acme/parameters/enable_suspend_freqs Y
write /sys/module/lpm_levels/parameters/secapp_sleep_disabled N
write /sys/module/lpm_levels/parameters/system_sleep_disabled N
write /sys/module/lpm_levels/parameters/cpu_sleep_disabled N
write /sys/module/lpm_levels/parameters/sleep_disabled N
write /sys/module/qcom_lpm/parameters/sleep_disabled N
write /sys/module/lpm_levels/parameters/lpm_prediction 1
write /proc/cpufreq/cpufreq_power_mode 1
write /sys/devices/system/cpu/sched/hint_enable 1
write /proc/sys/kernel/slide_boost_enabled 1
write /proc/sys/kernel/launcher_boost_enabled 1
write /sys/kernel/fp_boost/enabled 1
write /sys/module/cpu_input_boost/parameters/input_boost_duration 40
write /sys/module/cpu_input_boost/parameters/wake_boost_duration 80
write /sys/module/devfreq_boost/parameters/wake_boost_duration 80
write /sys/module/devfreq_boost/parameters/input_boost_duration 50
write /sys/kernel/perf_boost/enabled 1
write /sys/module/perfmgr/parameters/perfmgr_enable 1
write /sys/kernel/mi_reclaim/enable 1
write /sys/module/oplus_bsp_task_sched/parameters/ux_enable 1
write /sys/module/oplus_bsp_sched_assist/parameters/sched_assist_enabled 1
write /sys/kernel/ems/emstune/req_mode 1
write /sys/kernel/ems/ontime/enabled 1
write /sys/kernel/ems/frt/enabled 1
write /sys/module/workqueue/parameters/power_efficient Y
write /sys/class/mmc_host/mmc0/clk_scaling/enable 1
write /sys/class/mmc_host/mmc1/clk_scaling/enable 1
write /sys/module/mmc_core/parameters/use_spi_crc 0
write /sys/module/mmc_core/parameters/removable N
write /sys/module/mmc_core/parameters/crc 0
write /sys/module/sync/parameters/fsync_enabled 1
write /sys/kernel/dyn_fsync/Dyn_fsync_active 1
write /sys/kernel/oppo_display/LCM_CABC 1
write /sys/kernel/oppo_display/hbm 0
write /sys/kernel/oplus_display/LCM_CABC 1
write /sys/kernel/oplus_display/hbm 0
write /sys/kernel/oplus_display/oplus_display_fod_lhbm_mode 0
write /proc/touchpanel/game_switch_enable 0
write /proc/touchpanel/oplus_tp_direction 1
write /proc/touchpanel/oplus_tp_limit_enable 1
write /proc/touchpanel/oplus_tp_direction_limit 1
write /sys/devices/virtual/touch/touch_dev/bump_sample_rate 0
write /sys/module/synaptics_dsx/parameters/poll_mode 0
write /sys/module/goodix_ts/parameters/touch_boost 1
write /proc/touchpanel/tp_boost 1
write /sys/class/sec/switch/afc_disable 0
write /sys/module/fast_charge/force_fast_charge 0
write /sys/kernel/fast_charge/force_fast_charge 0
write /sys/kernel/gbe/gbe_enable1 1
write /sys/kernel/gbe/gbe_enable2 1
write /sys/kernel/ged/hal/dcs_mode 1
write /sys/module/ged/loading_base_dvfs_step 25
write /sys/module/ged/parameters/cpu_boost_policy 0
write /sys/module/ged/parameters/ged_smart_boost 1
write /sys/module/ged/parameters/gx_fb_dvfs_margin 20
write /sys/module/ged/parameters/gx_tb_dvfs_margin 10
write /sys/module/ged/parameters/target_t_cpu_remained 1000
write /sys/module/ged/parameters/is_GED_KPI_enabled 1
write /sys/module/ged/parameters/gpu_debug_enable 0
write /sys/module/ged/parameters/ged_force_mdp_enable 0
write /sys/module/ged/parameters/ged_log_perf_trace_enable 0
write /sys/module/ged/parameters/ged_log_trace_enable 0
write /sys/module/ged/parameters/ged_monitor_3D_fence_debug 0
write /sys/module/ged/parameters/ged_monitor_3D_fence_disable 0
write /sys/module/ged/parameters/ged_monitor_3D_fence_systrace 0
write /sys/module/ged/parameters/gx_game_mode 0
write /sys/module/ged/parameters/boost_amp 0
write /sys/module/ged/parameters/boost_extra 0
write /sys/module/ged/parameters/boost_gpu_enable 1
write /sys/module/ged/parameters/enable_cpu_boost 1
write /sys/module/ged/parameters/enable_gpu_boost 1
write /sys/module/ged/parameters/gx_frc_mode 1
write /sys/module/ged/parameters/gx_boost_on 0
write /sys/module/ged/parameters/gx_force_cpu_boost 0
write /sys/module/ged/parameters/enable_game_self_frc_detect 1
write /sys/module/ged/parameters/ged_boost_enable 1
write /sys/module/ged/parameters/gx_3D_benchmark_on 0
write /sys/module/ged/parameters/gpu_dvfs_enable 1
write /proc/perfmgr/tchbst/user/usrtch/enable 1
write /proc/perfmgr/tchbst/user/usrtch/touch_boost_opp 0
write /proc/perfmgr/tchbst/user/usrtch/touch_boost_duration 40000000
write /proc/perfmgr/boost_ctrl/cpu_ctrl/cfp_enable 1
write /proc/perfmgr/boost_ctrl/cpu_ctrl/cfp_up_loading 65
write /proc/perfmgr/boost_ctrl/cpu_ctrl/cfp_down_loading 30
write /proc/perfmgr/boost_ctrl/eas_ctrl/perfserv_prefer_idle 1
write /proc/perfmgr/boost_ctrl/eas_ctrl/perfserv_fg_boost 10
write /proc/perfmgr/boost_ctrl/eas_ctrl/perfserv_ta_boost 15
write /proc/perfmgr/boost_ctrl/eas_ctrl/perfserv_bg_boost 0
write /proc/perfmgr/boost_ctrl/eas_ctrl/perfserv_uclamp_min 64
write /proc/perfmgr/boost_ctrl/eas_ctrl/perfserv_fg_uclamp_min 128
write /proc/perfmgr/boost_ctrl/eas_ctrl/perfserv_ta_uclamp_min 192
write /proc/perfmgr/boost_ctrl/eas_ctrl/perfserv_bg_uclamp_min 0
write /proc/perfmgr/boost_ctrl/eas_ctrl/perfserv_uclamp_max 1024
write /proc/perfmgr/boost_ctrl/eas_ctrl/perfserv_fg_uclamp_max 1024
write /proc/perfmgr/boost_ctrl/eas_ctrl/perfserv_ta_uclamp_max 1024

for tr_on in /sys/kernel/tracing/tracing_on /sys/kernel/debug/tracing/tracing_on; do
	write "$tr_on" 0
done
for tr_evt in \
	/sys/kernel/tracing/events/sched/sched_boost_cpu/enable \
	/sys/kernel/debug/tracing/events/sched/sched_boost_cpu/enable \
	/sys/kernel/tracing/events/sched/sched_switch/enable \
	/sys/kernel/debug/tracing/events/sched/sched_switch/enable; do
	write "$tr_evt" 0
done

for ufshc in \
	/sys/devices/platform/soc/*.ufshc \
	/sys/devices/platform/*.ufshc \
	/sys/bus/platform/drivers/ufshcd/* \
	/sys/class/scsi_host/host*/device; do
	[ -d "$ufshc" ] || continue
	write "$ufshc/clkscale_enable" 1
	write "$ufshc/clkgate_enable" 1
	write "$ufshc/hibern8_on_idle_enable" 1
	write "$ufshc/auto_hibern8" 5000
	write "$ufshc/wb_enable" 1
	write "$ufshc/wb_on" 1
done

Path="
/sys/kernel/debug/fpsgo/common/force_onoff
/sys/kernel/debug/fpsgo/common/fpsgo_enable
/sys/kernel/debug/fpsgo/common/fpsgo_status
/sys/kernel/debug/fpsgo/fbt/fbt_enable
/sys/kernel/debug/fpsgo/fst/fst_enable
/sys/kernel/debug/fpsgo/fstb/fstb_enable
/sys/kernel/debug/fpsgo/xgf/xgf_enable
/sys/kernel/fpsgo/common/force_onoff
/sys/kernel/fpsgo/common/fpsgo_enable
/sys/kernel/fpsgo/common/fpsgo_status
/sys/kernel/fpsgo/fbt/fbt_enable
/sys/kernel/fpsgo/fst/fst_enable
/sys/kernel/fpsgo/fstb/fstb_enable
/sys/kernel/fpsgo/xgf/xgf_enable
/sys/module/mtk_fpsgo/parameters/fpsgo_enable
/sys/module/mtk_fpsgo/parameters/fbt_enable
/sys/module/mtk_fpsgo/parameters/fstb_enable
/sys/module/mtk_fpsgo/parameters/xgf_enable
"
for fpsgo in $Path; do
	[ -w "$fpsgo" ] || continue
	printf "1\n" > "$fpsgo" 2>/dev/null
done

PPM_DIR="/proc/ppm"
POLICY_STATUS="$PPM_DIR/policy_status"
PPM_ENABLED="$PPM_DIR/enabled"
policy=""
if [ -r "$POLICY_STATUS" ]; then
	while IFS= read -r line; do
		case "$line" in
			*"["*"]"*"PPM_POLICY_"*)
				idx="${line#*\[}"
				idx="${idx%%\]*}"
				case "$idx" in
					''|*[!0-9]*) ;;
					*) policy="$policy $idx" ;;
				esac
				;;
		esac
	done < "$POLICY_STATUS"
fi
if [ -w "$POLICY_STATUS" ] && [ -n "$policy" ]; then
	for idx in $policy; do
		echo "$idx 1" > "$POLICY_STATUS" 2>/dev/null || true
	done
fi
if [ -e "$PPM_ENABLED" ] && [ -w "$PPM_ENABLED" ]; then
	echo "1" > "$PPM_ENABLED" 2>/dev/null || echo "enable" > "$PPM_ENABLED" 2>/dev/null || true
fi

# Schedulers
for sched in /proc/sys/kernel /sys/kernel/debug /sys/kernel/debug/sched
do
	write /proc/sys/kernel/sched_schedstats 0
	write /proc/sys/kernel/perf_event_paranoid 3
	write "$sched/sched_tunable_scaling" 0
	write "$sched/sched_conservative_pl" 1
	write "$sched/perf_cpu_time_max_percent" 3
	write "$sched/sched_util_clamp_max" 1024
	write "$sched/sched_util_clamp_min" 128
	write "$sched/sched_util_clamp_min_rt_default" 128
	write "$sched/sched_cfs_boost" 0
	write "$sched/schedtune.boost" 0
	write "$sched/sched_stune_task_threshold" 15
	write "$sched/sched_min_task_util_for_boost" 40
	write "$sched/sched_min_task_util_for_boost_colocation" 25
	write "$sched/sched_is_big_little" 1
	write "$sched/sched_use_walt_task_util" 1
	write "$sched/sched_use_walt_cpu_util" 1
	write "$sched/sched_dynamic_ravg_window_enable" 1
	write "$sched/sched_ravg_hist_size" 5
	write "$sched/sched_pelt_multiplier" 1
	write "$sched/sched_window_stats_policy" 2
	write "$sched/sched_ravg_window_nr_ticks" 1
	write "$sched/sched_time_avg" 1000
	write "$sched/sched_time_avg_ms" 100
	write "$sched/sched_shares_window_ns" 10000000
	write "$sched/sched_shares_window" 10000000
	write "$sched/sched_task_unfilter_period" 100000000
	write "$sched/sched_latency_ns" 4000000
	write "$sched/sched_min_granularity_ns" 1000000
	write "$sched/sched_wakeup_granularity_ns" 750000
	write "$sched/sched_short_burst_ns" 3000000
	write "$sched/sched_short_sleep_ns" 1500000
	write "$sched/sched_select_prev_cpu_us" 1000
	write "$sched/sched_wake_to_idle" 1
	write "$sched/sched_child_runs_first" 1
	write "$sched/sched_autogroup_enabled" 1
	write "$sched/sched_prefer_sync_wakee_to_waker" 1
	write "$sched/sched_sync_hint_enable" 1
	write "$sched/sched_user_hint" 1
	write "$sched/sched_isolation_hint" 1
	write "$sched/sched_deadline_period_max_us" 4194304
	write "$sched/sched_deadline_period_min_us" 100
	write "$sched/sched_rt_period_us" 1000000
	write "$sched/sched_rt_runtime_us" 950000
	write "$sched/sched_rr_timeslice_us" 15000
	write "$sched/sched_rr_timeslice_ms" 15
	write "$sched/sched_migration_cost_ns" 250000
	write "$sched/sched_nr_migrate" 16
	write "$sched/sched_spill_load" 80
	write "$sched/sched_spill_nr_run" 2
	write "$sched/sched_asym_cap_sibling_freq_match_pct" 75
	write "$sched/sched_upmigrate" 75
	write "$sched/sched_downmigrate" 55
	write "$sched/sched_group_upmigrate" 80
	write "$sched/sched_group_downmigrate" 60
	write "$sched/sched_grp_upmigrate" 80
	write "$sched/sched_grp_downmigrate" 60
	write "$sched/sched_walt_init_task_load_pct" 35
	write "$sched/sched_init_task_load" 35
	write "$sched/sched_initial_task_util" 192
	write "$sched/sched_many_wakeup_threshold" 16
	write "$sched/sched_walt_cpu_high_irqload" 25
	write "$sched/sched_big_waker_task_load" 25
	write "$sched/sched_small_wakee_task_load" 15
	write "$sched/sched_restrict_cluster_spill" 1
	write "$sched/sched_force_lb_enable" 1
	write "$sched/sched_prefer_spread" 0
	write "$sched/sched_coloc_busy_hyst_ns" 20000000
	write "$sched/sched_coloc_busy_hysteresis_enable_cpus" "$ALL_CPU_MASK"
	write "$sched/sched_coloc_busy_hyst_max_ms" 20
	write "$sched/sched_enable_thread_grouping" 1
	write "$sched/sched_min_task_util_for_colocation" 25
	write "$sched/sched_little_cluster_coloc_fmin_khz" 0
	write "$sched/sched_walt_rotate_big_tasks" 1
	write "$sched/sched_big_task_rotation" 1
	write "$sched/sched_freq_aggregate" 1
	write "$sched/sched_freq_aggregate_threshold" 0
	write "$sched/sched_freq_dec_notify" 1
	write "$sched/sched_freq_inc_notify" 1
	write "$sched/sched_pred_alert_freq" 0
	write "$sched/sched_cstate_aware" 1
	write "$sched/sched_assist_scenes" 255
	write "$sched/sched_assist_enabled" 1
	write "$sched/sched_assist_ux_uclamp_max_enable" 1
	write "$sched/sched_cfs_bandwidth_slice_us" 1000

	if [ "$K_NUM" -ge 600 ]; then
		write "$sched/sched_min_granularity_ns" 750000
		write "$sched/sched_wakeup_granularity_ns" 500000
		write "$sched/sched_migration_cost_ns" 200000
	fi

	if [ "$K_NUM" -ge 606 ]; then
		write "$sched/base_slice_ns" 1800000
		write "$sched/sched_base_slice_ns" 1800000
		write "$sched/sched_nr_migrate" 12
	fi

	if [ "$K_NUM" -ge 612 ]; then
		write "$sched/sched_proxy_exec" 1
	fi
done

for walt_dir in /proc/sys/walt /sys/module/walt/parameters /sys/kernel/walt; do
	[ -d "$walt_dir" ] || continue
	write "$walt_dir/sched_upmigrate" "75 80"
	write "$walt_dir/sched_downmigrate" "55 60"
	write "$walt_dir/sched_group_upmigrate" 80
	write "$walt_dir/sched_group_downmigrate" 60
	write "$walt_dir/sched_walt_init_task_load_pct" 35
	write "$walt_dir/sched_walt_rotate_big_tasks" 1
	write "$walt_dir/sched_coloc_busy_hyst_ns" 20000000
	write "$walt_dir/sched_coloc_busy_hysteresis_enable_cpus" "$ALL_CPU_MASK"
	write "$walt_dir/sched_min_task_util_for_boost" 40
	write "$walt_dir/sched_min_task_util_for_colocation" 25
	write "$walt_dir/sched_conservative_pl" 1
	write "$walt_dir/sched_pipeline_cpus" "$ALL_CPU_MASK"
	write "$walt_dir/sched_asym_cap_sibling_freq_match_pct" 75
	write "$walt_dir/sched_boost" 0
	write "$walt_dir/sched_wake_to_idle" 1
	if [ "$K_NUM" -ge 600 ]; then
		write "$walt_dir/sched_coloc_busy_hyst_max_ms" 20
		write "$walt_dir/sched_big_task_rotation" 1
	fi
done

for cus_dir in \
	/proc/sys/oplus_scheduler/sched_assist \
	/proc/sys/oplus_scheduler \
	/sys/module/oplus_bsp_task_sched/parameters \
	/sys/module/oplus_bsp_sched_assist/parameters \
	/sys/module/mtk_core_pause/parameters \
	/sys/kernel/ems \
	/sys/kernel/ems/ontime \
	/sys/kernel/ems/frt \
	/sys/kernel/ems/emstune \
	/sys/kernel/hmp; do
	[ -d "$cus_dir" ] || continue
	write "$cus_dir/sched_assist_enabled" 1
	write "$cus_dir/sched_assist_scenes" 255
	write "$cus_dir/sched_assist_ux_uclamp_max_enable" 1
	write "$cus_dir/ux_enable" 1
	write "$cus_dir/up_threshold" 75
	write "$cus_dir/down_threshold" 55
	write "$cus_dir/enabled" 1
done

for sf in /sys/kernel/sched_features /sys/kernel/debug/sched_features
do
	[ -w "$sf" ] || continue
	write "$sf" GENTLE_FAIR_SLEEPERS
	write "$sf" NO_HRTICK
	write "$sf" NO_DOUBLE_TICK
	write "$sf" NO_RT_RUNTIME_SHARE
	write "$sf" NEXT_BUDDY
	write "$sf" NO_LAST_BUDDY
	write "$sf" TTWU_QUEUE
	write "$sf" UTIL_EST
	write "$sf" ARCH_CAPACITY
	write "$sf" ARCH_POWER
	write "$sf" START_DEBIT
	write "$sf" CACHE_HOT_BUDDY
	write "$sf" NO_LB_BIAS
	write "$sf" NONTASK_CAPACITY
	write "$sf" RT_PUSH_IPI
	write "$sf" NO_FORCE_SD_OVERLAP
	write "$sf" NO_LB_MIN
	write "$sf" NO_ATTACH_AGE_LOAD
	write "$sf" NO_SIS_AVG_CPU
	write "$sf" NO_MIN_CAPACITY_CAPPING
	write "$sf" NO_FBT_STRICT_ORDER
	write "$sf" EAS_USE_NEED_IDLE
	write "$sf" ENERGY_AWARE
	write "$sf" SCHED_HMP
	write "$sf" SCHED_MTK_EAS
	write "$sf" NO_TTWU_SERIALIZE

	if [ "$K_NUM" -ge 600 ]; then
		write "$sf" RUN_TO_PARITY
		write "$sf" PLACE_LAG
	fi

	if [ "$K_NUM" -ge 606 ]; then
		write "$sf" EEVDF
		write "$sf" WAKEUP_PREEMPTION
		write "$sf" NO_DELAY_DEQUEUE
		write "$sf" NO_DELAY_ZERO
	else
		write "$sf" WAKEUP_PREEMPTION
	fi

	if [ "$K_NUM" -ge 612 ]; then
		write "$sf" PROXY_EXEC
	fi
done

# Memory
MEM_KB=$(awk '/^MemTotal:/ {print $2}' /proc/meminfo 2>/dev/null)
case "$MEM_KB" in ''|*[!0-9]*) MEM_KB=4194304 ;; esac
[ "$MEM_KB" -lt 1048576 ] && MEM_KB=1048576
[ "$MEM_KB" -gt 134217728 ] && MEM_KB=134217728
RAM_MIB=$(( MEM_KB / 1024 ))

ZRAM_BYTES=0
if [ -r /sys/block/zram0/disksize ]; then
	ZRAM_BYTES=$(cat /sys/block/zram0/disksize 2>/dev/null)
fi
case "$ZRAM_BYTES" in ''|*[!0-9]*) ZRAM_BYTES=0 ;; esac
ZRAM_KB=$(( ZRAM_BYTES / 1024 ))

SWAP_TOTAL_KB=$(awk 'NR>1 {sum+=$3} END {print sum+0}' /proc/swaps 2>/dev/null)
[ "$ZRAM_KB" -eq 0 ] && [ "$SWAP_TOTAL_KB" -gt 0 ] && ZRAM_KB="$SWAP_TOTAL_KB"

if [ "$ZRAM_KB" -le 0 ]; then
	ZRAM_MODE="none"
elif [ "$ZRAM_KB" -lt $(( MEM_KB / 2 )) ]; then
	ZRAM_MODE="under"
elif [ "$ZRAM_KB" -le $(( (MEM_KB * 5) / 4 )) ]; then
	ZRAM_MODE="matched"
else
	ZRAM_MODE="over"
fi

if [ "$RAM_MIB" -le 2048 ]; then
	SWAPPINESS=65
	VFS_CACHE_PRESSURE=95
	MIN_FREE_KB=$(( (MEM_KB * 20) / 1000 ))
	EXTRA_FREE_KB=$(( (MEM_KB * 15) / 1000 ))
	WM_SCALE=110
	DIRTY_BG=5
	DIRTY_MAX=15
elif [ "$RAM_MIB" -le 8192 ]; then
	SWAPPINESS=55
	VFS_CACHE_PRESSURE=80
	MIN_FREE_KB=$(( (MEM_KB * 12) / 1000 ))
	EXTRA_FREE_KB=$(( (MEM_KB * 12) / 1000 ))
	WM_SCALE=75
	DIRTY_BG=5
	DIRTY_MAX=15
elif [ "$RAM_MIB" -le 32768 ]; then
	SWAPPINESS=40
	VFS_CACHE_PRESSURE=70
	MIN_FREE_KB=$(( (MEM_KB * 8) / 1000 ))
	EXTRA_FREE_KB=$(( (MEM_KB * 8) / 1000 ))
	WM_SCALE=50
	DIRTY_BG=4
	DIRTY_MAX=12
else
	SWAPPINESS=25
	VFS_CACHE_PRESSURE=60
	MIN_FREE_KB=$(( (MEM_KB * 5) / 1000 ))
	EXTRA_FREE_KB=$(( (MEM_KB * 5) / 1000 ))
	WM_SCALE=35
	DIRTY_BG=3
	DIRTY_MAX=10
fi

PAGE_CLUSTER=0
case "$ZRAM_MODE" in
	none)
		SWAPPINESS=10
		VFS_CACHE_PRESSURE=$(( VFS_CACHE_PRESSURE + 10 ))
		;;
	under)
		SWAPPINESS=$(( SWAPPINESS + 10 ))
		;;
	matched)
		;;
	over)
		SWAPPINESS=$(( SWAPPINESS - 15 ))
		DIRTY_MAX=$(( DIRTY_MAX - 2 ))
		;;
esac

[ "$SWAPPINESS" -lt 1 ] && SWAPPINESS=1
[ "$SWAPPINESS" -gt 100 ] && SWAPPINESS=100
[ "$DIRTY_MAX" -lt 6 ] && DIRTY_MAX=6

MIN_CAP_KB=$(( MEM_KB / 32 ))
[ "$MIN_CAP_KB" -lt 16384 ] && MIN_CAP_KB=16384
[ "$MIN_CAP_KB" -gt 1048576 ] && MIN_CAP_KB=1048576

[ "$MIN_FREE_KB" -lt 8192 ] && MIN_FREE_KB=8192
[ "$MIN_FREE_KB" -gt "$MIN_CAP_KB" ] && MIN_FREE_KB="$MIN_CAP_KB"

EXTRA_CAP_KB=$(( MEM_KB / 24 ))
[ "$EXTRA_CAP_KB" -lt 16384 ] && EXTRA_CAP_KB=16384
[ "$EXTRA_CAP_KB" -gt 1572864 ] && EXTRA_CAP_KB=1572864

[ "$EXTRA_FREE_KB" -lt 8192 ] && EXTRA_FREE_KB=8192
[ "$EXTRA_FREE_KB" -gt "$EXTRA_CAP_KB" ] && EXTRA_FREE_KB="$EXTRA_CAP_KB"

USER_RESERVE_KB=$(( MIN_FREE_KB / 2 ))
ADMIN_RESERVE_KB=$(( MIN_FREE_KB / 4 ))
OVERCOMMIT_FREE_KB=$(( MIN_FREE_KB * 2 ))
[ "$USER_RESERVE_KB" -lt 4096 ] && USER_RESERVE_KB=4096
[ "$ADMIN_RESERVE_KB" -lt 2048 ] && ADMIN_RESERVE_KB=2048
[ "$OVERCOMMIT_FREE_KB" -lt 16384 ] && OVERCOMMIT_FREE_KB=16384

write /proc/sys/vm/stat_interval 5
write /proc/sys/vm/overcommit_memory 0
write /proc/sys/vm/page-cluster "$PAGE_CLUSTER"
write /proc/sys/vm/dirty_background_ratio "$DIRTY_BG"
write /proc/sys/vm/dirty_ratio "$DIRTY_MAX"
write /proc/sys/vm/watermark_scale_factor "$WM_SCALE"
write /proc/sys/vm/watermark_boost_factor 0
write /proc/sys/vm/overcommit_ratio 80
write /proc/sys/vm/vfs_cache_pressure "$VFS_CACHE_PRESSURE"
write /proc/sys/vm/swappiness "$SWAPPINESS"
write /proc/sys/vm/min_free_kbytes "$MIN_FREE_KB"
write /proc/sys/vm/extra_free_kbytes "$EXTRA_FREE_KB"
write /proc/sys/vm/user_reserve_kbytes "$USER_RESERVE_KB"
write /proc/sys/vm/admin_reserve_kbytes "$ADMIN_RESERVE_KB"
write /proc/sys/vm/overcommit_free_kbytes "$OVERCOMMIT_FREE_KB"
write /proc/sys/vm/dirty_expire_centisecs 1500
write /proc/sys/vm/dirty_writeback_centisecs 500
write /proc/sys/vm/compaction_proactiveness 0
write /proc/sys/vm/extfrag_threshold 500
write /proc/sys/vm/laptop_mode 0
write /proc/sys/vm/oom_kill_allocating_task 0
write /proc/sys/vm/max_map_count 262144
write /sys/kernel/mm/transparent_hugepage/defrag "defer+madvise"
write /sys/kernel/mm/lru_gen/enabled y
write /sys/kernel/mm/lru_gen/min_ttl_ms 1000

K_MAJOR=$(uname -r 2>/dev/null | awk -F. '{print $1}')
K_MINOR=$(uname -r 2>/dev/null | awk -F. '{print $2}')
case "$K_MAJOR" in ''|*[!0-9]*) K_MAJOR=0 ;; esac
case "$K_MINOR" in ''|*[!0-9]*) K_MINOR=0 ;; esac
K_NUM=$(( K_MAJOR * 100 + K_MINOR ))

if [ "$K_NUM" -gt 0 ] && [ "$K_NUM" -lt 414 ] && [ -e /sys/module/lowmemorykiller/parameters/minfree ]; then
	LMK_BASE_PAGES=$(( MEM_KB / 512 ))
	[ "$LMK_BASE_PAGES" -lt 1024 ] && LMK_BASE_PAGES=1024
	[ "$LMK_BASE_PAGES" -gt 16384 ] && LMK_BASE_PAGES=16384
	LMK_S0=$(( LMK_BASE_PAGES * 2 ))
	LMK_S1=$(( (LMK_BASE_PAGES * 5) / 2 ))
	LMK_S2=$(( LMK_BASE_PAGES * 3 ))
	LMK_S3=$(( (LMK_BASE_PAGES * 7) / 2 ))
	LMK_S4=$(( LMK_BASE_PAGES * 6 ))
	LMK_S5=$(( (LMK_BASE_PAGES * 35) / 4 ))
	MAX_LMK_PAGES=$(( MEM_KB / 24 ))
	[ "$MAX_LMK_PAGES" -lt 3072 ] && MAX_LMK_PAGES=3072
	[ "$LMK_S5" -gt "$MAX_LMK_PAGES" ] && LMK_S5="$MAX_LMK_PAGES"
	write /sys/module/lowmemorykiller/parameters/minfree "${LMK_S0},${LMK_S1},${LMK_S2},${LMK_S3},${LMK_S4},${LMK_S5}"
	write /sys/module/lowmemorykiller/parameters/oom_reaper 1
	write /sys/module/lowmemorykiller/parameters/lmk_fast_run 1
	write /sys/module/lowmemorykiller/parameters/enable_adaptive_lmk 0
else
	write /sys/module/lowmemorykiller/parameters/oom_reaper 1
	write /sys/module/lowmemorykiller/parameters/lmk_fast_run 0
	write /sys/module/lowmemorykiller/parameters/enable_adaptive_lmk 0
fi

write /sys/module/process_reclaim/parameters/enable_process_reclaim 0

# CPU/GPU/IO
for dev_dir in /sys/block/*; do
	dev=$(basename "$dev_dir")
	case "$dev" in
		loop*|dm-*|zram*|ram*|sr*|md*) continue ;;
	esac
	queue="$dev_dir/queue"
	[ -d "$queue" ] || continue
	if [ -r "$queue/rotational" ]; then
		is_rotational=$(cat "$queue/rotational" 2>/dev/null)
	else
		is_rotational=0
	fi
	write "$queue/add_random" 0
	write "$queue/iostats" 0
	write "$queue/rq_affinity" 2
	write "$queue/wbt_lat_usec" 0
	if [ "$is_rotational" -eq 1 ]; then
		write "$queue/rotational" 1
		write "$queue/nomerges" 2
		write "$queue/nr_requests" 128
		write "$queue/read_ahead_kb" 512
		write "$queue/max_sectors_kb" 128
		write "$queue/max_sectors_kb" 256
		write "$queue/max_sectors_kb" 512
		write "$queue/max_sectors_kb" 1024
	else
		write "$queue/rotational" 0
		write "$queue/nomerges" 0
		write "$queue/nr_requests" 4
		write "$queue/read_ahead_kb" 4
		write "$queue/max_sectors_kb" 128
		write "$queue/max_sectors_kb" 256
		write "$queue/max_sectors_kb" 512
		write "$queue/max_sectors_kb" 1024
	fi
	iosched="$queue/iosched"
	[ -d "$iosched" ] || continue
	write "$iosched/strict_guarantees" 0
	write "$iosched/cpq_log" 0
	write "$iosched/slice_idle" 0
	write "$iosched/group_idle" 0
	write "$iosched/slice_idle_us" 0
	write "$iosched/group_idle_us" 0
	write "$iosched/front_merges" 1
	write "$iosched/back_seek_penalty" 0
	write "$iosched/low_latency" 1
	write "$iosched/slice_async_rq" 2
	write "$iosched/writes_starved" 2
	write "$iosched/fore_timeout" 5
	write "$iosched/back_timeout" 10
	write "$iosched/timeout_sync" 10
	write "$iosched/slice_async" 10
	write "$iosched/slice_sync" 10
	write "$iosched/async_depth" 24
	write "$iosched/io_threshold" 16
	write "$iosched/quantum" 16
	write "$iosched/fifo_batch" 16
	write "$iosched/fifo_expire_async" 25
	write "$iosched/read_expire" 25
	write "$iosched/max_budget" 32
	write "$iosched/fifo_expire_sync" 30
	write "$iosched/target_latency" 40
	write "$iosched/write_expire" 80
	write "$iosched/aging_expire" 3000
	write "$iosched/slice_async_us" 4000
	write "$iosched/prio_aging_expire" 5000
	write "$iosched/slice_sync_us" 8000
	write "$iosched/target_latency_us" 30000
	write "$iosched/read_lat_nsec" 500000
	write "$iosched/write_lat_nsec" 1000000
	write "$iosched/back_seek_max" 1048576
done

write /sys/kernel/gpu/boost 1
write /sys/kernel/gpu/gpu_max_clock 0
write /proc/mali/always_on 0
write /proc/mali/dvfs_enable 1
write /sys/class/kgsl/kgsl-3d0/force_bus_on 0
write /sys/class/kgsl/kgsl-3d0/force_clk_on 0
write /sys/class/kgsl/kgsl-3d0/force_rail_on 0
write /sys/class/kgsl/kgsl-3d0/force_no_nap 0
write /sys/class/kgsl/kgsl-3d0/devfreq/adrenoboost 1
write /sys/kernel/debug/sde_rotator0/clk_always_on 0
write /sys/module/mali/parameters/mali_touch_boost_level 1
write /sys/class/simple_gpu_algorithm/parameters/simple_gpu_active 1
write /sys/class/kgsl/kgsl-3d0/devfreq/gpufreq/mali_ondemand/vsync 1
write /sys/module/adreno_idler/parameters/adreno_idler_idlewait 20
write /sys/class/kgsl/kgsl-3d0/devfreq/gpufreq/mali_ondemand/vsync_downdifferential 50
write /sys/class/kgsl/kgsl-3d0/devfreq/gpufreq/mali_ondemand/no_vsync_upthreshold 25
write /sys/class/kgsl/kgsl-3d0/devfreq/gpufreq/mali_ondemand/vsync_upthreshold 25
write /sys/class/kgsl/kgsl-3d0/devfreq/gpufreq/mali_ondemand/no_vsync_downdifferential 50
write /sys/module/adreno_idler/parameters/adreno_idler_downdifferential 35
write /sys/module/adreno_idler/parameters/adreno_idler_idleworkload 10000
write /sys/class/simple_gpu_algorithm/parameters/simple_ramp_threshold 3500
write /sys/class/kgsl/kgsl-3d0/idle_timer 80
write /sys/class/kgsl/kgsl-3d0/tmu 1
write /sys/class/kgsl/kgsl-3d0/popp 1
write /sys/class/kgsl/kgsl-3d0/pwrnap 1
write /sys/class/kgsl/kgsl-3d0/bus_split 1
write /sys/class/kgsl/kgsl-3d0/throttling 1
write /proc/mali/throttling 1
write /sys/class/simple_gpu_algorithm/parameters/simple_laziness 2
write /sys/module/adreno_idler/parameters/adreno_idler_active Y

for pwrlevel in /sys/class/kgsl/kgsl-3d0/min_pwrlevel /sys/class/kgsl/kgsl-3d0/default_pwrlevel
do
    write "$pwrlevel" 1
    write "$pwrlevel" 2
    write "$pwrlevel" 3
    write "$pwrlevel" 4
    write "$pwrlevel" 5
    write "$pwrlevel" 6
    write "$pwrlevel" 7
    write "$pwrlevel" 8
    write "$pwrlevel" 9
    write "$pwrlevel" 10
    write "$pwrlevel" 11
    write "$pwrlevel" 12
    write "$pwrlevel" 13
    write "$pwrlevel" 14
    write "$pwrlevel" 15
    write "$pwrlevel" 16
    write "$pwrlevel" 17
    write "$pwrlevel" 18
    write "$pwrlevel" 19
    write "$pwrlevel" 20
    write "$pwrlevel" 21
    write "$pwrlevel" 22
    write "$pwrlevel" 23
    write "$pwrlevel" 24
    write "$pwrlevel" 25
    write "$pwrlevel" 26
    write "$pwrlevel" 27
    write "$pwrlevel" 28
    write "$pwrlevel" 29
    write "$pwrlevel" 30
done

write /sys/module/cpu_boost/parameters/input_boost_ms 40
write /sys/module/cpu_boost/parameters/sched_boost_on_input 1
write /sys/module/cpu_boost/parameters/dynamic_stune_boost 10

for input_boost_freq in /sys/module/cpu_boost/parameters/input_boost_freq*
do
	write "$input_boost_freq" 1200000
done

for core_ctl in /sys/*/system/cpu/*/core_ctl/
do
	write "$core_ctl/max_cpus" 1
	write "$core_ctl/max_cpus" 2
	write "$core_ctl/max_cpus" 3
	write "$core_ctl/max_cpus" 4
	write "$core_ctl/min_cpus" 1
	write "$core_ctl/min_cpus" 2
	write "$core_ctl/min_cpus" 3
	write "$core_ctl/min_cpus" 4
	write "$core_ctl/task_thres" 1
	write "$core_ctl/task_thres" 2
	write "$core_ctl/task_thres" 3
	write "$core_ctl/task_thres" 4
	write "$core_ctl/busy_up_thres" 75
	write "$core_ctl/busy_down_thres" 35
done

get_cpu_range() {
	local range=""
	for node in /sys/devices/system/cpu/present \
				/sys/devices/system/cpu/possible \
				/sys/devices/system/cpu/online; do
		if [ -r "$node" ]; then
			range=$(cat "$node" 2>/dev/null)
			range=$(printf '%s' "$range" | tr -d '[:space:]')
			[ -n "$range" ] && { printf '%s\n' "$range"; return 0; }
		fi
	done
	if command -v nproc >/dev/null 2>&1; then
		count=$(nproc 2>/dev/null)
	else
		count=$(grep -c '^processor' /proc/cpuinfo 2>/dev/null)
	fi
	case "$count" in
		''|*[!0-9]*) return 1 ;;
		0) return 1 ;;
		1) printf '0\n' ;;
		*) printf '0-%d\n' "$((count - 1))" ;;
	esac
}

CPU_RANGE=$(get_cpu_range) || exit 1
if [ -r /dev/cpuset/cpus ]; then
	ROOT_CPUS=$(tr -d '[:space:]' < /dev/cpuset/cpus 2>/dev/null)
	[ -n "$ROOT_CPUS" ] && CPU_RANGE="$ROOT_CPUS"
fi

write_uclamp_group() {
	local base="$1"
	local umin="$2"
	local umax="$3"
	local lat="$4"
	[ -d "$base" ] || return 0
	write "$base/cpu.uclamp.min" "$umin"
	write "$base/cpu.uclamp.max" "$umax"
	write "$base/cpu.uclamp.latency_sensitive" "$lat"
	write "$base/uclamp.min" "$umin"
	write "$base/uclamp.max" "$umax"
	write "$base/uclamp.latency_sensitive" "$lat"
}

write_stune_group() {
	local base="$1"
	local boost="$2"
	local prefer_idle="$3"
	local colocate="$4"
	[ -d "$base" ] || return 0

	write "$base/schedtune.boost" "$boost"
	write "$base/schedtune.prefer_idle" "$prefer_idle"
	write "$base/schedtune.colocate" "$colocate"
}

get_cpuctl_root() {
	for d in /dev/cpuctl /sys/fs/cgroup/cpuctl /sys/fs/cgroup; do
		if [ -d "$d/top-app" ] || [ -d "$d/foreground" ]; then
			printf '%s\n' "$d"
			return 0
		fi
	done
	return 1
}

write_cpuctl_uclamp() {
	local root
	root="$(get_cpuctl_root)" || return 0
	write_uclamp_group "$root/top-app"           "10" "100" "1"
	write_uclamp_group "$root/foreground"        "5"  "90"  "1"
	write_uclamp_group "$root/rt"                "20" "100" "1"
	write_uclamp_group "$root/display"           "15" "100" "1"
	write_uclamp_group "$root/audio-app"         "10" "90"  "1"
	write_uclamp_group "$root/background"        "0"  "40"  "0"
	write_uclamp_group "$root/system-background" "0"  "55"  "0"
	write_uclamp_group "$root/nnapi-hal"         "10" "100" "1"
	write_uclamp_group "$root/camera-daemon"     "15" "100" "1"
	write_uclamp_group "$root/dex2oat"           "0"  "75"  "0"
}

write_stune_legacy() {
	local root="/dev/stune"
	[ -d "$root" ] || return 0
	write_stune_group "$root/top-app"           "15" "1" "1"
	write_stune_group "$root/foreground"        "5"  "1" "0"
	write_stune_group "$root/rt"                "25" "1" "1"
	write_stune_group "$root/background"        "0"  "0" "0"
	write_stune_group "$root/system-background" "0"  "0" "0"
}

write_cpuctl_uclamp
write_stune_legacy

write /proc/sys/kernel/sched_util_clamp_min 128
write /proc/sys/kernel/sched_util_clamp_max 1024
write /proc/sys/kernel/sched_util_clamp_min_rt_default 128

for governor in /sys/*/system/cpu/*/cpufreq/* /sys/*/system/cpu/cpufreq/* /sys/*/system/cpu/cpufreq/policy*/*
do
	write "$governor/boost" 1
	write "$governor/pl" 1
	write "$governor/hispeed_freq" 0
	write "$governor/freq_step" 15
	write "$governor/fastlane" 1
	write "$governor/fast_ramp_down" 1
	write "$governor/enforced_mode" 0
	write "$governor/powersave_bias" 0
	write "$governor/max_freq_hysteresis" 0
	write "$governor/align_freq" 1
	write "$governor/latency_weight" 1000
	write "$governor/rtg_boost_freq" 0
	write "$governor/silver_rtg_boost_freq" 0
	write "$governor/gold_rtg_boost_freq" 0
	write "$governor/prime_rtg_boost_freq" 0
	write "$governor/exp_util" 1
	write "$governor/use_pelt" 1
	write "$governor/adaptive_low_freq" 0
	write "$governor/adaptive_high_freq" 0
	write "$governor/target_load_1" 65
	write "$governor/target_load_2" 80
	write "$governor/bit_shift1" 4
	write "$governor/bit_shift1_2" 5
	write "$governor/bit_shift2" 6
	write "$governor/freq_limit" 0
	write "$governor/slack_timer" 10000
	write "$governor/predl" 1
	write "$governor/predictive_load" 1
	write "$governor/input_boost" 1
	write "$governor/input_boost_ms" 40
	write "$governor/boost_ms" 60
	write "$governor/use_sched_load" 1
	write "$governor/use_migration_notif" 1
	write "$governor/enable_prediction" 1
	write "$governor/align_windows" 1
	write "$governor/ignore_nice_load" 0
	write "$governor/sched_upmigrate_min_nice" 0
	write "$governor/sched_freq_inc_notify" 100000
	write "$governor/sched_freq_dec_notify" 500000
	write "$governor/freq_inc_notify" 100000
	write "$governor/freq_dec_notify" 500000
	write "$governor/two_phase_freq" 0
	write "$governor/screen_off_maxfreq" 0
	write "$governor/xp_enable" 0
	write "$governor/strict_tier" 1
	write "$governor/io_is_busy" 0
	write "$governor/iowait_boost_enable" 1
	write "$governor/timer_slack" 10000
	write "$governor/up_threshold" 75
	write "$governor/down_differential" 20
	write "$governor/go_hispeed_load" 80
	write "$governor/hispeed_load" 80
	write "$governor/target_loads" "65 1200000:75 1600000:85 1800000:90"
	write "$governor/target_load_shift" 5
	write "$governor/target_load_thresh" 75
	write "$governor/up_threshold_any_cpu_load" 75
	write "$governor/up_threshold_multi_core" 80
	write "$governor/down_threshold_multi_core" 55
	write "$governor/single_enter_load" 65
	write "$governor/single_exit_load" 90
	write "$governor/multi_enter_load" 75
	write "$governor/multi_exit_load" 95
	write "$governor/timer_rate" 10000
	write "$governor/sampling_rate" 10000
	write "$governor/sampling_rate_min" 10000
	write "$governor/sampling_down_factor" 1
	write "$governor/min_sample_time" 20000
	write "$governor/up_rate_limit_us" 500
	write "$governor/down_rate_limit_us" 10000
	write "$governor/downrate_limit_us" 10000
	write "$governor/rate_limit_us" 500
	write "$governor/up_throttle_nsec" 500000
	write "$governor/down_throttle_nsec" 10000000
	write "$governor/above_hispeed_delay" "20000 1200000:40000 1800000:80000"
	write "$governor/single_enter_time" 2000
	write "$governor/single_exit_time" 25000
	write "$governor/multi_enter_time" 3000
	write "$governor/multi_exit_time" 25000
done

# CPU/GPU/IO
for dev_dir in /sys/block/*; do
	dev=$(basename "$dev_dir")
	case "$dev" in
		loop*|dm-*|zram*|ram*|sr*|md*) continue ;;
	esac
	queue="$dev_dir/queue"
	[ -d "$queue" ] || continue
	if [ -r "$queue/rotational" ]; then
		is_rotational=$(cat "$queue/rotational" 2>/dev/null)
	else
		is_rotational=0
	fi
	write "$queue/add_random" 0
	write "$queue/iostats" 0
	write "$queue/rq_affinity" 2
	write "$queue/wbt_lat_usec" 0
	if [ "$is_rotational" -eq 1 ]; then
		write "$queue/rotational" 1
		write "$queue/nomerges" 2
		write "$queue/nr_requests" 128
		write "$queue/read_ahead_kb" 512
		write "$queue/max_sectors_kb" 128
		write "$queue/max_sectors_kb" 256
		write "$queue/max_sectors_kb" 512
		write "$queue/max_sectors_kb" 1024
	else
		write "$queue/rotational" 0
		write "$queue/nomerges" 0
		write "$queue/nr_requests" 4
		write "$queue/read_ahead_kb" 4
		write "$queue/max_sectors_kb" 128
		write "$queue/max_sectors_kb" 256
		write "$queue/max_sectors_kb" 512
		write "$queue/max_sectors_kb" 1024
	fi
	iosched="$queue/iosched"
	[ -d "$iosched" ] || continue
	write "$iosched/strict_guarantees" 0
	write "$iosched/cpq_log" 0
	write "$iosched/slice_idle" 0
	write "$iosched/group_idle" 0
	write "$iosched/slice_idle_us" 0
	write "$iosched/group_idle_us" 0
	write "$iosched/front_merges" 1
	write "$iosched/back_seek_penalty" 0
	write "$iosched/low_latency" 1
	write "$iosched/slice_async_rq" 2
	write "$iosched/writes_starved" 2
	write "$iosched/fore_timeout" 5
	write "$iosched/back_timeout" 10
	write "$iosched/timeout_sync" 10
	write "$iosched/slice_async" 10
	write "$iosched/slice_sync" 10
	write "$iosched/async_depth" 24
	write "$iosched/io_threshold" 16
	write "$iosched/quantum" 16
	write "$iosched/fifo_batch" 16
	write "$iosched/fifo_expire_async" 25
	write "$iosched/read_expire" 25
	write "$iosched/max_budget" 32
	write "$iosched/fifo_expire_sync" 30
	write "$iosched/target_latency" 40
	write "$iosched/write_expire" 80
	write "$iosched/aging_expire" 3000
	write "$iosched/slice_async_us" 4000
	write "$iosched/prio_aging_expire" 5000
	write "$iosched/slice_sync_us" 8000
	write "$iosched/target_latency_us" 30000
	write "$iosched/read_lat_nsec" 500000
	write "$iosched/write_lat_nsec" 1000000
	write "$iosched/back_seek_max" 1048576
done

write /sys/kernel/gpu/boost 1
write /sys/kernel/gpu/gpu_max_clock 0
write /proc/mali/always_on 0
write /proc/mali/dvfs_enable 1
write /sys/class/kgsl/kgsl-3d0/force_bus_on 0
write /sys/class/kgsl/kgsl-3d0/force_clk_on 0
write /sys/class/kgsl/kgsl-3d0/force_rail_on 0
write /sys/class/kgsl/kgsl-3d0/force_no_nap 0
write /sys/class/kgsl/kgsl-3d0/devfreq/adrenoboost 1
write /sys/kernel/debug/sde_rotator0/clk_always_on 0
write /sys/module/mali/parameters/mali_touch_boost_level 1
write /sys/class/simple_gpu_algorithm/parameters/simple_gpu_active 1
write /sys/class/kgsl/kgsl-3d0/devfreq/gpufreq/mali_ondemand/vsync 1
write /sys/module/adreno_idler/parameters/adreno_idler_idlewait 20
write /sys/class/kgsl/kgsl-3d0/devfreq/gpufreq/mali_ondemand/vsync_downdifferential 50
write /sys/class/kgsl/kgsl-3d0/devfreq/gpufreq/mali_ondemand/no_vsync_upthreshold 25
write /sys/class/kgsl/kgsl-3d0/devfreq/gpufreq/mali_ondemand/vsync_upthreshold 25
write /sys/class/kgsl/kgsl-3d0/devfreq/gpufreq/mali_ondemand/no_vsync_downdifferential 50
write /sys/module/adreno_idler/parameters/adreno_idler_downdifferential 35
write /sys/module/adreno_idler/parameters/adreno_idler_idleworkload 10000
write /sys/class/simple_gpu_algorithm/parameters/simple_ramp_threshold 3500
write /sys/class/kgsl/kgsl-3d0/idle_timer 80
write /sys/class/kgsl/kgsl-3d0/tmu 1
write /sys/class/kgsl/kgsl-3d0/popp 1
write /sys/class/kgsl/kgsl-3d0/pwrnap 1
write /sys/class/kgsl/kgsl-3d0/bus_split 1
write /sys/class/kgsl/kgsl-3d0/throttling 1
write /proc/mali/throttling 1
write /sys/class/simple_gpu_algorithm/parameters/simple_laziness 2
write /sys/module/adreno_idler/parameters/adreno_idler_active Y

for pwrlevel in /sys/class/kgsl/kgsl-3d0/min_pwrlevel /sys/class/kgsl/kgsl-3d0/default_pwrlevel
do
    write "$pwrlevel" 1
    write "$pwrlevel" 2
    write "$pwrlevel" 3
    write "$pwrlevel" 4
    write "$pwrlevel" 5
    write "$pwrlevel" 6
    write "$pwrlevel" 7
    write "$pwrlevel" 8
    write "$pwrlevel" 9
    write "$pwrlevel" 10
    write "$pwrlevel" 11
    write "$pwrlevel" 12
    write "$pwrlevel" 13
    write "$pwrlevel" 14
    write "$pwrlevel" 15
    write "$pwrlevel" 16
    write "$pwrlevel" 17
    write "$pwrlevel" 18
    write "$pwrlevel" 19
    write "$pwrlevel" 20
    write "$pwrlevel" 21
    write "$pwrlevel" 22
    write "$pwrlevel" 23
    write "$pwrlevel" 24
    write "$pwrlevel" 25
    write "$pwrlevel" 26
    write "$pwrlevel" 27
    write "$pwrlevel" 28
    write "$pwrlevel" 29
    write "$pwrlevel" 30
done

write /sys/module/cpu_boost/parameters/input_boost_ms 40
write /sys/module/cpu_boost/parameters/sched_boost_on_input 1
write /sys/module/cpu_boost/parameters/dynamic_stune_boost 10

for input_boost_freq in /sys/module/cpu_boost/parameters/input_boost_freq*
do
	write "$input_boost_freq" 1200000
done

for core_ctl in /sys/*/system/cpu/*/core_ctl/
do
	write "$core_ctl/max_cpus" 1
	write "$core_ctl/max_cpus" 2
	write "$core_ctl/max_cpus" 3
	write "$core_ctl/max_cpus" 4
	write "$core_ctl/min_cpus" 1
	write "$core_ctl/min_cpus" 2
	write "$core_ctl/min_cpus" 3
	write "$core_ctl/min_cpus" 4
	write "$core_ctl/task_thres" 1
	write "$core_ctl/task_thres" 2
	write "$core_ctl/task_thres" 3
	write "$core_ctl/task_thres" 4
	write "$core_ctl/busy_up_thres" 75
	write "$core_ctl/busy_down_thres" 35
done

get_cpu_range() {
	local range=""
	for node in /sys/devices/system/cpu/present \
				/sys/devices/system/cpu/possible \
				/sys/devices/system/cpu/online; do
		if [ -r "$node" ]; then
			range=$(cat "$node" 2>/dev/null)
			range=$(printf '%s' "$range" | tr -d '[:space:]')
			[ -n "$range" ] && { printf '%s\n' "$range"; return 0; }
		fi
	done
	if command -v nproc >/dev/null 2>&1; then
		count=$(nproc 2>/dev/null)
	else
		count=$(grep -c '^processor' /proc/cpuinfo 2>/dev/null)
	fi
	case "$count" in
		''|*[!0-9]*) return 1 ;;
		0) return 1 ;;
		1) printf '0\n' ;;
		*) printf '0-%d\n' "$((count - 1))" ;;
	esac
}

CPU_RANGE=$(get_cpu_range) || exit 1
if [ -r /dev/cpuset/cpus ]; then
	ROOT_CPUS=$(tr -d '[:space:]' < /dev/cpuset/cpus 2>/dev/null)
	[ -n "$ROOT_CPUS" ] && CPU_RANGE="$ROOT_CPUS"
fi

write_uclamp_group() {
	local base="$1"
	local umin="$2"
	local umax="$3"
	local lat="$4"
	[ -d "$base" ] || return 0
	write "$base/cpu.uclamp.min" "$umin"
	write "$base/cpu.uclamp.max" "$umax"
	write "$base/cpu.uclamp.latency_sensitive" "$lat"
	write "$base/uclamp.min" "$umin"
	write "$base/uclamp.max" "$umax"
	write "$base/uclamp.latency_sensitive" "$lat"
}

write_stune_group() {
	local base="$1"
	local boost="$2"
	local prefer_idle="$3"
	local colocate="$4"
	[ -d "$base" ] || return 0

	write "$base/schedtune.boost" "$boost"
	write "$base/schedtune.prefer_idle" "$prefer_idle"
	write "$base/schedtune.colocate" "$colocate"
}

get_cpuctl_root() {
	for d in /dev/cpuctl /sys/fs/cgroup/cpuctl /sys/fs/cgroup; do
		if [ -d "$d/top-app" ] || [ -d "$d/foreground" ]; then
			printf '%s\n' "$d"
			return 0
		fi
	done
	return 1
}

write_cpuctl_uclamp() {
	local root
	root="$(get_cpuctl_root)" || return 0
	write_uclamp_group "$root/top-app"           "10" "100" "1"
	write_uclamp_group "$root/foreground"        "5"  "90"  "1"
	write_uclamp_group "$root/rt"                "20" "100" "1"
	write_uclamp_group "$root/display"           "15" "100" "1"
	write_uclamp_group "$root/audio-app"         "10" "90"  "1"
	write_uclamp_group "$root/background"        "0"  "40"  "0"
	write_uclamp_group "$root/system-background" "0"  "55"  "0"
	write_uclamp_group "$root/nnapi-hal"         "10" "100" "1"
	write_uclamp_group "$root/camera-daemon"     "15" "100" "1"
	write_uclamp_group "$root/dex2oat"           "0"  "75"  "0"
}

write_stune_legacy() {
	local root="/dev/stune"
	[ -d "$root" ] || return 0
	write_stune_group "$root/top-app"           "15" "1" "1"
	write_stune_group "$root/foreground"        "5"  "1" "0"
	write_stune_group "$root/rt"                "25" "1" "1"
	write_stune_group "$root/background"        "0"  "0" "0"
	write_stune_group "$root/system-background" "0"  "0" "0"
}

write_cpuctl_uclamp
write_stune_legacy

write /proc/sys/kernel/sched_util_clamp_min 128
write /proc/sys/kernel/sched_util_clamp_max 1024
write /proc/sys/kernel/sched_util_clamp_min_rt_default 128

for governor in /sys/*/system/cpu/*/cpufreq/* /sys/*/system/cpu/cpufreq/* /sys/*/system/cpu/cpufreq/policy*/*
do
	write "$governor/boost" 1
	write "$governor/pl" 1
	write "$governor/hispeed_freq" 0
	write "$governor/freq_step" 15
	write "$governor/fastlane" 1
	write "$governor/fast_ramp_down" 1
	write "$governor/enforced_mode" 0
	write "$governor/powersave_bias" 0
	write "$governor/max_freq_hysteresis" 0
	write "$governor/align_freq" 1
	write "$governor/latency_weight" 1000
	write "$governor/rtg_boost_freq" 0
	write "$governor/silver_rtg_boost_freq" 0
	write "$governor/gold_rtg_boost_freq" 0
	write "$governor/prime_rtg_boost_freq" 0
	write "$governor/exp_util" 1
	write "$governor/use_pelt" 1
	write "$governor/adaptive_low_freq" 0
	write "$governor/adaptive_high_freq" 0
	write "$governor/target_load_1" 65
	write "$governor/target_load_2" 80
	write "$governor/bit_shift1" 4
	write "$governor/bit_shift1_2" 5
	write "$governor/bit_shift2" 6
	write "$governor/freq_limit" 0
	write "$governor/slack_timer" 10000
	write "$governor/predl" 1
	write "$governor/predictive_load" 1
	write "$governor/input_boost" 1
	write "$governor/input_boost_ms" 40
	write "$governor/boost_ms" 60
	write "$governor/use_sched_load" 1
	write "$governor/use_migration_notif" 1
	write "$governor/enable_prediction" 1
	write "$governor/align_windows" 1
	write "$governor/ignore_nice_load" 0
	write "$governor/sched_upmigrate_min_nice" 0
	write "$governor/sched_freq_inc_notify" 100000
	write "$governor/sched_freq_dec_notify" 500000
	write "$governor/freq_inc_notify" 100000
	write "$governor/freq_dec_notify" 500000
	write "$governor/two_phase_freq" 0
	write "$governor/screen_off_maxfreq" 0
	write "$governor/xp_enable" 0
	write "$governor/strict_tier" 1
	write "$governor/io_is_busy" 0
	write "$governor/iowait_boost_enable" 1
	write "$governor/timer_slack" 10000
	write "$governor/up_threshold" 75
	write "$governor/down_differential" 20
	write "$governor/go_hispeed_load" 80
	write "$governor/hispeed_load" 80
	write "$governor/target_loads" "65 1200000:75 1600000:85 1800000:90"
	write "$governor/target_load_shift" 5
	write "$governor/target_load_thresh" 75
	write "$governor/up_threshold_any_cpu_load" 75
	write "$governor/up_threshold_multi_core" 80
	write "$governor/down_threshold_multi_core" 55
	write "$governor/single_enter_load" 65
	write "$governor/single_exit_load" 90
	write "$governor/multi_enter_load" 75
	write "$governor/multi_exit_load" 95
	write "$governor/timer_rate" 10000
	write "$governor/sampling_rate" 10000
	write "$governor/sampling_rate_min" 10000
	write "$governor/sampling_down_factor" 1
	write "$governor/min_sample_time" 20000
	write "$governor/up_rate_limit_us" 500
	write "$governor/down_rate_limit_us" 10000
	write "$governor/downrate_limit_us" 10000
	write "$governor/rate_limit_us" 500
	write "$governor/up_throttle_nsec" 500000
	write "$governor/down_throttle_nsec" 10000000
	write "$governor/above_hispeed_delay" "20000 1200000:40000 1800000:80000"
	write "$governor/single_enter_time" 2000
	write "$governor/single_exit_time" 25000
	write "$governor/multi_enter_time" 3000
	write "$governor/multi_exit_time" 25000
done