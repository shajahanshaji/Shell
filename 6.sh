echo "Enter the name of Directory!"
read dir_name

if [ -d "$dir_name" ]; then
    echo "$dir_name Directory Exists"
    find "$dir_name" -type f -size 0 -delete
    echo "Zero sized files are successfully deleted"
else
    echo "$dir_name does not exist"
fi