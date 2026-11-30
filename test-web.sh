#!/bin/bash

set -e

echo "=== PRINT RESCUE WEB TESTS ==="

# Check Python syntax
python -m py_compile server.py
echo "PASS: Python syntax"

# Check that the HTML file exists
if [ ! -f index.html ]; then
    echo "FAIL: index.html not found"
    exit 1
fi

echo "PASS: HTML file exists"

# Check that the server contains the expected endpoints
grep -q 'def do_GET' server.py
grep -q 'def do_POST' server.py
grep -q '"/calculate"' server.py

echo "PASS: Web endpoints exist"

echo "=== ALL WEB TESTS PASSED ==="