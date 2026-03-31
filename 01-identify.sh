#!/bin/bash
# Author: Ashayyappa (24BCY10020)
# ------------------------------------------------------------
# 01-identify.sh
# This script gathers basic system information useful for an
# open‑source audit. It prints the Linux distribution, kernel
# version, current user, home directory, system uptime and the
# current date/time. Finally it displays a static message that
# reminds the user of the freedoms granted by free software.
# ------------------------------------------------------------

# Extract distribution information from /etc/os-release.
if [ -f /etc/os-release ]; then
    # Source the file to get variables like PRETTY_NAME.
    . /etc/os-release
    distro="${PRETTY_NAME}"
else
    distro="Unknown Distribution"
fi

# Kernel version via uname.
kernel=$(uname -r)

# Current logged‑in user.
current_user=$(whoami)

# Home directory of the current user.
home_dir=$HOME

# System uptime in a human readable format.
# uptime -p prints "up X days, Y hours, Z minutes".
uptime_info=$(uptime -p)

# Current date and time in the required format.
current_date=$(date +"%a %b %d %Y %H:%M:%S %Z%z (Coordinated Universal Time)")

# Print a nicely formatted report.
printf "================================================================================\n"
printf "                   Vlc AUDIT - SYSTEM IDENTITY                    \n"
printf "================================================================================\n"
printf "Linux Distribution: %s\n" "$distro"
printf "Kernel Version:     %s\n" "$kernel"
printf "Current User:       %s\n" "$current_user"
printf "Home Directory:     %s\n" "$home_dir"
printf "System Uptime:      %s\n" "$uptime_info"
printf "Current Date/Time:  %s\n" "$current_date"
printf "--------------------------------------------------------------------------------\n"
printf "Message: This system runs on Open Source software, providing freedom to study, change, and distribute.\n"
printf "================================================================================\n"
