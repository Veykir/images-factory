os_version = "26.04"

iso_amd64 = {
  "24.04" = {
    url      = "https://releases.ubuntu.com/24.04.5/ubuntu-24.04.5-live-server-amd64.iso"
    checksum = "sha256:97f3d7ffb032c3eb3b23d2c8be9cc76e60c2c1f2c0146ba5ba9fe01cafae0fd8"
  }

  "26.04" = {
    url      = "https://releases.ubuntu.com/26.04.1/ubuntu-26.04.1-live-server-amd64.iso"
    checksum = "sha256:cc8a95cde20f6ced61a322420de00f10cc3c90ced545daa46cb9c1a117f1d927"
  }
}

iso_arm64 = {
  "24.04" = {
    url      = "https://cdimage.ubuntu.com/ubuntu/releases/24.04.5/release/ubuntu-24.04.5-live-server-arm64.iso"
    checksum = "sha256:f12484464c7d4d73e2167e0a7dbda1e669f8fae9bcf778dc0944937034b320cb"
  }

  "26.04" = {
    url      = "https://cdimage.ubuntu.com/ubuntu/releases/26.04.1/release/ubuntu-26.04.1-live-server-arm64.iso"
    checksum = "sha256:af78753c94b924c85c4964c670692a853f7c80299a4064e317edad95462e3168"
  }
}

# Local macOS QEMU firmware
# efi_amd64_code = "/opt/homebrew/opt/qemu/share/qemu/edk2-x86_64-code.fd"
# efi_amd64_vars = "/opt/homebrew/opt/qemu/share/qemu/edk2-x86_64-vars.fd"
# efi_arm64_code = "/opt/homebrew/opt/qemu/share/qemu/edk2-aarch64-code.fd"
# efi_arm64_vars = "/opt/homebrew/opt/qemu/share/qemu/edk2-aarch64-vars.fd"

# Local macOS QEMU accelerator
# qemu_accelerator = "hvf"

packer_password = "packer"
