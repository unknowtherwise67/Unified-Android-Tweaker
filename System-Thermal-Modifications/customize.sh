# Log the date and time
echo "- Time of execution: $(date)"

# Setting Permissions
set_perm_recursive "$MODPATH" 0 0 0755 0644
set_perm "$MODPATH/service.sh" 0 0 0755
set_perm "$MODPATH/system_thermal.sh" 0 0 0755

# Android System Kernel Modifications.
sh $MODPATH/system_settings.sh
sh $MODPATH/system_thermal.sh

# Completions
ui_print ""
ui_print "- Root Module and its files installation are completed."
ui_print "- Root Module parameters will be appiled on boot."
ui_print "- Please REBOOT/RESTART the Device for effects."
ui_print ""
ui_print "- ADDITIONAL NOTES:"
ui_print "- MAKE USE OF THE ROOT MODULE AT YOUR OWN RISKS."
ui_print "- DEVELOPERS ARE NOT TOOK RESPONSIBILITY FOR WHAT HAPPENED ONLY IF IS YOUR FAULTS."
ui_print ""