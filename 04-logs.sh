#!/bin/bash
# Author: Ashayyappa (24BCY10020)
# ------------------------------------------------------------
# 04-logs.sh
# Analyzes a VLC log file for a user‑supplied keyword.
# The script counts how many times the keyword appears and
# prints the last five matching lines.
# ------------------------------------------------------------

# Usage check.
if [ $# -lt 2 ]; then
    echo "Usage: $0 <log_file> <keyword>"
    exit 1
fi

log_file="$1"
keyword="$2"

# Suggest a realistic VLC log location (comment for documentation).
# Typical VLC logs can be found under /var/log/vlc/ or in the user's
# home directory as ~/.config/vlc/vlc.log

# Initialize counter and an array to hold matching lines.
match_count=0
declare -a matches

# Read the log file line by line.
while IFS= read -r line; do
    if [[ "$line" == *"$keyword"* ]]; then
        ((match_count++))
        matches+=("$line")
    fi
done < "$log_file"

printf "================================================================================\n"
printf "                   Vlc AUDIT - LOG FILE ANALYZER                \n"
printf "================================================================================\n"
printf "Log file examined: %s\n" "$log_file"
printf "Keyword searched: %s\n" "$keyword"
printf "Total matches found: %d\n" "$match_count"
printf "--------------------------------------------------------------------------------\n"

# Print the last five matches, if any.
if [ "$match_count" -gt 0 ]; then
    printf "Last 5 matching entries:\n"
    # Use tail to get the last five elements of the array.
    for entry in "${matches[@]: -5}"; do
        echo "$entry"
    done
else
    printf "No matching entries found.\n"
fi

printf "================================================================================\n"
