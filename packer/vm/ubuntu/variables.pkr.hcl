variable "ubuntu_version" {
  type    = string
  default = "26.04.1"
}

variable "iso_arm64_url" {
  type = string
}

variable "iso_arm64_checksum" {
  type = string
}

variable "iso_amd64_url" {
  type = string
}

variable "iso_amd64_checksum" {
  type = string
}

variable "qemu_accelerator" {
  type    = string
  default = "hvf" # Linux/Ubuntu: tcg
}

variable "efi_arm64_code" {
  type = string
}

variable "efi_arm64_vars" {
  type = string
}

variable "efi_amd64_code" {
  type = string
}

variable "efi_amd64_vars" {
  type = string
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
