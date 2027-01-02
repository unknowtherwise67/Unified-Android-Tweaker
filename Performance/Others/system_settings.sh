# Write to OS System/Device and Hardware Files.
write() {
	[ -n "$1" ] && [ -e "$1" ] && [ ! -d "$1" ] || return 1
	chmod +w "$1" 2>/dev/null
	if ! printf '%s\n' "$2" > "$1" 2>/dev/null; then
		return 1
	fi
}

# System Blurs Effects.
wm disable-blur 1
settings put global disable_window_blurs 1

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
settings put global development_settings_enabled 0
settings put global adb_enabled 0
settings put global app_restriction_enabled 0
settings put secure location_providers_allowed +gps,network
settings put secure location_mode 3
settings put secure location_network_based_enabled 1
settings put global low_power 0
settings put global low_power_sticky 0
settings put secure adaptive_battery_management_enabled 0
settings put global app_standby_enabled 0
settings put global dynamic_power_savings_enabled 0
settings put global low_power_trigger_level 0
settings put global automatic_power_save_mode 0
settings put global dynamic_power_savings_disable_threshold 0
settings put global app_auto_restriction_enabled 0
settings put global forced_app_standby_enabled 0
settings put global forced_app_standby_for_small_battery_enabled 0
settings put global enable_app_hibernation 0
settings put global app_hibernation_enabled 0
settings put global unused_app_hibernation_enabled 0
settings put global permissions_hub_enabled 1
settings put global cached_apps_freezer_enabled 0
settings put global app_profiler_enabled 0
settings put global background_process_limit -1
settings put secure adaptive_connectivity_enabled 0 2>/dev/null
settings put global wifi_sleep_policy 2 2>/dev/null
settings put global hibernating_enabled 0 2>/dev/null
settings put global auto_revoke_permissions_disabled 1 2>/dev/null
device_config put activity_manager max_phantom_processes 2147483647 2>/dev/null
settings put global settings_enable_monitor_phantom_procs false 2>/dev/null

settings put global cached_apps_freezer disabled 2>/dev/null
device_config set_sync_disabled_for_tests persistent 2>/dev/null
device_config put activity_manager_native_boot use_freezer false 2>/dev/null
device_config put activity_manager use_freezer false 2>/dev/null
device_config put activity_manager max_cached_processes 32 2>/dev/null
device_config put activity_manager max_phantom_processes 2147483647 2>/dev/null
settings put global settings_enable_monitor_phantom_procs false 2>/dev/null
settings put global smart_manager_constants "" 2>/dev/null
settings put global adaptive_battery_management_enabled 0 2>/dev/null
settings put global app_standby_enabled 0 2>/dev/null
settings put system background_power_saving_enable 0 2>/dev/null
settings put secure miui_freezer_enable 0 2>/dev/null
settings put global miui_freezer_enable 0 2>/dev/null
setprop persist.sys.miui_freezer.enable false 2>/dev/null
setprop persist.sys.gz.enable false 2>/dev/null
settings put global oplus_freezer_enable 0 2>/dev/null
settings put system oplus_freezer_enable 0 2>/dev/null
settings put global hans_enable 0 2>/dev/null
settings put secure hans_enable 0 2>/dev/null
setprop persist.sys.oplus.hans.enable false 2>/dev/null
setprop persist.sys.hans.enable false 2>/dev/null
settings put global vivo_freezer_enable 0 2>/dev/null
settings put system vivo_freezer_enable 0 2>/dev/null
setprop persist.sys.pem.freezer.enable false 2>/dev/null
settings put system hw_app_freezer_enable 0 2>/dev/null
settings put global hw_app_freezer_enable 0 2>/dev/null
setprop persist.sys.use_freezer false 2>/dev/null
setprop ro.config.use_freezer false 2>/dev/null

