#!/bin/bash
# Author: Ashayyappa (24BCY10020)
# ------------------------------------------------------------
# 02-packages.sh
# Detects the host Linux distribution, selects the appropriate
# package manager, checks whether VLC is installed and prints its
# exact version. A case statement then prints short philosophy notes
# for four well‑known FOSS tools.
# ------------------------------------------------------------

# Function to detect distro and set package manager variables.
detect_distro() {
    if [ -f /etc/os-release ]; then
        . /etc/os-release
        case "$ID" in
            ubuntu|debian)
                pkg_manager="dpkg"
                pkg_query="dpkg -s"
                vlc_pkg="vlc"
                ;;
            fedora|centos|rhel)
                pkg_manager="rpm"
                pkg_query="rpm -q"
                vlc_pkg="vlc"
                ;;
            arch)
                pkg_manager="pacman"
                pkg_query="pacman -Qi"
                vlc_pkg="vlc"
                ;;
            *)
                pkg_manager="unknown"
                pkg_query=""
                vlc_pkg="vlc"
                ;;
        esac
    else
        pkg_manager="unknown"
        pkg_query=""
        vlc_pkg="vlc"
    fi
}

detect_distro

printf "================================================================================\n"
printf "                   Vlc AUDIT - PACKAGE INSPECTOR                 \n"
printf "================================================================================\n"

# Check installation status.
if [ "$pkg_manager" = "dpkg" ]; then
    if dpkg -s "$vlc_pkg" >/dev/null 2>&1; then
        status="INSTALLED"
        version=$(dpkg -s "$vlc_pkg" | awk -F': ' '/Version/ {print $2}')
    else
        status="NOT INSTALLED"
        version="N/A"
    fi
elif [ "$pkg_manager" = "rpm" ]; then
    if rpm -q "$vlc_pkg" >/dev/null 2>&1; then
        status="INSTALLED"
        version=$(rpm -q --queryformat '%{VERSION}-%{RELEASE}' "$vlc_pkg")
    else
        status="NOT INSTALLED"
        version="N/A"
    fi
elif [ "$pkg_manager" = "pacman" ]; then
    if pacman -Qi "$vlc_pkg" >/dev/null 2>&1; then
        status="INSTALLED"
        version=$(pacman -Qi "$vlc_pkg" | awk -F': ' '/Version/ {print $2}')
    else
        status="NOT INSTALLED"
        version="N/A"
    fi
else
    status="UNKNOWN (unsupported distro)"
    version="N/A"
fi

printf "Status: %s is %s on this %s system.\n" "$vlc_pkg" "$status" "${ID:-unknown}"
printf "Version: %s\n" "$version"
printf "--------------------------------------------------------------------------------\n"
printf "FOSS Philosophy Notes:\n"

# Case statement for philosophy notes.
case "$vlc_pkg" in
    vlc)
        note_vlc="VLC embodies the principle of universal access to media without DRM restrictions."
        ;;
esac

# Additional tools.
note_git="Git enables collaborative development while keeping history transparent."
note_gcc="GCC provides a free, high‑performance compiler suite for all architectures."
note_ffmpeg="FFmpeg offers a powerful, open codec library that respects user freedom."

printf " - VLC: %s\n" "$note_vlc"
printf " - Git: %s\n" "$note_git"
printf " - GCC: %s\n" "$note_gcc"
printf " - FFmpeg: %s\n" "$note_ffmpeg"
printf "================================================================================\n"
