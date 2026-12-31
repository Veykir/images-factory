source "qemu" "ubuntu_arm64" {
  qemu_binary = "qemu-system-aarch64"

  machine_type = "virt,gic-version=max"
  accelerator  = var.qemu_accelerator

  efi_boot          = true
  efi_firmware_code = var.efi_arm64_code
  efi_firmware_vars = var.efi_arm64_vars

  iso_url      = var.iso_arm64[var.os_version].url
  iso_checksum = var.iso_arm64[var.os_version].checksum

  output_directory = "../../../dist/ubuntu-${var.os_version}-arm64"
  vm_name          = "ubuntu-${var.os_version}-arm64"

  format    = "qcow2"
  disk_size = "20G"

  disk_interface = "virtio"
  net_device     = "virtio-net"

  cpus   = 4
  memory = 4096

  headless = true
  qemuargs = [
    # ["-display", "cocoa"], # when using headless = false
    ["-cpu", "max,pauth-impdef=on"],
    ["-monitor", "none"],
    ["-device", "ramfb"],
    ["-device", "nec-usb-xhci,id=usb"],
    ["-device", "usb-kbd,bus=usb.0"],
  ]

  http_directory = "${path.root}/http/arm64"

  boot_wait = "10s"

  boot_command = [
    "<esc><wait>",
    "c<wait2>",
    "linux /casper/vmlinuz autoinstall ds=nocloud-net\\;s=http://{{ .HTTPIP }}:{{ .HTTPPort }}/ ---<enter><wait5>",
    "initrd /casper/initrd<enter><wait>",
    "boot<enter>"
  ]

  ssh_username = var.packer_username
  ssh_password = var.packer_password
  ssh_timeout  = "120m"

  shutdown_command = "sudo -n bash -c 'rm -f /etc/sudoers.d/${var.packer_username}; userdel --remove --force ${var.packer_username} || true; sync; systemctl poweroff'"
  shutdown_timeout = "5m"
}

source "qemu" "ubuntu_amd64" {
  qemu_binary = "qemu-system-x86_64"

  machine_type = "q35"
  accelerator  = var.qemu_accelerator

  efi_boot          = true
  efi_firmware_code = var.efi_amd64_code
  efi_firmware_vars = var.efi_amd64_vars

  iso_url      = var.iso_amd64[var.os_version].url
  iso_checksum = var.iso_amd64[var.os_version].checksum

  output_directory = "../../../dist/ubuntu-${var.os_version}-amd64"
  vm_name          = "ubuntu-${var.os_version}-amd64"

  format    = "qcow2"
  disk_size = "20G"

  disk_interface = "virtio"
  net_device     = "virtio-net"

  cpus   = 4
  memory = 8192

  headless = true
  qemuargs = [
    # ["-display", "cocoa"], # when using headless = false
    ["-monitor", "none"]
  ]

  http_directory = "${path.root}/http/amd64"

  boot_wait = "10s"

  boot_command = [
    "<wait5>",
    "<esc><wait2>",
    "c<wait5>",
    "linux /casper/vmlinuz autoinstall ds=nocloud-net\\;s=http://{{ .HTTPIP }}:{{ .HTTPPort }}/ ---<enter><wait5>",
    "initrd /casper/initrd<enter><wait5>",
    "boot<enter>"
  ]

  ssh_username = var.packer_username
  ssh_password = var.packer_password
  ssh_timeout  = "120m"

  shutdown_command = "sudo -n bash -c 'rm -f /etc/sudoers.d/${var.packer_username}; userdel --remove --force ${var.packer_username} || true; sync; systemctl poweroff'"
  shutdown_timeout = "5m"
}

build {
  name = "ubuntu-${var.os_version}-arm64"

  sources = [
    "source.qemu.ubuntu_arm64"
  ]

  provisioner "shell" {
    script          = "../scripts/ubuntu/00-base.sh"
    execute_command = "sudo PACKER_USERNAME='${var.packer_username}' bash '{{ .Path }}'"
  }

  provisioner "file" {
    source      = "../scripts/ubuntu/packages/"
    destination = "/tmp/packages/"
  }

  provisioner "shell" {
    script          = "../scripts/ubuntu/10-tools.sh"
    execute_command = "sudo bash '{{ .Path }}'"
  }

  provisioner "file" {
    source      = "../../../licenses/"
    destination = "/tmp/licenses/"
  }

  provisioner "shell" {
    script          = "../scripts/ubuntu/11-licenses.sh"
    execute_command = "sudo bash '{{ .Path }}'"
  }

  provisioner "shell" {
    script          = "../scripts/ubuntu/99-cleanup.sh"
    execute_command = "sudo bash '{{ .Path }}'"
  }
}

build {
  name = "ubuntu-${var.os_version}-amd64"

  sources = [
    "source.qemu.ubuntu_amd64"
  ]

  provisioner "shell" {
    script          = "../scripts/ubuntu/00-base.sh"
    execute_command = "sudo PACKER_USERNAME='${var.packer_username}' bash '{{ .Path }}'"
  }

  provisioner "file" {
    source      = "../scripts/ubuntu/packages/"
    destination = "/tmp/packages/"
  }

  provisioner "shell" {
    script          = "../scripts/ubuntu/10-tools.sh"
    execute_command = "sudo bash '{{ .Path }}'"
  }

  provisioner "file" {
    source      = "../../../licenses/"
    destination = "/tmp/licenses/"
  }

  provisioner "shell" {
    script          = "../scripts/ubuntu/11-licenses.sh"
    execute_command = "sudo bash '{{ .Path }}'"
  }

  provisioner "shell" {
    script          = "../scripts/ubuntu/99-cleanup.sh"
    execute_command = "sudo bash '{{ .Path }}'"
  }
}
