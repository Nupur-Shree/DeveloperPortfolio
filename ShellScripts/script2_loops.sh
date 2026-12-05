num=1
count=0

while [ $count -lt 5 ]; do
    echo " 2^$count = $num"
    num=$(( num * 2 ))
    count=$((count + 1 ))

done

echo ""

echo  "--- Even / Odd check for 1 to 10 ---"

for n in {1..10}; do
   if [ $(( n % 2 )) -eq 0 ]; then
        echo " $n is even "
   else
        echo " $n is odd "
   fi
done
