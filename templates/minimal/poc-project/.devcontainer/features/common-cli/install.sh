#!/usr/bin/env bash
set -euo pipefail

export DEBIAN_FRONTEND=noninteractive

apt-get update -y

apt-get install -y --no-install-recommends \
    jq \
    ripgrep \
    fd-find \
    less \
    nano \
    procps \
    iproute2 \
    iputils-ping \
    dnsutils \
    netcat-openbsd \
    tree \
    unzip \
    zip \
    xz-utils \
    file \
    sudo

if [ "${INSTALLZSH:-false}" = "true" ]; then
    apt-get install -y --no-install-recommends zsh
fi

rm -rf /var/lib/apt/lists/*

# Convenience alias for Debian's fd package name
if command -v fdfind >/dev/null 2>&1 && ! command -v fd >/dev/null 2>&1; then
    ln -sf /usr/bin/fdfind /usr/local/bin/fd
fi

echo "common-cli feature installed"