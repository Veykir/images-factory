#!/usr/bin/env bash
set -Eeuo pipefail

echo "Cleaning Ubuntu image..."

rm -f /etc/ssh/ssh_host_*

rm -rf /tmp/*
rm -rf /var/tmp/*

rm -f /root/.bash_history
find /home -name .bash_history -type f -delete

apt-get clean
rm -rf /var/lib/apt/lists/*

sync

echo "Ubuntu image cleanup completed."
