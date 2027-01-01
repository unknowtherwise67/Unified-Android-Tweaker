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

ui_print "- Completed."

# Completions.
ui_print ""
ui_print "- Root Module and its files and scripts installations and executions are completed."
ui_print "- You may need to REBOOT/RESTART the Device for effects."
ui_print ""