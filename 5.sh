#!/bin/bash

filter_grep() {
    echo "### grep : Search for a pattern in a file ###"
    read -p "Enter the file name to search: " file
    read -p "Enter the pattern to search for: " pattern

    if [ -f "$file" ]; then
        echo "Searching for '$pattern' in '$file':"
        grep "$pattern" "$file"
    else
        echo "File '$file' not found!"
    fi
    echo ""
}

filter_awk() {
    echo "### awk : Print column from a file ###"
    read -p "Enter the file name to process: " file
    read -p "Enter the column number to print: " column

    if [ -f "$file" ]; then
        echo "Displaying column $column from '$file':"
        awk -v col="$column" '{print $col}' "$file"
    else
        echo "File '$file' not found!"
    fi
    echo ""
}

filter_sed() {
    echo "### sed : Replace a pattern in a file ###"
    read -p "Enter the file name to modify: " file
    read -p "Enter the pattern to search for: " pattern
    read -p "Enter the replacement text: " replacement

    if [ -f "$file" ]; then
        echo "Replacing '$pattern' with '$replacement' in '$file':"
        sed -i "s/$pattern/$replacement/g" "$file"
        echo "Replacement done in '$file'"
    else
        echo "File '$file' not found!"
    fi
    echo ""
}

filter_cut() {
    echo "### cut : Extract field from a line of text ###"
    read -p "Enter the file name to process: " file
    read -p "Enter the delimiter: " delimiter
    read -p "Enter the field number to extract: " field

    if [ -f "$file" ]; then
        echo "Extracting field '$field' from '$file' using delimiter '$delimiter':"
        cut -d "$delimiter" -f "$field" "$file"
    else
        echo "File '$file' not found!"
    fi
    echo ""
}

echo "Choose a filter command to demonstrate:"
echo "1) Grep : Search for a Pattern"
echo "2) awk : Process text & print columns"
echo "3) sed : Replace a Pattern"
echo "4) cut : Extract fields"
echo "5) Exit"

while true; do
    read -p "Enter your choice (1-5): " choice

    case $choice in
        1) filter_grep ;;
        2) filter_awk ;;
        3) filter_sed ;;
        4) filter_cut ;;
        5) echo "Exiting."; break ;;
        *) echo "Invalid choice. Please select between 1 and 5." ;;
    esac
done