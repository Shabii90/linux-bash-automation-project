#!/bin/bash
set -e

# Check if running as :contentReference[oaicite:5]{index=5} privileges)
if [ "$(id -u)" -ne 0 ]; then
  echo "This script must run with admin privileges. Re-running with sudo..."
  exec sudo "$0" "$@"
fi

echo "1) Removing unused dependencies..."
apt -y autoremove

echo "2) Updating software database (package lists)..."
apt update

echo "3) Upgrading the entire system..."
apt -y full-upgrade

echo "Done."
