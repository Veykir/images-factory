#!/usr/bin/env bash
set -Eeuo pipefail

echo "Cleaning Ubuntu image..."

cloud-init clean --logs --machine-id

if [[ -x /root/.cargo/bin/rustup ]]; then
  /root/.cargo/bin/rustup self uninstall -y || true
fi

rm -rf \
  /root/.cargo \
  /root/.rustup \
  /root/.cache

rm -f /etc/ssh/ssh_host_*

truncate -s 0 /etc/machine-id
rm -f /var/lib/dbus/machine-id

rm -rf /tmp/*
rm -rf /var/tmp/*

rm -f /root/.bash_history
find /home -name .bash_history -type f -delete

find /root/.local -type d -name __pycache__ -prune -exec rm -rf {} + 2>/dev/null || true

find /var/log -type f -exec truncate -s 0 {} \;

apt-get autoremove --purge -y
apt-get clean
rm -rf /var/lib/apt/lists/*

rm -rf /var/lib/cloud/instances/*
rm -rf /var/lib/cloud/sem/*
rm -f /var/log/cloud-init*.log

rm -f /var/lib/dhcp/*.leases

sync

echo "Ubuntu image cleanup completed."
