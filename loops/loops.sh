#! /bin/bash
for i in 1 2 2 3 4 5
do 
    echo "Number: $i"
done

echo "                          "

for i in {1..10}
do 
  echo "Number: $i"
done 


echo "                          "
for file in *.sh
do 
  echo "Script file: $file"
done 

echo "                          "
echo "While loop"
count=1 
while [ $count -le 10 ]
do 
   count=$((count+1))
   echo "Count: $count"
done
