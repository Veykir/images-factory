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

{
  echo "PKR_VAR_efi_arm64_code=${ARM_CODE}"
  echo "PKR_VAR_efi_arm64_vars=${EFI_DIR}/arm64-vars.fd"
  echo "PKR_VAR_efi_amd64_code=${AMD_CODE}"
  echo "PKR_VAR_efi_amd64_vars=${EFI_DIR}/amd64-vars.fd"
  echo "PKR_VAR_qemu_accelerator=tcg" # GitHub runners do not expose KVM
} >> "${GITHUB_ENV}"
