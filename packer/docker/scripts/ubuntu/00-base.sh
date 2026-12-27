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
  libusb-1.0-0-dev

curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y --default-toolchain stable

echo "Ubuntu base provisioning completed."
