#!/bin/bash

echo "=========================="
echo "   PERSONAL PROFILE"
echo "=========================="

sleep 1

read -p "Enter your name: " name
read -p "Enter your country: " country
read -p "Enter your profession: " profession

echo ""
echo "Generating your profile..."

sleep 2

echo ""
echo "=========================="
echo "      YOUR PROFILE"
echo "=========================="

echo "Name: $name"
echo ""
echo "Country: $country"
echo ""
echo "Profession: $profession"

echo ""
echo "Profile generated successfully!"
