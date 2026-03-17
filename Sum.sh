#!/bin/bash

# Define the number
num="12345"
sum=0

# Loop through each digit and add it to the sum
for ((i=0; i<${#num}; i++)); do
    ((sum += ${num:i:1}))
done

echo "The sum of the digits is: $sum"
