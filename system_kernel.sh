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
write /sys/module/rcutree/parameters/kthread_prio 60
write /sys/kernel/printk_devkmsg off
write /proc/sys/kernel/printk "3 4 1 3"
write /proc/sys/kernel/printk_ratelimit 2
write /proc/sys/kernel/printk_ratelimit_burst 5
write /sys/kernel/random/read_wakeup_threshold 64
write /sys/kernel/random/write_wakeup_threshold 128
write /proc/sys/fs/leases-enable 1
write /proc/sys/fs/lease-break-time 1
write /proc/sys/fs/dir-notify-enable 1
write /proc/sys/fs/aio-max-nr 1048576
write /proc/sys/fs/inotify/max_user_watches 524288
write /proc/sys/fs/inotify/max_queued_events 65536
write /proc/sys/fs/file-max 2097152
write /proc/sys/dev/tty/ldisc_autoload 0
write /sys/module/pm2/parameters/idle_sleep_mode N
write /sys/module/exynos_acme/parameters/enable_suspend_freqs N
write /sys/module/lpm_levels/parameters/secapp_sleep_disabled Y
write /sys/module/lpm_levels/parameters/system_sleep_disabled Y
write /sys/module/lpm_levels/parameters/cpu_sleep_disabled Y
write /sys/module/lpm_levels/parameters/sleep_disabled Y
write /sys/module/qcom_lpm/parameters/sleep_disabled Y
write /sys/module/lpm_levels/parameters/lpm_prediction 0
write /proc/cpufreq/cpufreq_power_mode 3
write /sys/devices/system/cpu/sched/hint_enable 1
write /proc/sys/kernel/slide_boost_enabled 1
write /proc/sys/kernel/launcher_boost_enabled 1
write /sys/kernel/fp_boost/enabled 1
write /sys/module/cpu_input_boost/parameters/input_boost_duration 80
write /sys/module/cpu_input_boost/parameters/wake_boost_duration 150
write /sys/module/devfreq_boost/parameters/wake_boost_duration 150
write /sys/module/devfreq_boost/parameters/input_boost_duration 100
write /sys/kernel/perf_boost/enabled 1
write /sys/module/perfmgr/parameters/perfmgr_enable 1
write /sys/kernel/mi_reclaim/enable 0
write /sys/module/oplus_bsp_task_sched/parameters/ux_enable 1
write /sys/module/oplus_bsp_sched_assist/parameters/sched_assist_enabled 1
write /sys/kernel/ems/emstune/req_mode 4
write /sys/kernel/ems/ontime/enabled 1
write /sys/kernel/ems/frt/enabled 1
write /sys/module/workqueue/parameters/power_efficient 0
write /sys/class/mmc_host/mmc0/clk_scaling/enable 1
write /sys/class/mmc_host/mmc1/clk_scaling/enable 1
write /sys/module/mmc_core/parameters/use_spi_crc 0
write /sys/module/mmc_core/parameters/removable N
write /sys/module/mmc_core/parameters/crc 0
write /sys/module/sync/parameters/fsync_enabled 1
write /sys/kernel/dyn_fsync/Dyn_fsync_active 1
write /sys/kernel/oppo_display/LCM_CABC 0
write /sys/kernel/oppo_display/hbm 0
write /sys/kernel/oplus_display/LCM_CABC 0
write /sys/kernel/oplus_display/hbm 0
write /sys/kernel/oplus_display/oplus_display_fod_lhbm_mode 0
write /proc/touchpanel/game_switch_enable 1
write /proc/touchpanel/oplus_tp_direction 1
write /proc/touchpanel/oplus_tp_limit_enable 0
write /proc/touchpanel/oplus_tp_direction_limit 0
write /sys/devices/virtual/touch/touch_dev/bump_sample_rate 1
write /sys/module/synaptics_dsx/parameters/poll_mode 1
write /sys/module/goodix_ts/parameters/touch_boost 1
write /sys/module/tp_boost/parameters/touch_boost 1
write /sys/class/sec/switch/afc_disable 0
write /sys/module/fast_charge/force_fast_charge 1
write /sys/kernel/fast_charge/force_fast_charge 1
write /sys/kernel/gbe/gbe_enable1 1
write /sys/kernel/gbe/gbe_enable2 1
write /sys/kernel/ged/hal/dcs_mode 1
write /sys/module/ged/loading_base_dvfs_step 25
write /sys/module/ged/parameters/cpu_boost_policy 1
write /sys/module/ged/parameters/ged_smart_boost 1
write /sys/module/ged/parameters/gx_fb_dvfs_margin 40
write /sys/module/ged/parameters/gx_tb_dvfs_margin 20
write /sys/module/ged/parameters/target_t_cpu_remained 1000
write /sys/module/ged/parameters/is_GED_KPI_enabled 1
write /sys/module/ged/parameters/gpu_debug_enable 0
write /sys/module/ged/parameters/ged_force_mdp_enable 0
write /sys/module/ged/parameters/ged_log_perf_trace_enable 0
write /sys/module/ged/parameters/ged_log_trace_enable 0
write /sys/module/ged/parameters/ged_monitor_3D_fence_debug 0
write /sys/module/ged/parameters/ged_monitor_3D_fence_disable 0
write /sys/module/ged/parameters/ged_monitor_3D_fence_systrace 0
write /sys/module/ged/parameters/gx_game_mode 1
write /sys/module/ged/parameters/boost_amp 1
write /sys/module/ged/parameters/boost_extra 1
write /sys/module/ged/parameters/boost_gpu_enable 1
write /sys/module/ged/parameters/enable_cpu_boost 1
write /sys/module/ged/parameters/enable_gpu_boost 1
write /sys/module/ged/parameters/gx_frc_mode 1
write /sys/module/ged/parameters/gx_boost_on 1
write /sys/module/ged/parameters/gx_force_cpu_boost 1
write /sys/module/ged/parameters/enable_game_self_frc_detect 1
write /sys/module/ged/parameters/ged_boost_enable 1
write /sys/module/ged/parameters/gx_3D_benchmark_on 0
write /sys/module/ged/parameters/gpu_dvfs_enable 1
write /proc/perfmgr/tchbst/user/usrtch/enable 1
write /proc/perfmgr/tchbst/user/usrtch/touch_boost_opp 1
write /proc/perfmgr/tchbst/user/usrtch/touch_boost_duration 100000000
write /proc/perfmgr/boost_ctrl/cpu_ctrl/cfp_enable 1
write /proc/perfmgr/boost_ctrl/cpu_ctrl/cfp_up_loading 50
write /proc/perfmgr/boost_ctrl/cpu_ctrl/cfp_down_loading 20
write /proc/perfmgr/boost_ctrl/eas_ctrl/perfserv_prefer_idle 1
write /proc/perfmgr/boost_ctrl/eas_ctrl/perfserv_fg_boost 25
write /proc/perfmgr/boost_ctrl/eas_ctrl/perfserv_ta_boost 35
write /proc/perfmgr/boost_ctrl/eas_ctrl/perfserv_bg_boost 0
write /proc/perfmgr/boost_ctrl/eas_ctrl/perfserv_uclamp_min 512
write /proc/perfmgr/boost_ctrl/eas_ctrl/perfserv_fg_uclamp_min 512
write /proc/perfmgr/boost_ctrl/eas_ctrl/perfserv_ta_uclamp_min 512
write /proc/perfmgr/boost_ctrl/eas_ctrl/perfserv_bg_uclamp_min 512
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
	write "$ufshc/clkgate_enable" 0
	write "$ufshc/hibern8_on_idle_enable" 0
	write "$ufshc/auto_hibern8" 0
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
    printf "0\n" > "$fpsgo" 2>/dev/null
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
                    ''|*[!0-9]*)
                        ;;
                    *)
                        policy="$policy $idx"
                        ;;
                esac
                ;;
        esac
    done < "$POLICY_STATUS"
