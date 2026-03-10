



#!/bin/bash

OUTPUT="security_report.txt"
exec > $OUTPUT

echo "===== SECURITY AUDIT REPORT ====="
echo "Date: $(date)"
echo

echo "Failed Login Attempts:"
grep "Failed password" /var/log/auth.log 2>/dev/null | tail
echo

echo "Users with Sudo Privileges:"
getent group sudo
echo

echo "Firewall Status:"
sudo ufw status 2>/dev/null
echo

echo "Open Ports:"
ss -tuln
echo

echo "World Writable Files (Security Risk):"
find / -type f -perm -0002 2>/dev/null | head
echo

echo "================================="
