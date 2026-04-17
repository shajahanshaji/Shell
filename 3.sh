demo_pipe() {
    echo "Using pipe to pass the output of one command to another."
    echo "Listing files in current directory and counting them:"
    ls -l | wc -l
    echo "" 
}

demo_redirect() {
    echo "Using redirection to save the output of a command to a file."
    echo "Listing files in current directory and saving to files_list.txt:"
    ls -l > files_list.txt
    echo "Output has been saved to 'files_list.txt'."
    echo "" 
}

demo_input_redirect() {
    echo "Using input redirection to feed input into a command from a file."
    echo "Displaying contents of 'files_list.txt' using input redirection:"
    cat < files_list.txt
    echo "" 
}

demo_tee() {
    echo "Using tee to redirect output to both a file and the terminal."
    echo "Listing files in current directory and saving output to files_list_tee.txt:"
    ls -l | tee files_list_tee.txt
    echo "Output has been saved to 'files_list_tee.txt' and displayed on the terminal."
    echo "" 
}

echo "Choose a demo to run:"
echo "1) Pipe (|)"
echo "2) Output Redirection (>)"
echo "3) Input Redirection (<)"
echo "4) Tee Command"
echo "5) Exit"

while true; do
    read -p "Enter your choice (1-5): " choice

    case $choice in
        1)demo_pipe
          ;;
        2)demo_redirect
          ;;
        3)demo_input_redirect
          ;;
        4)demo_tee
          ;;
        5)echo "Exiting."
          break
          ;;
        *)echo "Invalid choice. Please select a number between 1 and 5."
          ;;
    esac
done