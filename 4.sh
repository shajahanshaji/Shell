#!/bin/bash

display_date() {
    echo "### Current Date and Time ###"
    date
    echo ""
}

display_username() {
    echo "### Logged-in User ###"
    echo "Current user: $(whoami)"
    echo ""
}

display_files() {
    echo "### Files in Current Directory ###"
    ls -l
    echo ""
}

display_directories() {
    echo "### Directories in Current Directory ###"
    ls -d */
    echo ""
}

echo "Choose an option to display:"
echo "1) Current Date"
echo "2) Logged-in User"
echo "3) File Listing in Current Directory"
echo "4) Directories in Current Directory"
echo "5) Exit"

while true; do
    read -p "Enter your choice (1-5): " choice

    case $choice in
        1) display_date ;;
        2) display_username ;;
        3) display_files ;;
        4) display_directories ;;
        5) echo "Exiting."; break ;;
        *) echo "Invalid choice. Please select a number between 1 and 5." ;;
    esac
done