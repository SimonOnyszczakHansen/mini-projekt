#!/bin/bash

if [ "$EUID" -ne 0 ]; then
	echo "please run as sudo"
	exit 1
fi

while true; do
	echo "==== USER MANAGEMENT ===="
	echo "1) Create user"
	echo "2) Delete user "
	echo "3) check if user exists"
	echo "4) list all users"
	echo "5) exit"
	echo ""
	read -p "Enter an option: " choice

  case $choice in
	1) 
	read -p "Enter username: " username
	if id "$username" &>/dev/null; then
		echo "User already exists"
	else 
		useradd -m "$username"
		passwd "$username"
		echo "User '$username' created"
	fi

  	;;
	2)
	read -p "Enter username to delete: " username
	  if  id "$username" &>/dev/null; then
		userdel -r "$username"
		echo "User '$username' deleted"
	  else 
		echo "User does not exist"
	  fi
	;;
	3)
	read -p "Enter username: " username
	  if id "$username" &>/dev/null; then
		echo "User '$username' exists"
	  else 
		echo "User '$username' does not exist"
	  fi
	;;
	4)
		echo "====USERS===="
		cut -d: -f1 /etc/passwd
	;;
	5)
		echo "Goodbye :("
		exit 0
	;;
	*)
		echo "Invalid option"
esac

  echo ""
done
