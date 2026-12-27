#!/usr/bin/env bash
set -Eeuo pipefail

export DEBIAN_FRONTEND=noninteractive

echo "Installing Ubuntu base packages..."

apt-get update

apt-get install -y --no-install-recommends \
  ca-certificates \
  curl \
  wget \
  unzip \
  tar \
  file \
  gpgv \
  python3 \
  python3-dev \
  python3-pip \
  python3-venv \
  build-essential \
  autoconf \
  automake \
  pkg-config \
  libfontconfig1-dev \
  libjpeg-dev \
  libusb-1.0-0-dev \
  cloud-init \
  qemu-guest-agent \
  openssh-server \
  sudo \
  cloud-guest-utils

curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y --default-toolchain stable

echo "Enabling services..."

if systemctl cat qemu-guest-agent.socket >/dev/null 2>&1; then
  systemctl enable qemu-guest-agent.socket
fi
systemctl enable ssh.service

mkdir -p /tmp/packages
chown "${PACKER_USERNAME}:${PACKER_USERNAME}" /tmp/packages
chmod 755 /tmp/packages

mkdir -p /tmp/licenses
chown "${PACKER_USERNAME}:${PACKER_USERNAME}" /tmp/licenses
chmod 755 /tmp/licenses

echo "Ubuntu base provisioning completed."
