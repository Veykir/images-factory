# Veykir's Images Factory

[![Validate Workflow Badge](https://github.com/Veykir/images-factory/actions/workflows/validate.yaml/badge.svg)](https://github.com/Veykir/images-factory/actions)
[![Last Commit Badge](https://img.shields.io/github/last-commit/Veykir/images-factory)](https://github.com/Veykir/images-factory/commits/main)
[![License Badge](https://img.shields.io/github/license/Veykir/images-factory)](./LICENSE)

> [!WARNING]
> This project is under active development. The available images, build configurations and supported platforms may change.

### 🔬 Building base environments for digital forensics

Veykir's Images Factory is a collection of automated build configurations for creating ready-to-use environments packed with digital forensics tools.

Using [HashiCorp Packer](https://developer.hashicorp.com/packer), it builds custom images with commonly used tools and dependencies pre-installed, making it easier to deploy consistent investigation environments.

## Available Images

The factory currently builds two image formats:

- **Docker** - Container images for lightweight and reproducible environments.
- **QCOW2** - Virtual machine images for use with QEMU and other compatible hypervisors.

### Base Operating Systems

Currently available:

- **Ubuntu**

Additional base operating systems are planned.

## Getting Started

### Requirements

Before building images, make sure you have the following installed:

- [HashiCorp Packer](https://developer.hashicorp.com/packer)
- [Docker](https://www.docker.com/) (for container images)
- [QEMU](https://www.qemu.org/) (for virtual machine images)
- GNU Make

Depending on your host platform and target architecture, additional QEMU dependencies may be required.

### Building Images

All builds can be managed through the provided `Makefile`.

The general syntax is:

```bash
make build TYPE=<docker|vm> OS=<ubuntu> [ARCH=<amd64|arm64|both>]
```

#### Docker Images

To build Docker images for both supported architectures:

```bash
make build TYPE=docker OS=ubuntu
```

To build for a specific architecture:

```bash
make build TYPE=docker OS=ubuntu ARCH=amd64
make build TYPE=docker OS=ubuntu ARCH=arm64
```

#### Virtual Machine Images

To build QCOW2 images for both supported architectures:

```bash
make build TYPE=vm OS=ubuntu
```

To build for a specific architecture:

```bash
make build TYPE=vm OS=ubuntu ARCH=amd64
make build TYPE=vm OS=ubuntu ARCH=arm64
```

### Build Output

Build artifacts are generated inside the `dist/` directory. For virtual machines, the resulting images are stored in architecture-specific directories.

Docker builds produce tagged images using the configured container registry `ghcr.io/veykir/veykir-container:<version>-<date>-<architecture>`.

## Disclaimer

This images is intended for legitimate digital forensics, incident response and security research purposes. Always ensure you have proper authorization before analyzing data or systems that you do not own. The authors assume no liability for misuse, damages or data loss resulting from the use of this image.

## License

This project was made with 💜 by [Krypton](https://github.com/kkrypt0nn) and is under the [Apache 2.0 License](https://github.com/Veykir/images-factory/blob/main/LICENSE.md).
