#!/bin/bash

CSV_FILE="/home/ec2-user/projects/user-provisioning/users.csv"
LOGFILE="/home/ec2-user/projects/user-provisioning/provision.log"
DATE=$(date '+%Y-%m-%d %H:%M:%S')

echo "========================================" >> $LOGFILE
echo "  User Provisioning Report: $DATE" >> $LOGFILE
echo "========================================" >> $LOGFILE

while IFS=',' read -r username group password expiry; do

    # Create group if not exists
    groupadd "$group" 2>/dev/null

    # Create user
    useradd -m -G "$group" -e "$expiry" "$username" 2>/dev/null

    # Set password
    echo "$username:$password" | chpasswd

    # Force password change on first login
    chage -d 0 "$username"

    echo "[OK] Created → User: $username | Group: $group | Expiry: $expiry"
    echo "[OK] Created → User: $username | Group: $group | Expiry: $expiry" >> $LOGFILE

done < "$CSV_FILE"

echo "" >> $LOGFILE
echo "========================================" >> $LOGFILE
echo "[DONE] User provisioning complete!"
