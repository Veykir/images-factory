#!/usr/bin/env bash
set -Eeuo pipefail

export DEBIAN_FRONTEND=noninteractive
export PATH="/root/.cargo/bin:${PATH}"

# shellcheck disable=SC1091
. /etc/os-release

case "${VERSION_CODENAME}" in
  noble)
    PACKAGE_MANIFEST="$(dirname "$0")/packages/noble.env"
    ;;
  resolute)
    PACKAGE_MANIFEST="$(dirname "$0")/packages/resolute.env"
    ;;
  *)
    echo "Unsupported Ubuntu release: ${VERSION_ID} (${VERSION_CODENAME})"
    exit 1
    ;;
esac

if [[ ! -f "${PACKAGE_MANIFEST}" ]]; then
  echo "Package manifest not found: ${PACKAGE_MANIFEST}"
  exit 1
fi

# shellcheck source=packages/noble.env
# shellcheck source=packages/resolute.env
source "${PACKAGE_MANIFEST}"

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

if [[ -x /root/.cargo/bin/rustup ]]; then
  /root/.cargo/bin/rustup self uninstall -y || true
fi

rm -rf \
  /root/.cargo \
  /root/.rustup \
  /root/.cache \
  /tmp/* \
  /var/tmp/*

apt-get autoremove --purge -y
apt-get clean

rm -rf /var/lib/apt/lists/*

echo "Forensic tools installation completed successfully."
