#!/usr/bin/env bash
set -Eeuo pipefail

export DEBIAN_FRONTEND=noninteractive

ARCH="$(dpkg --print-architecture)"
case "${ARCH}" in
  amd64)
    HAYABUSA_ARCH="x64-gnu"
    YARA_X_ARCH="x86_64"
    ;;
  arm64)
    HAYABUSA_ARCH="aarch64-gnu"
    YARA_X_ARCH="aarch64"
    ;;
  *)
    echo "Unsupported architecture: ${ARCH}"
    exit 1
    ;;
esac

# binwalk
# https://github.com/ReFirmLabs/binwalk
# renovate: datasource=github-tags depName=ReFirmLabs/binwalk
BINWALK_VERSION="3.1.0"

# dcfldd
# https://packages.ubuntu.com/resolute/dcfldd
# renovate: datasource=deb depName=dcfldd
DCFLDD_VERSION="1.9.3-2"

# exiftool
# https://packages.ubuntu.com/resolute/libimage-exiftool-perl
# renovate: datasource=deb depName=libimage-exiftool-perl
EXIFTOOL_VERSION="13.50+dfsg-1"

# Foremost
# https://packages.ubuntu.com/resolute/foremost
# renovate: datasource=deb depName=foremost
FOREMOST_VERSION="1.5.7-11build1"

# Hayabusa
# https://github.com/Yamato-Security/hayabusa
# renovate: datasource=github-tags depName=Yamato-Security/hayabusa
HAYABUSA_VERSION="4.5.2"

# Plaso
# https://packages.ubuntu.com/resolute/plaso
# renovate: datasource=deb depName=plaso
PLASO_VERSION="20241006-4"

# Scalpel
# https://packages.ubuntu.com/resolute/scalpel
# renovate: datasource=deb depName=scalpel
SCALPEL_VERSION="1.60+git20240110.6960eb2-2build1"

# tcpdump
# https://packages.ubuntu.com/resolute/tcpdump
# renovate: datasource=deb depName=tcpdump
TCPDUMP_VERSION="4.99.6-1"

# TestDisk & PhotoRec
# https://packages.ubuntu.com/resolute/testdisk
# renovate: datasource=deb depName=testdisk
TESTDISK_VERSION="7.2-0.1build1"

# TShark
# https://packages.ubuntu.com/resolute/tshark
# renovate: datasource=deb depName=tshark
TSHARK_VERSION="4.6.4-1"

# The Sleuth Kit
# https://packages.ubuntu.com/resolute/sleuthkit
# renovate: datasource=deb depName=sleuthkit
TSK_VERSION="4.12.1+dfsg-3build1"

# Volatility 3
# https://github.com/volatilityfoundation/volatility3
# renovate: datasource=github-tags depName=volatilityfoundation/volatility3
VOLATILITY3_VERSION="2.28.2"

# YARA
# https://packages.ubuntu.com/resolute/yara
# renovate: datasource=deb depName=yara
YARA_VERSION="4.5.5-1"

# YARA-X
# https://github.com/VirusTotal/yara-x
# renovate: datasource=github-tags depName=VirusTotal/yara-x
YARA_X_VERSION="1.25.0"

echo "Installing forensic tools for ${ARCH}"

apt-get update

# Tools as Ubuntu packages
apt-get install -y --no-install-recommends \
  "dcfldd=${DCFLDD_VERSION}" \
  "libimage-exiftool-perl=${EXIFTOOL_VERSION}" \
  "foremost=${FOREMOST_VERSION}" \
  "plaso=${PLASO_VERSION}" \
  "scalpel=${SCALPEL_VERSION}" \
  "tcpdump=${TCPDUMP_VERSION}" \
  "testdisk=${TESTDISK_VERSION}" \
  "tshark=${TSHARK_VERSION}" \
  "sleuthkit=${TSK_VERSION}" \
  "yara=${YARA_VERSION}"

# Binwalk
TMP="$(mktemp)"
wget -O "${TMP}" "https://github.com/ReFirmLabs/binwalk/archive/refs/tags/v${BINWALK_VERSION}.zip"
mkdir -p /tmp/binwalk
unzip -q "${TMP}" -d /tmp/binwalk
rm "${TMP}"
cd "/tmp/binwalk/binwalk-${BINWALK_VERSION}"
cargo build --release
mkdir -p /opt/binwalk
mv target/release/binwalk /opt/binwalk/binwalk
ln -sf /opt/binwalk/binwalk /usr/local/bin/binwalk
rm -rf /tmp/binwalk

# Hayabusa
TMP="$(mktemp)"
wget -O "${TMP}" "https://github.com/Yamato-Security/hayabusa/releases/download/v${HAYABUSA_VERSION}/hayabusa-${HAYABUSA_VERSION}-lin-${HAYABUSA_ARCH}.zip"
mkdir -p /opt/hayabusa
unzip -q "${TMP}" -d /opt/hayabusa
rm "${TMP}"
mv "/opt/hayabusa/hayabusa-${HAYABUSA_VERSION}-lin-${HAYABUSA_ARCH}" /opt/hayabusa/hayabusa
chmod +x /opt/hayabusa/hayabusa
ln -sf /opt/hayabusa/hayabusa /usr/local/bin/hayabusa

# Volatility 3
TMP="$(mktemp)"
wget -O "${TMP}" "https://github.com/volatilityfoundation/volatility3/archive/refs/tags/v${VOLATILITY3_VERSION}.zip"
mkdir -p /opt/volatility3
unzip -q "${TMP}" -d /opt/volatility3
rm "${TMP}"
cd "/opt/volatility3/volatility3-${VOLATILITY3_VERSION}"
pip install --user -e ".[full]" --break-system-packages
export PATH="/root/.local/bin:${PATH}"

# YARA-X
TMP="$(mktemp)"
wget -O "${TMP}" "https://github.com/VirusTotal/yara-x/releases/download/v${YARA_X_VERSION}/yara-x-v${YARA_X_VERSION}-${YARA_X_ARCH}-unknown-linux-gnu.tar.gz"
mkdir -p /opt/yara-x
tar -xzf "${TMP}" -C /opt/yara-x
rm "${TMP}"
chmod +x /opt/yara-x/yr
ln -sf /opt/yara-x/yr /usr/local/bin/yr

# Cleanup build dependencies
apt-get purge -y \
  build-essential \
  cargo \
  rustc \
  autoconf \
  automake \
  pkg-config \
  python3-dev \
  libjpeg-dev \
  libusb-1.0-0-dev

apt-get autoremove --purge -y
apt-get clean

rm -rf \
  /var/lib/apt/lists/* \
  /root/.cargo \
  /root/.cache \
  /tmp/*

echo "Forensic tools installation completed successfully."
