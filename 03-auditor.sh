#!/bin/bash
# Author: Ashayyappa (24BCY10020)
# ------------------------------------------------------------
# 03-auditor.sh
# Audits a set of critical directories, including VLC‑specific
# locations. For each existing directory it reports size (in bytes),
# permission bits, and owner using awk to format the output into
# clean columns.
# ------------------------------------------------------------

# Base directories common to most Linux systems.
dirs=(
    "/etc"
    "/var/log"
    "/usr/share"
    "/var/lib"
)

# Append VLC‑specific directories dynamically.
dirs+=("/etc/vlc")
dirs+=("/usr/share/vlc")

printf "================================================================================\n"
printf "                   Vlc AUDIT - DISK AND PERMISSION AUDITOR       \n"
printf "================================================================================\n"
printf "%‑30s %‑12s %‑10s %s\n" "Directory" "Size(Bytes)" "Perms" "Owner"
printf "--------------------------------------------------------------------------------\n"

for dir in "${dirs[@]}"; do
    if [ -d "$dir" ]; then
        # Use stat to get size, permissions and owner.
        # %s = total size in bytes, %A = access rights in symbolic form, %U = user name.
        info=$(stat -c "%s %A %U %n" "$dir")
        # Pipe to awk to align columns.
        echo "$info" | awk '{printf "%‑30s %‑12s %‑10s %s\n", $4, $1, $2, $3}'
    else
        printf "%‑30s %‑12s %‑10s %s\n" "$dir" "N/A" "N/A" "N/A"
    fi
done

printf "================================================================================\n"
