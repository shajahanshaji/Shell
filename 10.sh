if [ -z "$1" ]
then
    echo "Please provide a number as an argument."
    exit 1
fi

number=$1

echo "Multiplication Table for $number:"

for ((i=1; i<=16; i++))
do
    result=$((number * i))
    echo "$number x $i = $result"
done