fi
if [ -w "$POLICY_STATUS" ] && [ -n "$policy" ]; then
    for idx in $policy; do
        echo "$idx 0" > "$POLICY_STATUS" 2>/dev/null || true
    done
fi
if [ -e "$PPM_ENABLED" ] && [ -w "$PPM_ENABLED" ]; then
    echo "0" > "$PPM_ENABLED" 2>/dev/null || echo "disable" > "$PPM_ENABLED" 2>/dev/null || true
fi

# Schedulers
for sched in /proc/sys/kernel /sys/kernel/debug/sched
do
	write "$sched/sched_schedstats" 0
	write "$sched/perf_event_paranoid" 0
	write "$sched/perf_cpu_time_max_percent" 1
	write "$sched/sched_tunable_scaling" 0
	write "$sched/sched_conservative_pl" 0
	write "$sched/sched_util_clamp_max" 1024
	write "$sched/sched_util_clamp_min" 256
	write "$sched/sched_util_clamp_min_rt_default" 256
	write "$sched/sched_cfs_boost" 25
	write "$sched/schedtune.boost" 25
	write "$sched/sched_stune_task_threshold" 15
	write "$sched/sched_min_task_util_for_boost" 15
	write "$sched/sched_min_task_util_for_boost_colocation" 15
	write "$sched/sched_min_task_util_for_colocation" 15
	write "$sched/sched_initial_task_util" 512
	write "$sched/sched_assist_enabled" 1
	write "$sched/sched_assist_ux_uclamp_max_enable" 1
	write "$sched/sched_is_big_little" 1
	write "$sched/sched_use_walt_task_util" 1
	write "$sched/sched_use_walt_cpu_util" 1
	write "$sched/sched_dynamic_ravg_window_enable" 1
	write "$sched/sched_ravg_hist_size" 5
	write "$sched/sched_pelt_multiplier" 1
	write "$sched/sched_pelt_multiplier" 2
	write "$sched/sched_pelt_multiplier" 3
	write "$sched/sched_pelt_multiplier" 4
	write "$sched/sched_window_stats_policy" 2
	write "$sched/sched_ravg_window_nr_ticks" 1
	write "$sched/sched_time_avg" 1000
	write "$sched/sched_time_avg_ms" 100
	write "$sched/sched_shares_window_ns" 10000000
	write "$sched/sched_shares_window" 10000000
	write "$sched/sched_task_unfilter_period" 100000000
	write "$sched/sched_select_prev_cpu_us" 1000
	write "$sched/sched_wake_to_idle" 1
	write "$sched/sched_child_runs_first" 1
	write "$sched/sched_autogroup_enabled" 1
	write "$sched/sched_prefer_sync_wakee_to_waker" 1
	write "$sched/sched_sync_hint_enable" 1
	write "$sched/sched_user_hint" 1
	write "$sched/sched_isolation_hint" 1
	write "$sched/sched_cfs_bandwidth_slice_us" 1000
	write "$sched/sched_deadline_period_max_us" 4194304
	write "$sched/sched_deadline_period_min_us" 100
	write "$sched/sched_rt_period_us" 1000000
	write "$sched/sched_rt_runtime_us" 980000
	write "$sched/sched_rr_timeslice_us" 15000
	write "$sched/sched_rr_timeslice_ms" 15
	write "$sched/sched_nr_migrate" 32
	write "$sched/sched_spill_load" 65
	write "$sched/sched_spill_nr_run" 2
	write "$sched/sched_asym_cap_sibling_freq_match_pct" 75
	write "$sched/sched_upmigrate" 65
	write "$sched/sched_downmigrate" 35
	write "$sched/sched_group_upmigrate" 65
	write "$sched/sched_group_downmigrate" 35
	write "$sched/sched_grp_upmigrate" 65
	write "$sched/sched_grp_downmigrate" 35
	write "$sched/sched_walt_init_task_load_pct" 55
	write "$sched/sched_init_task_load" 55
	write "$sched/sched_many_wakeup_threshold" 16
	write "$sched/sched_walt_cpu_high_irqload" 25
	write "$sched/sched_big_waker_task_load" 15
	write "$sched/sched_small_wakee_task_load" 15
	write "$sched/sched_restrict_cluster_spill" 0
	write "$sched/sched_force_lb_enable" 1
	write "$sched/sched_prefer_spread" 0
	write "$sched/sched_coloc_busy_hyst_ns" 35000000
	write "$sched/sched_coloc_busy_hyst_max_ms" 35
	write "$sched/sched_enable_thread_grouping" 1
	write "$sched/sched_little_cluster_coloc_fmin_khz" 0
	write "$sched/sched_walt_rotate_big_tasks" 1
	write "$sched/sched_big_task_rotation" 1
	write "$sched/sched_freq_aggregate" 1
	write "$sched/sched_freq_aggregate_threshold" 0
	write "$sched/sched_freq_dec_notify" 1
	write "$sched/sched_freq_inc_notify" 1
	write "$sched/sched_pred_alert_freq" 0
	write "$sched/sched_cstate_aware" 1
	write "$sched/sched_coloc_busy_hysteresis_enable_cpus" "3"
	write "$sched/sched_coloc_busy_hysteresis_enable_cpus" "15"
	write "$sched/sched_coloc_busy_hysteresis_enable_cpus" "63"
	write "$sched/sched_coloc_busy_hysteresis_enable_cpus" "255"
	write "$sched/sched_coloc_busy_hysteresis_enable_cpus" "1023"
	write "$sched/sched_coloc_busy_hysteresis_enable_cpus" "4095"
	write "$sched/sched_coloc_busy_hysteresis_enable_cpus" "16383"
	write "$sched/sched_coloc_busy_hysteresis_enable_cpus" "65535"
	write "$sched/sched_coloc_busy_hysteresis_enable_cpus" "1048575"
	write "$sched/sched_coloc_busy_hysteresis_enable_cpus" "16777215"
	write "$sched/sched_coloc_busy_hysteresis_enable_cpus" "268435455"
	write "$sched/sched_coloc_busy_hysteresis_enable_cpus" "4294967295"
	if [ "$K_NUM" -ge 606 ]; then
		write "$sched/base_slice_ns" 1200000
		write "$sched/sched_base_slice_ns" 1200000
		write "$sched/sched_nr_migrate" 16
	elif [ "$K_NUM" -ge 600 ]; then
		write "$sched/sched_min_granularity_ns" 600000
		write "$sched/sched_wakeup_granularity_ns" 400000
		write "$sched/sched_migration_cost_ns" 150000
	else
		write "$sched/sched_latency_ns" 3000000
		write "$sched/sched_min_granularity_ns" 750000
		write "$sched/sched_wakeup_granularity_ns" 500000
		write "$sched/sched_migration_cost_ns" 200000
	fi
