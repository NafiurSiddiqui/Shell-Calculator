#!/bin/bash

# For education only. Limitation of bash shell for matehmetic operation. Use Zshell for advanced and convenient mathemetic operation.
#echo "$#"
#echo "$@"
operator=$2
num1=$1
num2=$3
#-------CONDITIONS
#later on add checks after learning logic statement
# use bc expression for floating points
#else simple calc
#must be 3 values

# Version 1
#if [[-z "$num1"|| "$operator" || "$num2"]]; then
#  echo "Must provide values for calculation"
#  exit 1
#fi

#--- Version 2: using built-in variables and conditions
if [[ "$#" -eq 0 ]]; then
  echo "Must provide values for calculation"
  exit 1
fi


#the following produces error when you use * for multiplication. Since * is used for wildcard. In that case, you must surround it with a single quote like '*'. Which does not make sense but for the sake of learning.

#echo "Result: $[$num1 $operator $num2]"


#Moden syntax
#following produces error.
#result=$((num1 operator num2))

#following works but eval is dangerous to use for user input
#result=$(eval "echo \$(($num1 $operator $num2))")
#echo "Result:" $result
#echo "Result: $(($num1 $operator $num2))"

# v1 of printing the args..
#echo "$1, $2, $3"

#------ v2: using built-ins
#echo "values are: $@"

#Practice cases

case $2 in
 "+") echo "Addition: $((num1 + num2))";;
 "-") echo "Substraction:$((num1 - num2))";;
 "*") echo "Multiplication: $((num1 * num2))";;
 "/") echo "Division: $((num1 / num2))";;
 "%") echo "Modulus: $((num1 % num2))";;
  *) echo "Invalid Opeartor or surround * with quotes for multiplication "; exit 1 ;;  

esac
