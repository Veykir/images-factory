variable "os_version" {
  type    = string
  default = "26.04"

  validation {
    condition = contains(
      ["24.04", "26.04"],
      var.os_version
    )
    error_message = "Supported Ubuntu versions are 24.04 and 26.04."
  }
}

variable "iso_arm64" {
  type = map(object({
    url      = string
    checksum = string
  }))
}

variable "iso_amd64" {
  type = map(object({
    url      = string
    checksum = string
  }))
}

variable "qemu_accelerator" {
  type    = string
  default = "hvf"
}

variable "efi_arm64_code" {
  type    = string
  default = ""
}

variable "efi_arm64_vars" {
  type    = string
  default = ""
}

variable "efi_amd64_code" {
  type    = string
  default = ""
}

variable "efi_amd64_vars" {
  type    = string
  default = ""
}

variable "packer_username" {
  type    = string
  default = "packer"
}

variable "packer_password" {
  type      = string
  sensitive = true
}

variable "http_directory" {
  type    = string
  default = "http"
}