done

if [ "$K_NUM" -ge 612 ]; then
	write '/sys/kernel/sched_proxy_exec/enable' 1
fi

for sched_walt in /proc/sys/walt /sys/module/walt/parameters /sys/kernel/walt
do
	write "$sched_walt/panic_on_walt_bug" 0
	write "$sched_walt/sched_asym_cap_sibling_freq_match_pct" 75
	write "$sched_walt/sched_asymcap_boost" 1
	write "$sched_walt/sched_boost" 1
	write "$sched_walt/sched_bug_on_rt_throttle" 0
	write "$sched_walt/sched_busy_hyst_ns" 35000000
	write "$sched_walt/sched_conservative_pl" 0
	write "$sched_walt/sched_group_upmigrate" 65
	write "$sched_walt/sched_group_downmigrate" 35
	write "$sched_walt/sched_upmigrate" "55 75"
	write "$sched_walt/sched_downmigrate" "35 45"
	write "$sched_walt/sched_enable_tp" 0
	write "$sched_walt/sched_force_lb_enable" 1
	write "$sched_walt/sched_group_id" "1 4"
	write "$sched_walt/sched_hyst_min_coloc_ns" 1000000
	write "$sched_walt/sched_init_task_load" "1 75"
	write "$sched_walt/sched_low_latency" "1 1"
	write "$sched_walt/sched_min_task_util_for_boost" 15
	write "$sched_walt/sched_min_task_util_for_colocation" 15
	write "$sched_walt/sched_min_task_util_for_uclamp" 15
	write "$sched_walt/sched_per_task_boost" "1 1"
	write "$sched_walt/sched_per_task_boost_period_ms" "1 1"
	write "$sched_walt/sched_pipeline" "1 4"
	write "$sched_walt/sched_ravg_window_nr_ticks" 1
	write "$sched_walt/sched_sibling_cluster" "-1 -1 -1 -1"
	write "$sched_walt/sched_skip_sp_newly_idle_lb" 0
	write "$sched_walt/sched_suppress_region2" 0
	write "$sched_walt/sched_sync_hint_enable" 1
	write "$sched_walt/sched_task_read_pid" 0
	write "$sched_walt/sched_task_unfilter_period" 100000000
	write "$sched_walt/sched_user_hint" 1
	write "$sched_walt/sched_wake_up_idle" "1 1"
	write "$sched_walt/sched_walt_rotate_big_tasks" 1
	write "$sched_walt/sched_window_stats_policy" 2
	write "$sched_walt/walt_low_latency_task_threshold" 15
	write "$sched_walt/walt_rtg_cfs_boost_prio" 100
	write "$sched_walt/walt_low_latency_task_threshold" 0
	write "$sched_walt/sched_coloc_busy_hyst_max_ms" 35
	write "$sched_walt/sched_coloc_downmigrate_ns" 5000000
	write "$sched_walt/sched_many_wakeup_threshold" 15
	write "$sched_walt/input_boost/input_boost_ms" 400
	write "$sched_walt/input_boost/sched_boost_on_input" 1
	write "$sched_walt/input_boost/input_boost_freq" "10000 10000 10000 10000 10000 10000 10000 10000 10000 10000 10000"
	write "$sched_walt/sched_coloc_busy_hyst_cpu_busy_pct" "75 75 75 75 75 75 75 75 75 75 75 75"
	write "$sched_walt/sched_coloc_busy_hyst_cpu_ns" "35000000 35000000 35000000 35000000 35000000 35000000 35000000 35000000 35000000 35000000 35000000 35000000"
	write "$sched_walt/sched_util_busy_hyst_cpu_ns" "35000000 35000000 35000000 35000000 35000000 35000000 35000000 35000000 35000000 35000000 35000000 35000000"
	write "$sched_walt/sched_util_busy_hyst_cpu_util" "15 15 15 15 15 15 15 15 15 15 15 15"
	write "$sched_walt/sched_util_busy_hysteresis_enable_cpus" "3"
	write "$sched_walt/sched_util_busy_hysteresis_enable_cpus" "15"
	write "$sched_walt/sched_util_busy_hysteresis_enable_cpus" "63"
	write "$sched_walt/sched_util_busy_hysteresis_enable_cpus" "255"
	write "$sched_walt/sched_util_busy_hysteresis_enable_cpus" "1023"
	write "$sched_walt/sched_util_busy_hysteresis_enable_cpus" "4095"
	write "$sched_walt/sched_util_busy_hysteresis_enable_cpus" "16383"
	write "$sched_walt/sched_util_busy_hysteresis_enable_cpus" "65535"
	write "$sched_walt/sched_util_busy_hysteresis_enable_cpus" "1048575"
	write "$sched_walt/sched_util_busy_hysteresis_enable_cpus" "16777215"
	write "$sched_walt/sched_util_busy_hysteresis_enable_cpus" "268435455"
	write "$sched_walt/sched_util_busy_hysteresis_enable_cpus" "4294967295"
	write "$sched_walt/sched_busy_hysteresis_enable_cpus" "3"
	write "$sched_walt/sched_busy_hysteresis_enable_cpus" "15"
	write "$sched_walt/sched_busy_hysteresis_enable_cpus" "63"
	write "$sched_walt/sched_busy_hysteresis_enable_cpus" "255"
	write "$sched_walt/sched_busy_hysteresis_enable_cpus" "1023"
	write "$sched_walt/sched_busy_hysteresis_enable_cpus" "4095"
	write "$sched_walt/sched_busy_hysteresis_enable_cpus" "16383"
	write "$sched_walt/sched_busy_hysteresis_enable_cpus" "65535"
	write "$sched_walt/sched_busy_hysteresis_enable_cpus" "1048575"
	write "$sched_walt/sched_busy_hysteresis_enable_cpus" "16777215"
	write "$sched_walt/sched_busy_hysteresis_enable_cpus" "268435455"
	write "$sched_walt/sched_busy_hysteresis_enable_cpus" "4294967295"
	write "$sched_walt/sched_coloc_busy_hysteresis_enable_cpus" "3"
	write "$sched_walt/sched_coloc_busy_hysteresis_enable_cpus" "15"
	write "$sched_walt/sched_coloc_busy_hysteresis_enable_cpus" "63"
	write "$sched_walt/sched_coloc_busy_hysteresis_enable_cpus" "255"
	write "$sched_walt/sched_coloc_busy_hysteresis_enable_cpus" "1023"
	write "$sched_walt/sched_coloc_busy_hysteresis_enable_cpus" "4095"
	write "$sched_walt/sched_coloc_busy_hysteresis_enable_cpus" "16383"
	write "$sched_walt/sched_coloc_busy_hysteresis_enable_cpus" "65535"
	write "$sched_walt/sched_coloc_busy_hysteresis_enable_cpus" "1048575"
	write "$sched_walt/sched_coloc_busy_hysteresis_enable_cpus" "16777215"
	write "$sched_walt/sched_coloc_busy_hysteresis_enable_cpus" "268435455"
	write "$sched_walt/sched_coloc_busy_hysteresis_enable_cpus" "4294967295"
	write "$sched_walt/sched_lib_mask_force" "3"
	write "$sched_walt/sched_lib_mask_force" "15"
	write "$sched_walt/sched_lib_mask_force" "63"
	write "$sched_walt/sched_lib_mask_force" "255"
	write "$sched_walt/sched_lib_mask_force" "1023"
	write "$sched_walt/sched_lib_mask_force" "4095"
	write "$sched_walt/sched_lib_mask_force" "16383"
	write "$sched_walt/sched_lib_mask_force" "65535"
	write "$sched_walt/sched_lib_mask_force" "1048575"
	write "$sched_walt/sched_lib_mask_force" "16777215"
	write "$sched_walt/sched_lib_mask_force" "268435455"
	write "$sched_walt/sched_lib_mask_force" "4294967295"
	if [ "$K_NUM" -ge 600 ]; then
		write "$sched_walt/sched_xr_enable" 1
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
	/sys/kernel/hmp
