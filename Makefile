.DEFAULT_GOAL := help
.PHONY: build validate format format-fix validate-input help

PACKER ?= packer

TYPE ?=
VALID_TYPES := docker vm

OS ?=
VALID_OS := ubuntu

ARCH ?= both
VALID_ARCH := arm64 amd64 both

VERSION ?=

DEFAULT_VERSION = $(shell grep -m1 '^os_version[[:space:]]*=' packer/$(TYPE)/$(OS)/$(OS).auto.pkrvars.hcl | cut -d '"' -f 2)
EFFECTIVE_VERSION = $(if $(VERSION),$(VERSION),$(DEFAULT_VERSION))

validate-input:
	@if [ -z "$(TYPE)" ] || [ -z "$(OS)" ]; then \
		echo "Usage: make $(MAKECMDGOALS) TYPE=<docker|vm> OS=<ubuntu> [ARCH=<amd64|arm64|both>] [VERSION=<version>]"; exit 1; \
	fi
	@if ! echo "$(VALID_TYPES)" | grep -qw "$(TYPE)"; then \
		echo "Invalid type: $(TYPE)"; exit 1; \
	fi
	@if ! echo "$(VALID_OS)" | grep -qw "$(OS)"; then \
		echo "Invalid OS: $(OS)"; exit 1; \
	fi
	@if ! echo "$(VALID_ARCH)" | grep -qw "$(ARCH)"; then \
		echo "Invalid architecture: $(ARCH)"; exit 1; \
	fi
	@if [ -z "$(EFFECTIVE_VERSION)" ]; then \
		echo "Could not determine OS version"; exit 1; \
	fi

build: validate-input
	$(PACKER) init packer/$(TYPE)/plugins.pkr.hcl
	cd packer/$(TYPE)/$(OS) && \
	$(PACKER) build \
		$(if $(filter both,$(ARCH)),,-only=$(OS)-$(EFFECTIVE_VERSION)-$(ARCH).*) \
		-var="os_version=$(EFFECTIVE_VERSION)" \
		.

validate: validate-input
	$(PACKER) init packer/$(TYPE)/plugins.pkr.hcl
	cd packer/$(TYPE)/$(OS) && \
	$(PACKER) validate \
		$(if $(filter both,$(ARCH)),,-only=$(OS)-$(EFFECTIVE_VERSION)-$(ARCH).*) \
		-var="os_version=$(EFFECTIVE_VERSION)" \
		.

format:
	$(PACKER) fmt -check -recursive packer/

format-fix:
	$(PACKER) fmt -recursive packer/

help:
	@echo "Available commands:"
	@echo "  make build TYPE=docker OS=ubuntu [ARCH=amd64|arm64|both] [VERSION=<version>]"
	@echo "  make validate TYPE=docker OS=ubuntu [ARCH=amd64|arm64|both] [VERSION=<version>]"
	@echo "  make build TYPE=vm OS=ubuntu [ARCH=amd64|arm64|both] [VERSION=<version>]"
	@echo "  make validate TYPE=vm OS=ubuntu [ARCH=amd64|arm64|both] [VERSION=<version>]"
	@echo "  make format"
	@echo "  make format-fix"
