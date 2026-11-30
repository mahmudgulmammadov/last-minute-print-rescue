#!/bin/bash

echo "=== LAST-MINUTE PRINT RESCUE TESTS ==="

# Compile the C program
if ! gcc main.c -o print_rescue -lm; then
    echo "FAIL: Compilation error"
    exit 1
fi

echo "PASS: Compilation successful"

# Function for tests that should succeed
test_success() {
    name="$1"
    input="$2"
    expected="$3"

    output=$(printf "%b" "$input" | ./print_rescue 2>&1)
    status=$?

    if [ "$status" -eq 0 ] && echo "$output" | grep -Fq "$expected"; then
        echo "PASS: $name"
    else
        echo "FAIL: $name"
        echo "$output"
        exit 1
    fi
}

# Function for tests that should reject input
test_failure() {
    name="$1"
    input="$2"
    expected="$3"

    output=$(printf "%b" "$input" | ./print_rescue 2>&1)
    status=$?

    if [ "$status" -ne 0 ] && echo "$output" | grep -Fq "$expected"; then
        echo "PASS: $name"
    else
        echo "FAIL: $name"
        echo "$output"
        exit 1
    fi
}

# Successful calculations
test_success "SAFE status" "20\n10\n1\n10\n" "STATUS: SAFE"
test_success "RISKY status" "20\n10\n1\n4\n" "STATUS: RISKY"
test_success "TOO LATE status" "20\n10\n1\n2\n" "STATUS: TOO LATE"
test_success "Zero pages" "0\n10\n0\n2\n" "STATUS: SAFE"

# Invalid inputs
test_failure "Negative pages" "-5\n" "Invalid input"
test_failure "Zero printer speed" "20\n0\n" "Invalid printer speed"
test_failure "Text instead of number" "abc\n" "Invalid input"
test_failure "Infinite pages" "inf\n" "Invalid input"
test_failure "NaN pages" "nan\n" "Invalid input"

echo "=== ALL TESTS PASSED ==="
