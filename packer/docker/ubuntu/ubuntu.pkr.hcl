locals {
  image_tag = "ubuntu-${var.os_version}-${formatdate("YYYYMMDD", timestamp())}"
}

source "docker" "ubuntu_arm64" {
  image     = "ubuntu:${var.os_version}"
  platform  = "linux/arm64"
  commit    = true

  run_command = [
    "-d",
    "-i",
    "-t",
    "--entrypoint=/bin/bash",
    "--",
    "{{.Image}}"
  ]
}

source "docker" "ubuntu_amd64" {
  image     = "ubuntu:${var.os_version}"
  platform  = "linux/amd64"
  commit    = true

  run_command = [
    "-d",
    "-i",
    "-t",
    "--entrypoint=/bin/bash",
    "--",
    "{{.Image}}"
  ]
}

build {
  name = "ubuntu-${var.os_version}-arm64"

  sources = [
    "source.docker.ubuntu_arm64"
  ]

  provisioner "shell" {
    script = "../scripts/ubuntu/00-base.sh"
  }

  provisioner "file" {
    source      = "../scripts/ubuntu/packages/"
    destination = "/tmp/packages/"
  }

  provisioner "shell" {
    script = "../scripts/ubuntu/10-tools.sh"
  }

  provisioner "file" {
    source      = "../../../licenses/"
    destination = "/tmp/licenses/"
  }

  provisioner "shell" {
    script = "../scripts/ubuntu/11-licenses.sh"
  }

  provisioner "shell" {
    script = "../scripts/ubuntu/99-cleanup.sh"
  }

  post-processors {
    post-processor "docker-tag" {
      repository = "ghcr.io/veykir/veykir-container"
      tags       = ["${local.image_tag}-arm64"]
    }
  }
}

build {
  name = "ubuntu-${var.os_version}-amd64"

  sources = [
    "source.docker.ubuntu_amd64"
  ]

  provisioner "shell" {
    script = "../scripts/ubuntu/00-base.sh"
  }

  provisioner "file" {
    source      = "../scripts/ubuntu/packages/"
    destination = "/tmp/packages/"
  }

  provisioner "shell" {
    script = "../scripts/ubuntu/10-tools.sh"
  }

  provisioner "file" {
    source      = "../../../licenses/"
    destination = "/tmp/licenses/"
  }

  provisioner "shell" {
    script = "../scripts/ubuntu/11-licenses.sh"
  }

  provisioner "shell" {
    script = "../scripts/ubuntu/99-cleanup.sh"
  }

  post-processors {
    post-processor "docker-tag" {
      repository = "ghcr.io/veykir/veykir-container"
      tags       = ["${local.image_tag}-amd64"]
    }
  }
}
