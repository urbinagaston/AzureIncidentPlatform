#!/usr/bin/env bash
set -euo pipefail

echo "=== HOST & UPTIME ==="
hostname -f || hostname
uptime

echo -e "\n=== MEMORY & OOM ==="
free -h
dmesg -T 2>/dev/null | grep -iE 'killed process|out of memory' | tail -n 10 || true

echo -e "\n=== DISK & INODES ==="
df -hT -x tmpfs -x devtmpfs
df -i -x tmpfs -x devtmpfs

echo -e "\n=== SYSTEMD FAILED UNITS ==="
systemctl --failed --no-pager || true

echo -e "\n=== NETWORK & DNS ==="
ss -tulnp 2>/dev/null || true
getent hosts example.com || true

echo -e "\n=== RECENT ERRORS (JOURNALD) ==="
journalctl -p err -n 30 --no-pager 2>/dev/null || true
