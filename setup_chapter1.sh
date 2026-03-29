#!/bin/bash
# =================================================================
# pwrdwn-Security: RHCSA Chapter 1 Survival Lab Setup
# Purpose: Creates a messy environment for find/grep/tar practice
# =================================================================

LAB_DIR="$HOME/rhcsa_lab"

echo "--- pwrdwn-Security: Initializing Protocol ---"

# 1. Clean up old lab if it exists
rm -rf "$LAB_DIR"
mkdir -p "$LAB_DIR/data/logs"
mkdir -p "$LAB_DIR/config/secret"
mkdir -p "$LAB_DIR/backup"

# 2. Create files for GREP practice
echo "Port 22" > "$LAB_DIR/config/ssh_config"
echo "# Port 2222 - Emergency Only" >> "$LAB_DIR/config/ssh_config"
echo "ListenAddress 0.0.0.0" >> "$LAB_DIR/config/ssh_config"
echo "PermitRootLogin no" >> "$LAB_DIR/config/ssh_config"
echo "Error: Authentication failed for user 'guest'" > "$LAB_DIR/data/logs/auth.log"
echo "Warning: Disk space reaching 90%" >> "$LAB_DIR/data/logs/system.log"

# 3. Create a large file for FIND practice (5MB)
dd if=/dev/urandom of="$LAB_DIR/data/massive_binary.dat" bs=1M count=5 2>/dev/null

# 4. Create Hidden files and Links
touch "$LAB_DIR/.hidden_vault"
echo "pwrdwn_admin_pass" > "$LAB_DIR/config/secret/.key"
ln -s "$LAB_DIR/config/ssh_config" "$LAB_DIR/link_to_ssh"
ln "$LAB_DIR/config/ssh_config" "$LAB_DIR/hardlink_to_ssh"

# 5. Create "The Needle in the Haystack" (50 dummy logs)
for i in {1..50}; do 
    touch "$LAB_DIR/data/logs/log_server_$i.txt"
done

# 6. Add a special search target
echo "PW-FLAG{EXCELLENT_ADMIN}" > "$LAB_DIR/data/logs/log_server_37.txt"

echo "--- Protocol Complete ---"
echo "Lab Environment created at: $LAB_DIR"
echo "Ready for Chapter 1 Challenges."
