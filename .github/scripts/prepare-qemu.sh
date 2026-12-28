#!/usr/bin/env bash
set -Eeuo pipefail

sudo apt-get update
sudo apt-get install -y \
  qemu-system-x86 \
  qemu-system-arm \
  qemu-utils \
  qemu-efi-aarch64 \
  ovmf

EFI_DIR="${HOME}/.packer/efi"
mkdir -p "${EFI_DIR}"

ARM_CODE="/usr/share/AAVMF/AAVMF_CODE.fd"
ARM_VARS="/usr/share/AAVMF/AAVMF_VARS.fd"

AMD_CODE="/usr/share/OVMF/OVMF_CODE_4M.fd"
AMD_VARS="/usr/share/OVMF/OVMF_VARS_4M.fd"

cp "${ARM_VARS}" "${EFI_DIR}/arm64-vars.fd"
cp "${AMD_VARS}" "${EFI_DIR}/amd64-vars.fd"

# https://superci.dev/blog/github-actions-kvm
QEMU_ACCELERATOR="tcg"
if [[ -e /dev/kvm ]]; then
  echo "KVM device found:"
  ls -l /dev/kvm
  echo 'KERNEL=="kvm", GROUP="kvm", MODE="0666", OPTIONS+="static_node=kvm"' | sudo tee /etc/udev/rules.d/99-kvm4all.rules
  sudo udevadm control --reload-rules
  sudo udevadm trigger --name-match=kvm || true
  sudo chmod 0666 /dev/kvm

  echo "KVM permissions after setup:"
  ls -l /dev/kvm

  if [[ -r /dev/kvm && -w /dev/kvm ]]; then
    QEMU_ACCELERATOR="kvm"
  fi
else
  echo "/dev/kvm does not exist on this runner."
fi

{
  echo "PKR_VAR_efi_arm64_code=${ARM_CODE}"
  echo "PKR_VAR_efi_arm64_vars=${EFI_DIR}/arm64-vars.fd"
  echo "PKR_VAR_efi_amd64_code=${AMD_CODE}"
  echo "PKR_VAR_efi_amd64_vars=${EFI_DIR}/amd64-vars.fd"
  echo "PKR_VAR_qemu_accelerator=${QEMU_ACCELERATOR}"
} >> "${GITHUB_ENV}"

echo "Using QEMU accelerator: ${QEMU_ACCELERATOR}"
