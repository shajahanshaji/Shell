Execute_rm() {
    if [ -z "$1" ]; then
        echo "Error: No file specified for removal."
        return 1
    fi
    rm "$1"
    echo "File '$1' removed."
}

Execute_cp() {
    if [ -z "$1" ] || [ -z "$2" ]; then
        echo "Error: Source and destination files must be specified."
        return 1
    fi
    cp "$1" "$2"
    echo "File '$1' copied to '$2'."
}

Execute_cat() {
    if [ -z "$1" ]; then
        echo "Error: No file specified."
        return 1
    fi
    cat "$1"
}

Execute_mv() {
    if [ -z "$1" ] || [ -z "$2" ]; then
        echo "Error: Source and destination file must be specified."
        return 1
    fi
    mv "$1" "$2"
    echo "File '$1' moved/renamed to '$2'."
}

Execute_cmp() {
    if [ -z "$1" ] || [ -z "$2" ]; then
        echo "Error: Two files must be specified for comparison."
        return 1
    fi
    cmp "$1" "$2"
}

Execute_wc() {
    if [ -z "$1" ]; then
        echo "Error: No file specified."
        return 1
    fi
    wc "$1"
}

Execute_split() {
    if [ -z "$1" ] || [ -z "$2" ]; then
        echo "Error: Input file and prefix for split must be specified."
        return 1
    fi
    split "$1" "$2"
    echo "File '$1' split into smaller files with prefix '$2'."
}

Execute_diff() {
    if [ -z "$1" ] || [ -z "$2" ]; then
        echo "Error: Two files must be specified for comparison."
        return 1
    fi
    diff "$1" "$2"
}

echo "Choose a command to execute:"
echo "1) rm"
echo "2) cp"
echo "3) cat"
echo "4) mv"
echo "5) cmp"
echo "6) wc"
echo "7) split"
echo "8) diff"
echo "9) Exit"

while true; do
    read -p "Enter your choice (1-9): " choice
    case $choice in

    1)
        read -p "Enter file to remove: " file
        Execute_rm "$file"
        ;;

    2)
        read -p "Enter source file: " src
        read -p "Enter destination file: " dest
        Execute_cp "$src" "$dest"
        ;;

    3)
        read -p "Enter file to display: " file
        Execute_cat "$file"
        ;;

    4)
        read -p "Enter source file: " src
        read -p "Enter destination file: " dest
        Execute_mv "$src" "$dest"
        ;;

    5)
        read -p "Enter first file to compare: " file1
        read -p "Enter second file to compare: " file2
        Execute_cmp "$file1" "$file2"
        ;;

    6)
        read -p "Enter file to count words, lines and characters: " file
        Execute_wc "$file"
        ;;

    7)
        read -p "Enter file to split: " file
        read -p "Enter prefix for split file: " prefix
        Execute_split "$file" "$prefix"
        ;;

    8)
        read -p "Enter first file for diff: " file1
        read -p "Enter second file for diff: " file2
        Execute_diff "$file1" "$file2"
        ;;

    9)
        echo "Exiting."
        break
        ;;

    *)
        echo "Invalid choice. Please select a number between 1 and 9."
        ;;
    esac
done