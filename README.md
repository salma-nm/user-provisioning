# Linux User Provisioning Script

Automates Linux user account creation from a CSV file.

## What it does
- Reads users from users.csv
- Creates user accounts automatically
- Creates and assigns groups
- Sets passwords
- Forces password change on first login
- Logs all actions to provision.log

## How to run
chmod +x provision_users.sh
sudo ./provision_users.sh

## CSV format
username,group,password,expiry_date

## Environment
- OS: Amazon Linux 2023 / RHEL 9
- Shell: Bash

## Skills demonstrated
- Bash scripting
- Linux user management
- Group management
- File processing
- System administration
