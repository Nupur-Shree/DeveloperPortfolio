#!/bin/bash

echo "=================================="
echo "       SIMPLE CALCULATOR"
echo "=================================="

read -p "Enter first number: " num1
read -p "Enter operator (+, -, *, /): " operator
read -p "Enter second number: " num2

if ! [[ "$num1" =~ ^-?[0-9]+$ && "$num2" =~ ^-?[0-9]+$ ]]; then
    echo "Error: Please enter valid integers."
    exit 1
fi

case "$operator" in
    +) result=$((num1 + num2)) ;;
    -) result=$((num1 - num2)) ;;
    '*') result=$((num1 * num2)) ;;
    /)
        if [ "$num2" -eq 0 ]; then
            echo "Error: Division by zero is not allowed."
            exit 1
        fi
        result=$((num1 / num2))
        ;;
    *)
        echo "Error: Invalid operator."
        exit 1
        ;;
esac

echo "Result: $result"