do
	[ -d "$cus_dir" ] || continue
	write "$cus_dir/sched_assist_enabled" 1
	write "$cus_dir/sched_assist_ux_uclamp_max_enable" 1
	write "$cus_dir/ux_enable" 1
	write "$cus_dir/up_threshold" 65
	write "$cus_dir/down_threshold" 35
	write "$cus_dir/enabled" 1
done

for sf in /sys/kernel/debug/sched_features /sys/kernel/sched_features
do
	write "$sf" NO_GENTLE_FAIR_SLEEPERS
	write "$sf" NEXT_BUDDY
	write "$sf" NO_LAST_BUDDY
	write "$sf" TTWU_QUEUE
	write "$sf" NO_TTWU_SERIAL
	write "$sf" UTIL_EST
	write "$sf" UTIL_EST_FASTUP
	write "$sf" ARCH_CAPACITY
	write "$sf" ARCH_POWER
	write "$sf" CACHE_HOT_BUDDY
	write "$sf" NONTASK_CAPACITY
	write "$sf" RT_PUSH_IPI
	write "$sf" EAS_USE_NEED_IDLE
	write "$sf" ENERGY_AWARE
	write "$sf" WAKEUP_PREEMPTION
	write "$sf" NO_HRTICK
	write "$sf" NO_HRTICK_EXP
	write "$sf" NO_DOUBLE_TICK
	write "$sf" NO_LB_BIAS
	write "$sf" NO_LB_MIN
	write "$sf" NO_PREEMPT_DYNAMIC
	write "$sf" SCHED_HMP
	write "$sf" SCHED_MTK_EAS
	write "$sf" WALT_WINDOW_ROLLOVER
	write "$sf" WALT_CORE_CTL
	write "$sf" WALT_PIPELINE
	write "$sf" NO_FBT_STRICT_ORDER
	write "$sf" NO_EAS_STRICT_CPU_PICK
	write "$sf" NO_SCHED_BOOST
	write "$sf" SIS_PROP
	write "$sf" SIS_UTIL
	write "$sf" NO_SIS_AVG_CPU
	write "$sf" ASYM_FIT
	write "$sf" ASYM_RELIEF
	write "$sf" NO_GENTLE_FAIR_SLEEPERS
	write "$sf" NEXT_BUDDY
	write "$sf" EEVDF
	if [ "$K_NUM" -ge 600 ]; then
		write "$sf" RUN_TO_PARITY
		write "$sf" EEVDF
		write "$sf" PLACE_LAG
		write "$sf" PLACE_REL_DEADLINE
		write "$sf" PREEMPT_SHORT
		write "$sf" SYNC_WAKEUP
		write "$sf" NO_RT_RUNTIME_SHARE
	fi
	if [ "$K_NUM" -ge 606 ]; then
		write "$sf" DELAY_DEQUEUE
		write "$sf" NO_PLACE_DEADLINE_INITIAL
	fi
	if [ "$K_NUM" -ge 612 ]; then
		write "$sf" DELAY_NODE_DEQUEUE
	fi
