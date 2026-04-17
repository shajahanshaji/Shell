echo "Enter Size"
read n
echo "Enter $n numbers:"
i=1
max=0
while [ $i -le $n ]
do
    echo -n "Enter number $i: "
    read num

    if [ "$num" -gt "$max" ]
    then
        max=$num
    fi

    i=$((i + 1))
done
echo ""
echo "Largest value among the given numbers is: $max"