#!/usr/bin/env bash
set -Eeuo pipefail

mkdir -p /usr/share/licenses
cp "$(dirname "$0")"/*.md /usr/share/licenses/

echo "Third-party licenses copied."