done

if [ "$K_NUM" -ge 612 ] && [ -w /sys/kernel/sched_proxy_exec/enable ]; then
	IFS= read -r _pe < /sys/kernel/sched_proxy_exec/enable 2>/dev/null
	[ "$_pe" = "0" ] && printf '%s\n' 1 > /sys/kernel/sched_proxy_exec/enable 2>/dev/null
fi

# Memory
TOTAL_KB=$(awk '/^MemTotal:/ {print $2; exit}' /proc/meminfo 2>/dev/null)
[ -z "$TOTAL_KB" ] || [ "$TOTAL_KB" -le 0 ] && TOTAL_KB=4194304

ZRAM_KB=0
for z in /sys/block/zram*/disksize; do
	[ -r "$z" ] || continue
	sz=$(cat "$z" 2>/dev/null)
	case "$sz" in
		''|*[!0-9]*) continue ;;
	esac
	if [ "$sz" -gt 0 ]; then
		if [ "$sz" -ge 1048576 ]; then
			ZRAM_KB=$((ZRAM_KB + sz / 1024))
		else
			ZRAM_KB=$((ZRAM_KB + sz))
		fi
	fi
done

SWAP_TOTAL_KB=$(awk '/^SwapTotal:/ {print $2; exit}' /proc/meminfo 2>/dev/null)
[ -z "$SWAP_TOTAL_KB" ] && SWAP_TOTAL_KB=0
[ "$ZRAM_KB" -eq 0 ] && [ "$SWAP_TOTAL_KB" -gt 0 ] && ZRAM_KB="$SWAP_TOTAL_KB"

HAS_PSI=0
PSI_SOME_AVG10=0
PSI_FULL_AVG10=0
PSI_FULL_TOTAL_MS=0

if [ -r /proc/pressure/memory ]; then
	HAS_PSI=1
	PSI_SOME_AVG10=$(awk -F'[= ]' '/^some / {for (i=1;i<=NF;i++) if ($i=="avg10") {gsub(/\./,"",$(i+1)); print $(i+1)+0; exit}}' /proc/pressure/memory 2>/dev/null)
	PSI_FULL_AVG10=$(awk -F'[= ]' '/^full / {for (i=1;i<=NF;i++) if ($i=="avg10") {gsub(/\./,"",$(i+1)); print $(i+1)+0; exit}}' /proc/pressure/memory 2>/dev/null)
	PSI_FULL_TOTAL_MS=$(awk -F'[= ]' '/^full / {for (i=1;i<=NF;i++) if ($i=="total") {print $(i+1)+0; exit}}' /proc/pressure/memory 2>/dev/null)
	[ -z "$PSI_SOME_AVG10" ] && PSI_SOME_AVG10=0
	[ -z "$PSI_FULL_AVG10" ] && PSI_FULL_AVG10=0
	[ -z "$PSI_FULL_TOTAL_MS" ] && PSI_FULL_TOTAL_MS=0
fi

ZRAM_RATIO=0
[ "$TOTAL_KB" -gt 0 ] && ZRAM_RATIO=$(( (ZRAM_KB * 100) / TOTAL_KB ))

SWAPPINESS_MAX=100
if [ "$ZRAM_KB" -gt 0 ]; then
	_ORIG_SWAP=$(cat /proc/sys/vm/swappiness 2>/dev/null)
	for value_cand in 165 120 100 80; do
		write /proc/sys/vm/swappiness "$value_cand"
		_cur=$(cat /proc/sys/vm/swappiness 2>/dev/null)
		if [ "$_cur" = "$value_cand" ]; then
			SWAPPINESS_MAX="$value_cand"
			break
		fi
	done
	[ -n "$_ORIG_SWAP" ] && write /proc/sys/vm/swappiness "$_ORIG_SWAP"

	SWAPPINESS=100
	[ "$ZRAM_RATIO" -ge 50 ] && SWAPPINESS=120
	[ "$ZRAM_RATIO" -ge 75 ] && SWAPPINESS=165
	if [ "$PSI_FULL_AVG10" -ge 400 ]; then
		SWAPPINESS=80
	elif [ "$PSI_FULL_AVG10" -ge 200 ]; then
		SWAPPINESS=95
	fi
	[ "$SWAPPINESS" -gt "$SWAPPINESS_MAX" ] && SWAPPINESS="$SWAPPINESS_MAX"
	SWAP_UTIL_MAX=98
else
	SWAPPINESS=15
	SWAP_UTIL_MAX=0
fi

EFF_KB="$TOTAL_KB"
if [ "$ZRAM_KB" -gt 0 ]; then
	ZRAM_WEIGHT_DEN=2
	[ "$PSI_FULL_AVG10" -ge 200 ] && ZRAM_WEIGHT_DEN=4
	EFF_KB=$((TOTAL_KB + (ZRAM_KB / ZRAM_WEIGHT_DEN)))
fi

MIN_FREE_KB=$((EFF_KB / 256))
[ "$MIN_FREE_KB" -lt 6144 ] && MIN_FREE_KB=6144
[ "$MIN_FREE_KB" -gt 49152 ] && MIN_FREE_KB=49152
if [ "$PSI_FULL_AVG10" -ge 300 ]; then
	MIN_FREE_KB=$((MIN_FREE_KB + MIN_FREE_KB / 4))
	[ "$MIN_FREE_KB" -gt 65536 ] && MIN_FREE_KB=65536
fi

EXTRA_FREE_KB=$((MIN_FREE_KB / 3))
[ "$EXTRA_FREE_KB" -lt 2048 ] && EXTRA_FREE_KB=2048

