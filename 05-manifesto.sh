#!/bin/bash
# Author: Ashayyappa (24BCY10020)
# ------------------------------------------------------------
# 05-manifesto.sh
# Interactive script that asks the user three questions and
# builds a short manifesto paragraph. The paragraph is appended
# to a text file named after the current user.
# ------------------------------------------------------------

# Prompt 1: Favorite FOSS project.
read -p "What is your favorite free/open‑source software project? " fav_project

# Prompt 2: Why does open source matter to you?
read -p "Why does open source matter to you? " why_os

# Prompt 3: What is your personal contribution goal for the next year? "
read -p "What is your personal contribution goal for the next year? " goal

# Construct the manifesto paragraph.
manifesto="As a passionate advocate of free software, I admire $fav_project because $why_os. In the coming year, I aim to $goal, thereby contributing to the vibrant FOSS ecosystem."

# Define the output file name based on the current user.
output_file="${USER}_manifesto.txt"

# Append the paragraph to the file, creating it if it does not exist.
echo "$manifesto" >> "$output_file"

printf "Manifesto saved to %s\n" "$output_file"
