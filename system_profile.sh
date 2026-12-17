#!/usr/bin/env bash
# Prints a basic Linux system profile.
set -u

echo "===== SYSTEM PROFILE ====="
echo "Date: $(date)"
echo "User: $(whoami)"
echo "Host: $(hostname)"
echo "Working directory: $(pwd)"
echo
echo "===== KERNEL ====="
uname -a
echo
echo "===== OPERATING SYSTEM ====="
if [[ -r /etc/os-release ]]; then
  cat /etc/os-release
else
  echo "/etc/os-release not found"
fi
echo
echo "===== STORAGE ====="
df -h
echo
echo "===== MEMORY ====="
if command -v free >/dev/null 2>&1; then
  free -h
else
  echo "'free' command is not available"
fi
