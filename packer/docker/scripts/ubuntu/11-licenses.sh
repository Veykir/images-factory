#!/usr/bin/env bash
set -Eeuo pipefail

LICENSES_DIR="/usr/share/licenses"

mkdir -p "${LICENSES_DIR}"

cp /tmp/licenses/*.md "${LICENSES_DIR}/"

PACKAGES=(
    dcfldd
    libimage-exiftool-perl
    foremost
    plaso
    scalpel
    tcpdump
    testdisk
    tshark
    sleuthkit
    yara
)

for PACKAGE in "${PACKAGES[@]}"; do
    COPYRIGHT="/usr/share/doc/${PACKAGE}/copyright"
    if [[ ! -f "${COPYRIGHT}" ]]; then
        echo "Missing copyright file for ${PACKAGE}" >&2
        exit 1
    fi
    cp "${COPYRIGHT}" "${LICENSES_DIR}/${PACKAGE}.copyright"
done

echo "License files installed successfully."
