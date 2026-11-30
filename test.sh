#!/bin/bash

echo "=== LAST-MINUTE PRINT RESCUE TESTS ==="

# Compile the C program
if ! gcc main.c -o print_rescue; then
    echo "FAIL: Compilation error"
    exit 1
fi

echo "PASS: Compilation successful"

# Test 1: Normal calculation
output=$(printf "20\n10\n1\n10\n" | ./print_rescue)

if echo "$output" | grep -q "Estimated waiting time: 3.00 minutes"; then
    echo "PASS: Normal calculation"
else
    echo "FAIL: Normal calculation"
    exit 1
fi

# Test 2: Negative input
output=$(printf "%s\n" "-5" | ./print_rescue 2>&1)
status=$?

if [ "$status" -ne 0 ] && echo "$output" | grep -q "Invalid input"; then
    echo "PASS: Negative input validation"
else
    echo "FAIL: Negative input validation"
    exit 1
fi

echo "=== ALL TESTS PASSED ==="
