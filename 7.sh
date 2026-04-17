echo -n "Enter a numbers: "
read n
g=$n
s=0
while [ $n -gt 0 ]
do
    p=$(( n % 10 ))
    s=$(( s + p ))
    n=$(( n / 10 ))
done
echo "Sum of digits of $g is: $s"