USER_RESERVE_KB=$((TOTAL_KB / 96))
[ "$USER_RESERVE_KB" -lt 16384 ] && USER_RESERVE_KB=16384
[ "$USER_RESERVE_KB" -gt 131072 ] && USER_RESERVE_KB=131072

WATERMARK_SCALE=25
[ "$PSI_SOME_AVG10" -ge 500 ] && WATERMARK_SCALE=35
[ "$PSI_FULL_AVG10" -ge 250 ] && WATERMARK_SCALE=50

VFS_CACHE_PRESSURE=15
[ "$PSI_FULL_AVG10" -ge 300 ] && VFS_CACHE_PRESSURE=25
[ "$PSI_FULL_AVG10" -ge 600 ] && VFS_CACHE_PRESSURE=40

K_MAJ=$(awk -F'[. -]' '{print $1+0; exit}' /proc/version 2>/dev/null)
K_MIN=$(awk -F'[. -]' '{print $2+0; exit}' /proc/version 2>/dev/null)
K_NUM=$(( ${K_MAJ:-0} * 100 + ${K_MIN:-0} ))

for sf in /sys/kernel/debug/sched/features /d/sched/features; do
	[ -w "$sf" ] || continue
	write "$sf" NO_PLACE_DEADLINE_INITIAL
	[ "$K_NUM" -ge 612 ] && write "$sf" DELAY_NODE_DEQUEUE
done

if [ "$K_NUM" -ge 612 ] && [ -w /sys/kernel/sched_proxy_exec/enable ]; then
	IFS= read -r _pe < /sys/kernel/sched_proxy_exec/enable 2>/dev/null
	[ "$_pe" = "0" ] && write /sys/kernel/sched_proxy_exec/enable 1
fi

write /proc/sys/vm/compaction_proactiveness 5
write /proc/sys/vm/page_lock_unfairness 1
write /proc/sys/vm/unprivileged_userfaultfd 0
write /proc/sys/vm/admin_reserve_kbytes 8192
write /proc/sys/vm/block_dump 0
write /proc/sys/vm/compact_unevictable_allowed 1
write /proc/sys/vm/dirty_background_bytes 0
write /proc/sys/vm/dirty_background_ratio 15
write /proc/sys/vm/dirty_bytes 0
write /proc/sys/vm/dirty_expire_centisecs 6000
write /proc/sys/vm/dirty_ratio 40
write /proc/sys/vm/dirty_writeback_centisecs 1500
write /proc/sys/vm/dirtytime_expire_seconds 43200
write /proc/sys/vm/extfrag_threshold 500
write /proc/sys/vm/extra_free_kbytes "$EXTRA_FREE_KB"
write /proc/sys/vm/kswapd_threads 1
write /proc/sys/vm/laptop_mode 0
write /proc/sys/vm/legacy_va_layout 0
write /proc/sys/vm/lowmem_reserve_ratio "32 32 1 0"
write /proc/sys/vm/max_map_count 262144
write /proc/sys/vm/min_free_kbytes "$MIN_FREE_KB"
write /proc/sys/vm/mmap_min_addr 32768
write /proc/sys/vm/mmap_readaround_limit 16
write /proc/sys/vm/oom_dump_tasks 0
write /proc/sys/vm/oom_kill_allocating_task 0
write /proc/sys/vm/overcommit_kbytes 0
write /proc/sys/vm/overcommit_memory 0
write /proc/sys/vm/overcommit_ratio 50
write /proc/sys/vm/page-cluster 0
write /proc/sys/vm/panic_on_oom 0
write /proc/sys/vm/percpu_pagelist_fraction 8
write /proc/sys/vm/reap_mem_on_sigkill 1
write /proc/sys/vm/stat_interval 10
write /proc/sys/vm/swap_ratio 80
write /proc/sys/vm/swap_ratio_enable 1
write /proc/sys/vm/swappiness "$SWAPPINESS"
write /proc/sys/vm/user_reserve_kbytes "$USER_RESERVE_KB"
write /proc/sys/vm/vfs_cache_pressure "$VFS_CACHE_PRESSURE"
write /proc/sys/vm/want_old_faultaround_pte 0
write /proc/sys/vm/watermark_boost_factor 0
write /proc/sys/vm/watermark_scale_factor "$WATERMARK_SCALE"
write /proc/sys/vm/drop_caches 0

if command -v resetprop >/dev/null 2>&1; then
	resetprop ro.lmk.low 1001
	resetprop ro.lmk.medium 1001
	resetprop ro.lmk.critical 999
	resetprop ro.lmk.critical_upgrade true
	resetprop ro.lmk.upgrade_pressure 99
	resetprop ro.lmk.downgrade_pressure 99
	resetprop ro.lmk.swap_util_max "$SWAP_UTIL_MAX"
	resetprop ro.lmk.kill_heaviest_task false

	if [ "$HAS_PSI" -eq 1 ]; then
		PARTIAL_MS=1200
		COMPLETE_MS=4500
		THRASH_LIMIT=95
		THRASH_DECAY=15
		if [ "$PSI_FULL_AVG10" -ge 500 ] || [ "$PSI_FULL_TOTAL_MS" -ge 500000 ]; then
			PARTIAL_MS=650
			COMPLETE_MS=2400
			THRASH_LIMIT=88
			THRASH_DECAY=25
		elif [ "$PSI_FULL_AVG10" -ge 250 ] || [ "$PSI_SOME_AVG10" -ge 800 ]; then
			PARTIAL_MS=900
			COMPLETE_MS=3200
			THRASH_LIMIT=92
			THRASH_DECAY=20
		fi

		resetprop ro.lmk.use_psi true
		resetprop ro.lmk.psi_partial_stall_ms "$PARTIAL_MS"
		resetprop ro.lmk.psi_complete_stall_ms "$COMPLETE_MS"
		resetprop ro.lmk.thrashing_limit "$THRASH_LIMIT"
		resetprop ro.lmk.thrashing_limit_decay "$THRASH_DECAY"
	else
		resetprop ro.lmk.use_psi false
		resetprop ro.lmk.psi_partial_stall_ms 0
		resetprop ro.lmk.psi_complete_stall_ms 0
	fi
fi

