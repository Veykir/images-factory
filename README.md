# Veykir's Images Factory

[![Validate Workflow Badge](https://github.com/Veykir/images-factory/actions/workflows/validate.yaml/badge.svg)](https://github.com/Veykir/images-factory/actions)
[![Build Workflow Badge](https://github.com/Veykir/images-factory/actions/workflows/build.yaml/badge.svg)](https://github.com/Veykir/images-factory/actions)
[![Last Commit Badge](https://img.shields.io/github/last-commit/Veykir/images-factory)](https://github.com/Veykir/images-factory/commits/main)
[![License Badge](https://img.shields.io/github/license/Veykir/images-factory)](./LICENSE.md)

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

Currently supported:

- **Ubuntu 24.04 LTS (Noble Numbat)**
- **Ubuntu 26.04 LTS (Resolute Raccoon)**

Additional base operating systems and Ubuntu releases may be supported in the future.

### Supported Architectures

All supported Ubuntu releases are available for the following architectures:

- **AMD64 (x86_64)**
- **ARM64 (aarch64)**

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
make build TYPE=<docker|vm> OS=<ubuntu> [VERSION=<24.04|26.04>] [ARCH=<amd64|arm64|both>]
```

If no version is specified, the default Ubuntu version configured in the Makefile is used.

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

To build a specific Ubuntu version:

```bash
make build TYPE=docker OS=ubuntu VERSION=24.04
make build TYPE=docker OS=ubuntu VERSION=26.04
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

To build a specific Ubuntu version:

```bash
make build TYPE=vm OS=ubuntu VERSION=24.04
make build TYPE=vm OS=ubuntu VERSION=26.04
```

### Build Output

Build artifacts are generated inside the `dist/` directory. For virtual machines, the resulting images are stored in architecture-specific directories.

Docker builds produce tagged images using the configured container registry:

```text
ghcr.io/veykir/veykir-container:<version>-<date>-<architecture>
```

## Disclaimer

These images are intended for legitimate digital forensics, incident response and security research purposes. Always ensure you have proper authorization before analyzing data or systems that you do not own. The authors assume no liability for misuse, damages or data loss resulting from the use of these images.

## License

This project was made with 💜 by [Krypton](https://github.com/kkrypt0nn) and is under the [Apache 2.0 License](https://github.com/Veykir/images-factory/blob/main/LICENSE.md).
