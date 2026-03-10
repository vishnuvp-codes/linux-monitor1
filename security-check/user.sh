#!/bin/bash

for user in user1 user2 user3
do
    sudo useradd -m $user
    echo "$user:Temp@123" | sudo chpasswd
    sudo chage -d 0 $user
    echo "$user created successfully"
done
