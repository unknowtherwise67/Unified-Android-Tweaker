# Log the date and time.
echo "- Time of execution: $(date)"

# Installations.
ui_print ""
ui_print "- MAKE USE OF THE ROOT MODULE AT YOUR OWN RISKS."
ui_print "- DEVELOPERS ARE NOT TOOK RESPONSIBILITY FOR WHAT HAPPENED ONLY IF IS YOUR FAULTS."
ui_print "- Preparing..."
ui_print "- Installing..."

# Setting Permissions
set_perm_recursive "$MODPATH" 0 0 0755 0644
set_perm "$MODPATH/service.sh" 0 0 0755
set_perm "$MODPATH/system.prop" 0 0 0755
set_perm "$MODPATH/system_settings.sh" 0 0 0755
set_perm "$MODPATH/system_kernel.sh" 0 0 0755
set_perm "$MODPATH/system_cpu_idle_states.sh" 0 0 0755
set_perm "$MODPATH/system_memory_bus_bandwidth.sh" 0 0 0755
set_perm "$MODPATH/system_governors.sh" 0 0 0755
set_perm "$MODPATH/system_cpu_gpu_power.sh" 0 0 0755

# ZRAM/Swap Virtual Memory.
# User Configurable.
# ZRAM Size as a percentage of total device RAM.
# Default: 100 (equal to total device RAM).
# Set to 0 to completely disable ZRAM.
# To modify, Unpack it.
# Then Repack as ZIP file extension when done.
ZRAM_PERCENT=100

# ZRAM Compression Algorithm (e.g., lz4, zstd, lzo, lzo-rle, deflate).
# Leave empty ("") to keep the system's default/untouched compression algorithm.
# If the specified algorithm is not supported/or found by the system kernel.
# It will fall backto the first available algorithm detected.
ZRAM_ALGO=""

# Installations.
ui_print ""
case "$ZRAM_PERCENT" in
    ''|*[!0-9]*)
        ui_print "! Invalid ZRAM Configured Settings ('$ZRAM_PERCENT'), Setting back to 100%..."
        ZRAM_PERCENT=100
        ;;
esac
TARGET_SERVICE="$MODPATH/service.sh"
TMP_SERVICE="${TARGET_SERVICE}.tmp"
if [ -f "$TARGET_SERVICE" ]; then
    awk -v pct="$ZRAM_PERCENT" -v algo="$ZRAM_ALGO" '
        /^ZRAM_PERCENT=/ { print "ZRAM_PERCENT=" pct; next }
        /^ZRAM_ALGO=/    { print "ZRAM_ALGO=\"" algo "\""; next }
        { print }
    ' "$TARGET_SERVICE" > "$TMP_SERVICE" && mv -f "$TMP_SERVICE" "$TARGET_SERVICE"
fi
ui_print "- Configured ZRAM Size: ${ZRAM_PERCENT}% of Device RAM."
if [ -z "$ZRAM_ALGO" ]; then
    ui_print "- Configured ZRAM Algorithm: Untouched (System Default)."
else
    ui_print "- Configured ZRAM Algorithm: $ZRAM_ALGO"
fi

# Android System Kernel Modifications.
ui_print ""
ui_print "- Fine-tunning Android System/User/Kernel settings, tunables and other parameters..."
sh $MODPATH/system_settings.sh
sh $MODPATH/system_governors.sh
sh $MODPATH/system_kernel.sh
sh $MODPATH/system_cpu_idle_states.sh
sh $MODPATH/system_memory_bus_bandwidth.sh
sh $MODPATH/system_cpu_gpu_power.sh
ui_print "- Completed."

# Completions.
ui_print ""
ui_print "- Root Module and its files and scripts installations and executions are completed."
ui_print "- Please REBOOT/RESTART the Device for effects."
ui_print ""