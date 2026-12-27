#!/usr/bin/env bash
set -Eeuo pipefail

mkdir -p /usr/share/licenses
cp /tmp/licenses/*.md /usr/share/licenses/

echo "Third-party licenses copied."
