#!/bin/bash

echo "=== LAST-MINUTE PRINT RESCUE TESTS ==="

# Compile the C program
gcc main.c -o print_rescue

if [ $? -ne 0 ]; then
    echo "FAIL: Compilation error"
    exit 1
fi

echo "PASS: Compilation successful"

# Test 1: Normal input
output=$(echo -e "20\n10\n1\n10" | ./print_rescue)

if echo "$output" | grep -q "Estimated waiting time"; then
    echo "PASS: Normal calculation"
else
    echo "FAIL: Normal calculation"
fi

# Test 2: Invalid negative input
output=$(echo -e "-5" | ./print_rescue)

if echo "$output" | grep -q "Invalid input"; then
    echo "PASS: Negative input validation"
else
    echo "FAIL: Negative input validation"
fi

echo "=== TESTING FINISHED ==="
