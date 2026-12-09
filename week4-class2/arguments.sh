#!/bin/bash

echo "Script name: $0"
echo "First argument: $1"
echo "Second argument: $2"
echo "Third argument: $3"
echo "All arguments: $@"
echo "Total arguments: $#"

echo""

username=$(whoami)

echo "My username is $username"
echo ""

today=$(date)

echo "Today's date is: $today"
echo ""