if [ -w /sys/module/lowmemorykiller/parameters/minfree ]; then
	SLOT1=$((EFF_KB / 16 / 1024))
	[ "$SLOT1" -lt 16 ] && SLOT1=16
	[ "$SLOT1" -gt 128 ] && SLOT1=128
	if [ "$PSI_FULL_AVG10" -ge 400 ]; then
		SLOT1=$((SLOT1 + SLOT1 / 2))
	fi
	MINFREE_VAL=$(printf '%s,%s,%s,%s,%s,%s' \
		$((SLOT1 * 6)) $((SLOT1 * 5)) $((SLOT1 * 4)) $((SLOT1 * 3)) $((SLOT1 * 2)) "$SLOT1")
	write /sys/module/lowmemorykiller/parameters/minfree "$MINFREE_VAL"
fi

write /sys/module/lowmemorykiller/parameters/oom_reaper 0
write /sys/module/lowmemorykiller/parameters/lmk_fast_run 0
write /sys/module/lowmemorykiller/parameters/enable_adaptive_lmk 0
write /sys/module/process_reclaim/parameters/enable_process_reclaim 0

# CPU/GPU/IO
for dev_dir in /sys/block/*; do
	dev="${dev_dir##*/}"
	case "$dev" in
		loop*|ram*|fd*|sr*|md*|dm-*|zram*|mtd*|ubi*|ubiblock*|nbd*|rbd*|drbd*|pktcdvd*|vhost*|virtio*) continue ;;
	esac
	queue="$dev_dir/queue"
	[ -d "$queue" ] || continue
	is_rotational=0
	if [ -r "$queue/rotational" ]; then
		read -r is_rotational < "$queue/rotational" 2>/dev/null || is_rotational=0
	fi
	write "$queue/add_random" 0
	write "$queue/iostats" 0
	write "$queue/rq_affinity" 2
	write "$queue/wbt_lat_usec" 0
	if [ "$is_rotational" -eq 1 ]; then
		write "$queue/rotational" 1
		write "$queue/nomerges" 0
		write "$queue/nr_requests" 256
		write "$queue/read_ahead_kb" 2048
		write "$queue/max_sectors_kb" 128
		write "$queue/max_sectors_kb" 256
		write "$queue/max_sectors_kb" 512
		write "$queue/max_sectors_kb" 1024
	else
		write "$queue/rotational" 0
		write "$queue/nomerges" 2
		write "$queue/nr_requests" 128
		write "$queue/read_ahead_kb" 128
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
	if [ "$is_rotational" -eq 1 ]; then
		write "$iosched/front_merges" 1
	else
		write "$iosched/front_merges" 0
	fi
	write "$iosched/back_seek_penalty" 1
	write "$iosched/back_seek_max" 1048576
	write "$iosched/low_latency" 1
	write "$iosched/slice_async_rq" 2
	write "$iosched/writes_starved" 4
	write "$iosched/fore_timeout" 4
	write "$iosched/back_timeout" 8
	write "$iosched/timeout_sync" 8
	write "$iosched/slice_async" 4
	write "$iosched/slice_sync" 8
	write "$iosched/slice_async_us" 4000
	write "$iosched/slice_sync_us" 8000
	write "$iosched/async_depth" 16
	write "$iosched/io_threshold" 16
	write "$iosched/quantum" 16
	write "$iosched/fifo_batch" 8
	write "$iosched/max_budget" 0
	write "$iosched/fifo_expire_sync" 15
	write "$iosched/fifo_expire_async" 30
	write "$iosched/read_expire" 16
	write "$iosched/write_expire" 64
	write "$iosched/target_latency" 20
	write "$iosched/target_latency_us" 20000
	write "$iosched/aging_expire" 2000
	write "$iosched/prio_aging_expire" 3000
	write "$iosched/read_lat_nsec" 500000
	write "$iosched/write_lat_nsec" 1000000
done

write /sys/kernel/gpu/boost 1
write /sys/kernel/gpu/gpu_max_clock 0
write /proc/mali/always_on 1
write /proc/mali/dvfs_enable 1
write /sys/class/kgsl/kgsl-3d0/force_bus_on 1
write /sys/class/kgsl/kgsl-3d0/force_clk_on 1
write /sys/class/kgsl/kgsl-3d0/force_rail_on 1
write /sys/class/kgsl/kgsl-3d0/force_no_nap 1
write /sys/class/kgsl/kgsl-3d0/devfreq/adrenoboost 3
write /sys/kernel/debug/sde_rotator0/clk_always_on 1
write /sys/module/mali/parameters/mali_touch_boost_level 1
write /sys/class/simple_gpu_algorithm/parameters/simple_gpu_active 1
write /sys/class/kgsl/kgsl-3d0/devfreq/gpufreq/mali_ondemand/vsync 1
write /sys/module/adreno_idler/parameters/adreno_idler_idlewait 20
write /sys/class/kgsl/kgsl-3d0/devfreq/gpufreq/mali_ondemand/vsync_downdifferential 50
write /sys/class/kgsl/kgsl-3d0/devfreq/gpufreq/mali_ondemand/no_vsync_upthreshold 15
write /sys/class/kgsl/kgsl-3d0/devfreq/gpufreq/mali_ondemand/vsync_upthreshold 15
write /sys/class/kgsl/kgsl-3d0/devfreq/gpufreq/mali_ondemand/no_vsync_downdifferential 50
write /sys/module/adreno_idler/parameters/adreno_idler_downdifferential 35
write /sys/module/adreno_idler/parameters/adreno_idler_idleworkload 10000
write /sys/class/simple_gpu_algorithm/parameters/simple_ramp_threshold 2500
write /sys/class/kgsl/kgsl-3d0/idle_timer 256
write /sys/class/kgsl/kgsl-3d0/min_pwrlevel 0
write /sys/class/kgsl/kgsl-3d0/max_pwrlevel 0
write /sys/class/kgsl/kgsl-3d0/default_pwrlevel 0
write /sys/class/kgsl/kgsl-3d0/thermal_pwrlevel 0
write /sys/class/kgsl/kgsl-3d0/tmu 0
write /sys/class/kgsl/kgsl-3d0/popp 0
write /sys/class/kgsl/kgsl-3d0/pwrnap 0
write /sys/class/kgsl/kgsl-3d0/bus_split 0
write /sys/class/kgsl/kgsl-3d0/throttling 0
write /proc/mali/throttling 0
write /sys/class/simple_gpu_algorithm/parameters/simple_laziness 1
write /sys/module/adreno_idler/parameters/adreno_idler_active N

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

