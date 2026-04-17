#!/bin/bash

echo "=============================="
echo "      SYSTEM INFORMATION      "
echo "=============================="

echo "Current Shell          : $SHELL"
echo "Home Directory         : $HOME"
echo "Operating System Type  : $(uname -a)"
echo "Path Setting           : $PATH"
echo "Working Directory      : $(pwd)"

echo ""
echo "=============================="
echo "   USER INFORMATION"
echo "=============================="

echo "Logged Users Count     : $(who | wc -l)"

echo ""
echo "Available Shell        : $SHELL"

echo ""
echo "=============================="
echo "     CPU INFORMATION"
echo "=============================="

wmic cpu get name

echo ""
echo "=============================="
echo "    MEMORY INFORMATION"
echo "=============================="

# Physical Memory (MB)
total=$(systeminfo | grep "Total Physical Memory" | awk -F: '{print $2}' | tr -d ' ,MB')
free=$(systeminfo | grep "Available Physical Memory" | awk -F: '{print $2}' | tr -d ' ,MB')
used=$((total - free))

# Swap Memory (Virtual Memory → GB)
swap=$(systeminfo | grep "Virtual Memory: Max Size" | sed 's/[^0-9]//g')
swap_gb=$((swap / 1024))

echo "Total Memory           : ${total} MB"
echo "Used Memory            : ${used} MB"
echo "Free Memory            : ${free} MB"
echo "Swap Memory            : ${swap_gb} GB"