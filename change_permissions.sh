#!/bin/bash

# Usage: ./change_permissions.sh [folder]
# If no folder provided, use current directory
DIR="${1:-.}"

if [ ! -d "$DIR" ]; then
  echo "Error: '$DIR' is not a directory." >&2
  exit 1
fi

# Loop through all objects in the folder (non-recursive)
for item in "$DIR"/*; do
  # If the folder is empty, the glob stays literal; skip it safely
  [ -e "$item" ] || continue
  chmod 644 "$item"
done

echo "Done: set permissions to -rw-r--r-- (644) for all objects in '$DIR'."
