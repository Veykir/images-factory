# Third-Party Notices

Veykir's Images Factory produces and distributes Docker container images and QCOW2 virtual machine images containing third-party software.

These components are developed and maintained by their respective authors and are subject to their own copyright notices and license terms.

The inclusion of third-party software does not imply endorsement by its original authors.

## Software obtained from upstream repositories

| Software     | License                                 | Source                                              |
| ------------ | --------------------------------------- | --------------------------------------------------- |
| Binwalk      | MIT                                     | https://github.com/ReFirmLabs/binwalk               |
| Hayabusa     | Reciprocal Public License 1.5 (RPL1.5)  | https://github.com/Yamato-Security/hayabusa         |
| Volatility 3 | Volatility Software License Version 1.0 | https://github.com/volatilityfoundation/volatility3 |
| YARA-X       | BSD-3-Clause                            | https://github.com/VirusTotal/yara-x                |

## Software obtained from Ubuntu packages

The following software is installed through Ubuntu package repositories.

| Software            | Package                | Source                                             |
| ------------------- | ---------------------- | -------------------------------------------------- |
| dcfldd              | dcfldd                 | https://packages.ubuntu.com/dcfldd                 |
| ExifTool            | libimage-exiftool-perl | https://packages.ubuntu.com/libimage-exiftool-perl |
| Foremost            | foremost               | https://packages.ubuntu.com/foremost               |
| Plaso               | plaso                  | https://packages.ubuntu.com/plaso                  |
| Scalpel             | scalpel                | https://packages.ubuntu.com/scalpel                |
| tcpdump             | tcpdump                | https://packages.ubuntu.com/tcpdump                |
| TestDisk / PhotoRec | testdisk               | https://packages.ubuntu.com/testdisk               |
| TShark              | tshark                 | https://packages.ubuntu.com/tshark                 |
| The Sleuth Kit      | sleuthkit              | https://packages.ubuntu.com/sleuthkit              |
| YARA                | yara                   | https://packages.ubuntu.com/yara                   |

For Ubuntu-packaged software, the applicable copyright notices and license terms are provided by the corresponding Ubuntu source packages, particularly their `debian/copyright` files.

## Source Code Availability

Source code for upstream components is available through the repositories listed above.

Source code for Ubuntu-packaged components is available through the Ubuntu Launchpad: https://launchpad.net/ubuntu

Where required by the applicable licenses, corresponding source code, including modifications and patches, must be made available to recipients of the distributed images.

## Additional Dependencies

Some included software depends on additional third-party libraries and components, including:

- Rust dependencies
- Python dependencies
- Dependencies bundled with upstream binary releases
- Runtime libraries and dependencies installed through Ubuntu package repositories

These dependencies may be distributed under their own respective licenses and copyright notices.

## Distribution Formats

Third-party software covered by these notices may be included in the following Veykir Images Factory artifacts:

- Docker container images distributed through GitHub Container Registry
- QCOW2 virtual machine images intended for QEMU and compatible hypervisors, also distributed through GitHub Container Registry

The applicable third-party license obligations remain in effect regardless of the distribution format.

## Copyright and Licensing

All third-party software remains the property of its respective copyright holders.

Use, modification, and redistribution of each component are governed by its respective license. Nothing in this document grants additional rights or modifies the terms of the original software licenses.

This document is provided for informational purposes and does not replace the original license texts or copyright notices.
