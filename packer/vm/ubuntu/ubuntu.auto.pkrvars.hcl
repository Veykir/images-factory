ubuntu_version = "26.04.1"

iso_arm64_url       = "https://cdimage.ubuntu.com/ubuntu/releases/26.04.1/release/ubuntu-26.04.1-live-server-arm64.iso"
iso_arm64_checksum  = "sha256:af78753c94b924c85c4964c670692a853f7c80299a4064e317edad95462e3168"
efi_arm64_code      = "/opt/homebrew/opt/qemu/share/qemu/edk2-aarch64-code.fd"
efi_arm64_vars      = "/opt/homebrew/opt/qemu/share/qemu/edk2-aarch64-vars.fd"

iso_amd64_url       = "https://releases.ubuntu.com/26.04.1/ubuntu-26.04-live-server-amd64.iso"
iso_amd64_checksum  = "sha256:cc8a95cde20f6ced61a322420de00f10cc3c90ced545daa46cb9c1a117f1d927"
efi_amd64_code      = "/opt/homebrew/opt/qemu/share/qemu/edk2-x86_64-code.fd"
efi_amd64_vars      = "/opt/homebrew/opt/qemu/share/qemu/edk2-x86_64-vars.fd"

packer_password = "packer"
