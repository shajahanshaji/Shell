echo "Enter a string:"
read str

len=${#str}
flag=1

for ((i=0; i<len/2; i++))
do
    if [ "${str:$i:1}" != "${str:$((len-i-1)):1}" ]
    then
        flag=0
        break
    fi
done

if [ $flag -eq 1 ]
then
    echo "The string '$str' is a palindrome."
else
    echo "The string '$str' is not a palindrome."
fi