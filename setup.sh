#!/bin/bash

# This script creates multiple users based on an array of usernames.
#
# Username array
usernames=("TJ" "Daneo" "Gia")

# create the users by looping through the array
for username in "${usernames[@]}"
do
    sudo rm -rf "/home/$username"

    sudo userdel "$username"

    sudo useradd -m "$username"
done
sudo mkdir /home/TJ/homework
sudo mkdir /home/Daneo/homework
sudo mkdir /home/Gia/homework
sudo mkdir /home/TJ/projects
sudo mkdir /home/Daneo/projects
sudo mkdir /home/Gia/projects
sudo touch /home/TJ/homework/homework1
echo "My Answers" > /home/TJ/homework/homework1
ln /home/TJ/homework/homework1 /home/Daneo/homework/homework1 
echo "Successfully created users"