#!/bin/bash

name="Felix"
age="50yrs"
profession="Devops"

echo "name: $name"
echo "age: $age"
echo "progession: $profession"

echo ""
read -p "What's your username? " username
sleep 2
read -p "What's your country?" country
echo ""
sleep 2
echo "Hello! $username"
sleep 2
echo "You are from $country"

