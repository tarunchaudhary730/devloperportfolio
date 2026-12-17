#!/usr/bin/env bash
# Make a timestamped backup of one file.
set -euo pipefail

if [[ $# -ne 1 ]]; then
  echo "Usage: $0 <file-path>" >&2
  exit 1
fi

source_file=$1
if [[ ! -f "$source_file" ]]; then
  echo "Error: '$source_file' is not a regular file." >&2
  exit 1
fi

backup_dir="backups"
mkdir -p "$backup_dir"
timestamp=$(date +"%Y%m%d_%H%M%S")
filename=$(basename "$source_file")
destination="${backup_dir}/${filename}.${timestamp}.bak"

cp -- "$source_file" "$destination"
echo "Backup created: $destination"