whitelist_packages() {
	run_whitelist() {
		if command -v cmd >/dev/null 2>&1 && cmd deviceidle whitelist "$@" >/dev/null 2>&1; then
			return 0
		fi
		dumpsys deviceidle whitelist "$@" >/dev/null 2>&1
	}
	PKGS=""
	if command -v pm >/dev/null 2>&1; then
		PKGS="$(pm list packages 2>/dev/null | sed 's/^package://; s/\r$//' | sort -u)"
	fi
	if [ -z "$PKGS" ] && [ -r /data/system/packages.list ]; then
		PKGS="$(awk '{print $1}' /data/system/packages.list 2>/dev/null | sort -u)"
	fi
	[ -n "$PKGS" ] || return 0
	SDK_INT="$(getprop ro.build.version.sdk 2>/dev/null)"
	case "$SDK_INT" in
		''|*[!0-9]*) SDK_INT=0 ;;
	esac
	COUNT=0
	for pkg in $PKGS; do
		[ -z "$pkg" ] && continue
		run_whitelist "+$pkg"
		if [ "$SDK_INT" -ge 28 ] && command -v am >/dev/null 2>&1; then
			am set-standby-bucket "$pkg" active >/dev/null 2>&1
		fi
		COUNT=$((COUNT + 1))
	done
}
whitelist_packages

# Manufacturer/Brand Device Specific/Other Settings.
settings put global adaptive_fast_charging 1
settings put global super_fast_charging 1
settings put global sem_low_power_mode 0
settings put global sem_power_mode 0
settings put global put_unused_apps_to_sleep 0
settings put secure put_unused_apps_to_sleep 0
settings put global deep_sleeping_apps_enabled 0
settings put global sleeping_apps_enabled 0
settings put global adaptive_battery_enabled 0
settings put global galaxy_sleep_mode_enabled 0
settings put system intelligent_sleep_mode 0
settings put global power_mode 0
settings put secure power_mode 0
settings put system power_mode 0
settings put global miui_power_save_mode 0
settings put secure miui_power_save_mode 0
settings put system miui_power_save_mode 0
settings put global extreme_power_mode 0
settings put system extreme_power_mode 0
settings put global battery_saver_mode 0
settings put system battery_saver_mode 0
settings put global app_standby_mode 0
settings put secure app_standby_mode 0
settings put global smart_powersave_enable 0
settings put system smart_powersave_enable 0
settings put global background_limit_enable 0
settings put system background_limit_enable 0
settings put global miui_bg_kill_enable 0
settings put system miui_bg_kill_enable 0
settings put global oppodevice_battery_saving 0
settings put system oppodevice_battery_saving 0
settings put global coloros_battery_saving 0
settings put global sleep_standby_optimization 0
settings put secure sleep_standby_optimization 0
settings put global deep_sleep_optimization 0
settings put global app_freeze_enabled 0
settings put global oplus_app_freeze_enabled 0
settings put global oplus_bg_restrict_enabled 0
settings put global oneplus_bg_restrict_enabled 0
settings put global aggressive_doze_enabled 0
settings put global enhanced_battery_optimization 0
settings put global smart_power_saving_enabled 0
settings put global vivo_power_saving 0
settings put system vivo_power_saving 0
settings put global iqoo_power_saving 0
settings put global vivo_bg_freeze_enabled 0
settings put global vivo_high_power_consumption_reminder 0
settings put global vivo_auto_clean_bg_apps 0
settings put global origin_power_saving 0
settings put global SmartModeStatus 0
settings put system SmartModeStatus 0
settings put global huawei_power_saving 0
settings put system huawei_power_saving 0
settings put global honor_power_saving 0
settings put global magic_power_saving 0
settings put global app_launch_management_enabled 0
settings put global huawei_bg_restrict_enabled 0
settings put global stamina_mode 0
settings put system stamina_mode 0
settings put global ultra_stamina_mode 0
settings put global asus_power_saving 0
settings put global optiflex_enabled 0
settings put global nothing_power_saving 0
settings put global nothing_bg_restrict_enabled 0

settings put global game_mode_intervention 1
settings put system high_frame_rate_mode 1
settings put global high_refresh_rate_mode 1
settings put system high_refresh_rate_mode 1
settings put system thermal_limit_refresh_rate 0
settings put global thermal_limit_refresh_rate 0

# Doze
dumpsys deviceidle unforce >/dev/null 2>&1
dumpsys deviceidle disable all >/dev/null 2>&1
dumpsys deviceidle disable light >/dev/null 2>&1
dumpsys deviceidle disable deep >/dev/null 2>&1
settings put global device_idle_constants "light_after_inactive_to=2592000000,light_pre_idle_to=2592000000,light_idle_to=1000,light_max_idle_to=1000,inactive_to=2592000000,sensing_to=0,locating_to=0,motion_inactive_to=2592000000,idle_after_inactive_to=2592000000,quick_doze_delay_to=2592000000,idle_to=1000,max_idle_to=1000,idle_factor=1.0,min_time_to_alarm=30000"