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

# Ensure curl, ca-certificates, and git are available
check_packages curl ca-certificates git

ARCH=$(uname -m)
case "${ARCH}" in
    x86_64) ARCH="amd64" ;;
    aarch64|arm64) ARCH="arm64" ;;
    *) echo "(!) Unsupported architecture: ${ARCH}"; exit 1 ;;
esac

if [ "${VERSION}" = "latest" ]; then
    VERSION=$(git ls-remote --tags "https://github.com/replicatedhq/kots" \
        | grep -E 'refs/tags/v[0-9]+\.[0-9]+\.[0-9]+$' \
        | sed 's|.*/||' \
        | sort -rV \
        | head -n 1)
fi

# Normalize: ensure v prefix
VERSION="v${VERSION#v}"

if [ "${VERSION}" = "v" ] || [ -z "${VERSION}" ]; then
    echo "(!) Failed to determine latest KOTS CLI version."
    exit 1
fi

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
