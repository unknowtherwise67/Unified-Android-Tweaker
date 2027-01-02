## INTRODUCTIONS:
# Unified-Android-Tweaker:
- An Android All-In-One, Universal, Customized Mods and Tweaks Root Module. Install, Reboot and Forget.
- Feature:
- Fine-tune Android System/User/Kernel Settings, Tunables and Parameters (User modifiable and configurable).
- Non-intrusive and systemless (Except system_settings.sh).
- Open-Source complilance.

# System-Thermal-Modifications:
- Force System to use OS Kernel-Based Thermal Managements System while maintain device hardware safety.

# System-CPU-Idle-States:
- Turn on and off of Device CPU Idle States (also called C2 State on computers, servers, etc), may can either fix shutterings and laggings or causing instability on some Android device/hardware.

# System-Userspace-LMKD-Modifications
- Userspace Low Memory Killer Daemon (modern LMKD) was the new memory management system and it rely on Pressure Stall Information, or PSI instead of traditional min_free to work with. By modify using system.prop, it can prevent apps, softwares and system from being killed at the cost of device/hardware experience being laggy when device/hardware RAM usages is critical.
- Use it only for Android device/hardware that doesn't had legacy LMK and is using modern LMKD, otherwise, expect problems.

## REQUIREMENTS/COMPATIBILITY:
- Android 6 and/or Above.
- Linux Kernel 3 and/or Above.
- UNLOCKED BOOTLOADER and Installed ROOT (Magisk - Version 20 and Above, KernelSU, etc).
- Zygisk or similar supports if its better (Optional).
- Knowledges of technologies and experiences.
- Should work and only on any Android platforms/devices (Emulators/Virtual may possible but functionals is not guaranteed).

## DISCLAMERS:
- Make use of the Root Modules at your own risks.
- Developers are does not take responsibility for what did you done.

## INSTALLATIONS:
1. Install in any Root like Magisk, KernelSU, etc.
2. Reboot.
5. Have fun. :)

## CAUTIONS:
- Don't install with any tweaks root modules as it can cause the conflicts.
- Advise you should check other root modules if they are causing problems/issues before try pointing out my Root Modules/Repos.

## TROUBLESHOOTS - IF PROBLEMS OCCURED:
### Hardware Buttons Methods:
- Turn off the device, keep holding power button until it bootup - show the device's logo twice and all Root Module will be automatically removed/disabled by Root (Magisk, KernelSU, etc).
### By ADB and Fastboot Commands:
1. Get the stock "boot.img" from Android Firmware of your device are currently using it.
2. Reboot to Fastboot/Bootloader Mode and do "fastboot flash boot <the boot.img> to "Boot" partition, or use Recovery Mode that allow to install it.
3. Reboot and to Setting, enable Developers Option, USB Debugging and Rooted Debugging.
4. Open and use ADB/Fastboot Command/Terminal or any shell command apps with ADB capability.
5. Enter "adb root" and "adb shell"
6. Enter "cd /data/adb"
7. Enter "ls"
8. Enter "rm -r <enter_the_module_folder_if_it's_there> to execute the removal command of that designated folders, including any items in it.
9. Reboot to Fastboot/Bootloader or Recovery Mode and reflash the Root Tool then reboot and see the result.

## NOTES:
- If you do like my work, buy me a coffee or donate and I'll thank you later. :D
- I will try to keep module up-to-date as possible and you can support if you want.
- You are free to fork the repository, but please MAKE SURE to add CREDITS or get rekt and don't forget to extract any archives that may necessary if you going to do things.

## Credits:
- [tytydrago](https://github.com/tytydraco): KTweak.
- [topjohnwu](https://github.com/topjohnwu): MagiskROOT, Zygisk, Root Module Platforms, SuperUser and MagiskBOOT.
- [tiann](https://github.com/tiann): KernelSU ROOT and other features from Magisk.
- [osm0sis](https://github.com/osm0sis): Installable ZIPs and other stuffs.
- And to some unknows Chinese users/persons or whoever it is for the "thermal" source codes and files.

- Since 8/30/2024