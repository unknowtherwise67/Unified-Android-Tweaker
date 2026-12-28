# Write to OS System/Device and Hardware Files.
write() {
	[ -n "$1" ] && [ -e "$1" ] && [ ! -d "$1" ] || return 1
	chmod +w "$1" 2>/dev/null
	if ! printf '%s\n' "$2" > "$1" 2>/dev/null; then
		return 1
	fi
}

# System Blurs Effects.
wm disable-blur 0
settings put global disable_window_blurs 0

# System Screen Refresh Rate.
settings put system peak_refresh_rate 0
settings put system min_refresh_rate 0
settings put system user_refresh_rate 0
settings put system low_power_refresh_rate 0

# System Animation Scales.
settings put global window_animation_scale 1.0
settings put global transition_animation_scale 1.0
settings put global animator_duration_scale 1.0

# System/Other Settings.
settings put global wifi_scan_always_enabled 1
settings put global bluetooth_scan_always_enabled 1
settings put global settings_enable_monitor_phantom_procs 0
settings put global development_settings_enabled 0
settings put global adb_enabled 0
settings put global app_restriction_enabled 0
settings put secure location_providers_allowed +gps,network
settings put secure location_mode 3
settings put secure location_network_based_enabled 1
settings put global low_power 0
settings put global low_power_sticky 0
settings put secure adaptive_battery_management_enabled 1
settings put global app_standby_enabled 1
settings put global dynamic_power_savings_enabled 1
settings put global automatic_power_save_mode 0
settings put global app_auto_restriction_enabled 1
settings put global enable_app_hibernation 1
settings put global app_hibernation_enabled 1
settings put global unused_app_hibernation_enabled 1
settings put global permissions_hub_enabled 1
settings put global cached_apps_freezer_enabled 1
settings put global app_profiler_enabled 0
settings put global background_process_limit -1
settings put secure adaptive_connectivity_enabled 1 2>/dev/null
settings put global wifi_sleep_policy 2 2>/dev/null
settings put global hibernating_enabled 1 2>/dev/null
settings put global auto_revoke_permissions_disabled 0 2>/dev/null

dumpsys deviceidle unforce 2>/dev/null
dumpsys deviceidle enable 2>/dev/null
dumpsys deviceidle enable light 2>/dev/null
dumpsys deviceidle enable deep 2>/dev/null

# Manufacturer/Brand Device Specific/Other Settings.
settings put global adaptive_fast_charging 1
settings put global super_fast_charging 1
settings put global sem_low_power_mode 0
settings put global sem_power_mode 0
settings put global put_unused_apps_to_sleep 1
settings put secure put_unused_apps_to_sleep 1
settings put global deep_sleeping_apps_enabled 1
settings put global sleeping_apps_enabled 1
settings put global adaptive_battery_enabled 1
settings put global galaxy_sleep_mode_enabled 0
settings put system intelligent_sleep_mode 1
settings put system power_mode 0
settings put secure power_mode 0
settings put global power_mode 0
settings put system miui_power_save_mode 0
settings put global miui_power_save_mode 0
settings put secure miui_power_save_mode 0
settings put system extreme_power_mode 0
settings put global extreme_power_mode 0
settings put system battery_saver_mode 0
settings put global battery_saver_mode 0
settings put global app_standby_mode 1
settings put secure app_standby_mode 1
settings put system smart_powersave_enable 1
settings put global smart_powersave_enable 1
settings put system background_limit_enable 1
settings put global background_limit_enable 1
settings put system miui_bg_kill_enable 0
settings put global miui_bg_kill_enable 0
settings put global oppodevice_battery_saving 0
settings put system oppodevice_battery_saving 0
settings put global coloros_battery_saving 0
settings put global sleep_standby_optimization 1
settings put secure sleep_standby_optimization 1
settings put global deep_sleep_optimization 1
settings put global app_freeze_enabled 1
settings put global oplus_app_freeze_enabled 1
settings put global oplus_bg_restrict_enabled 0
settings put global oneplus_bg_restrict_enabled 0
settings put global aggressive_doze_enabled 0
settings put global enhanced_battery_optimization 1
settings put global smart_power_saving_enabled 1
settings put global vivo_power_saving 0
settings put system vivo_power_saving 0
settings put global iqoo_power_saving 0
settings put global vivo_bg_freeze_enabled 1
settings put global vivo_high_power_consumption_reminder 1
settings put global vivo_auto_clean_bg_apps 0
settings put global origin_power_saving 0
settings put system SmartModeStatus 0
settings put global SmartModeStatus 0
settings put system huawei_power_saving 0
settings put global huawei_power_saving 0
settings put global honor_power_saving 0
settings put global magic_power_saving 0
settings put global app_launch_management_enabled 1
settings put global huawei_bg_restrict_enabled 0
settings put global stamina_mode 0
settings put system stamina_mode 0
settings put global ultra_stamina_mode 0
settings put global asus_power_saving 0
settings put global optiflex_enabled 1
settings put global nothing_power_saving 0
settings put global nothing_bg_restrict_enabled 0

settings put global game_mode_intervention 1
settings put system high_frame_rate_mode 1
settings put global high_refresh_rate_mode 1
settings put system high_refresh_rate_mode 1
settings put system thermal_limit_refresh_rate 1
settings put global thermal_limit_refresh_rate 1
settings put system performance_mode 0
settings put global performance_mode 0
settings put secure performance_mode 0
settings put global high_performance_mode 0
settings put system high_performance_mode 0
settings put global sem_performance_mode 0
settings put system sem_performance_mode 0
settings put secure perf_mode 0
settings put system perf_mode 0
settings put global perf_mode 0
settings put global high_performance_mode_enabled 0
settings put system high_performance_mode_enabled 0
settings put global oplus_performance_mode 0
settings put global gt_mode_enabled 0
settings put global vivo_performance_mode 0
settings put global iqoo_monster_mode 0
settings put global huawei_performance_mode 0
settings put global honor_performance_mode 0
settings put global magic_performance_mode 0
settings put global asus_performance_mode 0
settings put global nothing_performance_mode 0