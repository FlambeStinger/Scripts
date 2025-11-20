#!/bin/sh

# Login Script
echo "Preparing to Install Potential Updates"
sudo apt-get update
sudo apt-get upgrade -y

flatpak update
echo "Finish Installing Updates"
sleep 1

echo "Starting Bluetooth"
sudo systemctl start bluetooth.service
rfkill unblock bluetooth
sleep 1
echo "Bluetooth Pairing Complete"
sleep 1
echo "Closing..."

<<Notes
"Determine if user has sudo privileges
IF User sudouser THEN proceed to run script
ELSE stop this script"
Notes
