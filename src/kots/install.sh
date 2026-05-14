#!/bin/bash
set -e

VERSION="${VERSION:-"latest"}"

if [ "$(id -u)" -ne 0 ]; then
    echo -e 'Script must be run as root. Use sudo, su, or add "USER root" to your Dockerfile before running this script.'
    exit 1
fi

apt_get_update()
{
    if [ "$(find /var/lib/apt/lists/* -maxdepth 1 2>/dev/null | wc -l)" = "0" ]; then
        echo "Running apt-get update..."
        apt-get update -y
    fi
}

check_packages() {
    if ! dpkg -s "$@" > /dev/null 2>&1; then
        apt_get_update
        apt-get -y install --no-install-recommends "$@"
    fi
}

# Ensure curl and ca-certificates are available
check_packages curl ca-certificates

ARCH=$(uname -m)
case "${ARCH}" in
    x86_64) ARCH="amd64" ;;
    aarch64|arm64) ARCH="arm64" ;;
    *) echo "(!) Unsupported architecture: ${ARCH}"; exit 1 ;;
esac

if [ "${VERSION}" = "latest" ]; then
    VERSION=$(curl -sSL "https://api.github.com/repos/replicatedhq/kots/releases/latest" \
        | grep '"tag_name":' | sed -E 's/.*"([^"]+)".*/\1/')
fi

# Normalize: ensure v prefix
VERSION="v${VERSION#v}"

echo "Installing KOTS CLI ${VERSION} (${ARCH})..."

tmpdir=$(mktemp -d)
trap 'rm -rf "${tmpdir}"' EXIT

curl -sSL "https://github.com/replicatedhq/kots/releases/download/${VERSION}/kots_linux_${ARCH}.tar.gz" \
    | tar xz -C "${tmpdir}" kots

install -m 0755 "${tmpdir}/kots" /usr/local/bin/kubectl-kots
ln -sf /usr/local/bin/kubectl-kots /usr/local/bin/kots

# Clean up
rm -rf /var/lib/apt/lists/*

echo "Done. KOTS CLI ${VERSION} installed."
