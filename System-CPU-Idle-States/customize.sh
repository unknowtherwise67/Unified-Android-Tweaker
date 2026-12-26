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
set_perm "$MODPATH/system_cpu_idle_states.sh" 0 0 0755

# Android System Kernel Modifications.
ui_print ""
ui_print "- Fine-tunning Android System/User/Kernel settings, tunables and other parameters..."
sh $MODPATH/system_cpu_idle_states.sh
ui_print "- Completed."

# Completions.
ui_print ""
ui_print "- Root Module and its files and scripts installations and executions are completed."
ui_print "- You may need to REBOOT/RESTART the Device for effects."
ui_print ""