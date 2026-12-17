#!/usr/bin/env bash
# Display disk usage in a readable format.
set -euo pipefail

echo "Disk usage report — $(date)"
df -h