write /sys/module/cpu_boost/parameters/input_boost_ms 80
write /sys/module/cpu_boost/parameters/sched_boost_on_input 1
write /sys/module/cpu_boost/parameters/dynamic_stune_boost 20

for input_boost_freq in /sys/module/cpu_boost/parameters/input_boost_freq*
do
    write "$input_boost_freq" 1500000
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
	write "$core_ctl/task_thres" 4
	write "$core_ctl/task_thres" 3
	write "$core_ctl/task_thres" 2
	write "$core_ctl/task_thres" 1
	write "$core_ctl/task_thres" 0
	write "$core_ctl/offline_delay_ms" 500
	write "$core_ctl/busy_up_thres" 0
	write "$core_ctl/busy_down_thres" 0
	write "$core_ctl/nr_prev_assist_thresh" 4
	write "$core_ctl/nr_prev_assist_thresh" 3
	write "$core_ctl/nr_prev_assist_thresh" 2
	write "$core_ctl/nr_prev_assist_thresh" 1
	write "$core_ctl/nr_prev_assist_thresh" 0
done

for cpuset in /dev/cpuset/*
do
    write "$cpuset/cpus" 0-1
    write "$cpuset/cpus" 0-2
    write "$cpuset/cpus" 0-3
    write "$cpuset/cpus" 0-4
    write "$cpuset/cpus" 0-5
    write "$cpuset/cpus" 0-6
    write "$cpuset/cpus" 0-7
    write "$cpuset/cpus" 0-8
    write "$cpuset/cpus" 0-9
    write "$cpuset/cpus" 0-10
    write "$cpuset/cpus" 0-11
done

for stune in /dev/stune/* /dev/cpuctl/*
do
    write "$stune/schedtune.boost" 25
    write "$stune/sched_cfs_boost" 25
    write "$stune/schedtune.colocate" 1
    write "$stune/schedtune.sched_boost_enabled" 1
    write "$stune/schedtune.prefer_high_cap" 1
    write "$stune/schedtune.prefer_idle" 1
    write "$stune/cpu.uclamp.latency_sensitive" 1
    write "$stune/schedtune.sched_boost_no_override" 1
    write "$stune/cgroup.sane_behavior" 0
	write "$stune/cgroup.clone_children" 0
	write "$stune/cpu.uclamp.min" 25
	write "$stune/cpu_uclamp_min" 25
	write "$stune/cpu.cpucapacity_min" 25
    write "$stune/schedtune.capacity.min" 25
    write "$stune/schedtune.cpucapacity.min" 25
    write "$stune/cpu_uclamp.min.effective" 25
	write "$stune/schedtune.capacity_min" 25
    write "$stune/schedtune.cpucapacity_min" 25
	write "$stune/cpu_uclamp_min.effective" 25
	write "$stune/schedtune.uclamp.min.effective" 25
    write "$stune/schedtune.uclamp.min_effective" 25
	write "$stune/cpu.uclamp" 100
	write "$stune/cpu.uclamp_max" 100
	write "$stune/cpu.uclamp.max" 100
    write "$stune/cpu.uclamp.max.effective" 100
    write "$stune/cpu.uclamp.max.effective" 100
    write "$stune/cpu.uclamp_max_effective" 100
	write "$stune/cpu.shares" 1024
done

write /proc/sys/kernel/sched_util_clamp_min 512
write /proc/sys/kernel/sched_util_clamp_max 1024
write /proc/sys/kernel/sched_util_clamp_min_rt_default 512

for governor in /sys/*/system/cpu/*/cpufreq/* /sys/*/system/cpu/cpufreq/* /sys/*/system/cpu/cpufreq/policy*/*
do
	write "$governor/boost" 1
	write "$governor/pl" 1
	write "$governor/hispeed_freq" 0
	write "$governor/freq_step" 35
	write "$governor/fastlane" 1
	write "$governor/fast_ramp_down" 0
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
	write "$governor/use_pelt" 0
	write "$governor/adaptive_low_freq" 0
	write "$governor/adaptive_high_freq" 0
	write "$governor/target_load_1" 55
	write "$governor/target_load_2" 70
	write "$governor/bit_shift1" 4
	write "$governor/bit_shift1_2" 5
	write "$governor/bit_shift2" 6
	write "$governor/freq_limit" 0
	write "$governor/slack_timer" 5000
	write "$governor/predl" 1
	write "$governor/predictive_load" 1
	write "$governor/input_boost" 1
	write "$governor/input_boost_ms" 80
	write "$governor/boost_ms" 120
	write "$governor/boostpulse" 1
	write "$governor/boostpulse_duration" 80000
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
	write "$governor/strict_tier" 0
	write "$governor/io_is_busy" 1
	write "$governor/iowait_boost_enable" 1
	write "$governor/timer_slack" 5000
	write "$governor/up_threshold" 60
	write "$governor/down_differential" 25
	write "$governor/go_hispeed_load" 65
	write "$governor/hispeed_load" 65
	write "$governor/target_loads" "55 1200000:65 1600000:75 1800000:80"
	write "$governor/target_load_shift" 5
	write "$governor/target_load_thresh" 65
	write "$governor/up_threshold_any_cpu_load" 60
	write "$governor/up_threshold_multi_core" 65
	write "$governor/down_threshold_multi_core" 45
	write "$governor/single_enter_load" 55
	write "$governor/single_exit_load" 85
	write "$governor/multi_enter_load" 65
	write "$governor/multi_exit_load" 90
	write "$governor/timer_rate" 4000
	write "$governor/sampling_rate" 4000
	write "$governor/sampling_rate_min" 4000
	write "$governor/sampling_down_factor" 1
	write "$governor/min_sample_time" 15000
	write "$governor/up_rate_limit_us" 200
	write "$governor/down_rate_limit_us" 20000
	write "$governor/downrate_limit_us" 20000
	write "$governor/rate_limit_us" 200
	write "$governor/up_throttle_nsec" 200000
	write "$governor/down_throttle_nsec" 15000000
	write "$governor/above_hispeed_delay" "0 1200000:0 1800000:5000"
	write "$governor/single_enter_time" 1000
	write "$governor/single_exit_time" 35000
	write "$governor/multi_enter_time" 1500
	write "$governor/multi_exit_time" 35000
done