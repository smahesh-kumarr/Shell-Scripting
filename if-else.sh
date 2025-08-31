#! /bin/bash

a=4
b=5

if  [ $a -lt $b ]; then 
     echo "$a is lesser than $b"
else 
     echo "$b is lesser than $a"
fi


if [ $a != 4 ]; then 
   echo "Same"
else
   echo "Different"
fi 

