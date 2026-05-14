#!/bin/bash
set -e

VERSION="${VERSION:-"latest"}"
INSTALLPREFLIGHT="${INSTALLPREFLIGHT:-"true"}"
INSTALLSUPPORTBUNDLE="${INSTALLSUPPORTBUNDLE:-"true"}"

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
    VERSION=$(git ls-remote --tags "https://github.com/replicatedhq/troubleshoot" \
        | grep -E 'refs/tags/v[0-9]+\.[0-9]+\.[0-9]+$' \
        | sed 's|.*/||' \
        | sort -rV \
        | head -n 1)
fi

# Normalize: ensure v prefix
VERSION="v${VERSION#v}"

if [ "${VERSION}" = "v" ] || [ -z "${VERSION}" ]; then
    echo "(!) Failed to determine latest Troubleshoot version."
    exit 1
fi

tmpdir=$(mktemp -d)
trap 'rm -rf "${tmpdir}"' EXIT

if [ "${INSTALLPREFLIGHT}" = "true" ]; then
    echo "Installing preflight ${VERSION} (${ARCH})..."
    curl -sSL "https://github.com/replicatedhq/troubleshoot/releases/download/${VERSION}/preflight_linux_${ARCH}.tar.gz" \
        | tar xz -C "${tmpdir}" preflight
    install -m 0755 "${tmpdir}/preflight" /usr/local/bin/kubectl-preflight
    ln -sf /usr/local/bin/kubectl-preflight /usr/local/bin/preflight
    echo "Done. preflight installed as kubectl-preflight (symlinked as preflight)."
fi

if [ "${INSTALLSUPPORTBUNDLE}" = "true" ]; then
    echo "Installing support-bundle ${VERSION} (${ARCH})..."
    curl -sSL "https://github.com/replicatedhq/troubleshoot/releases/download/${VERSION}/support-bundle_linux_${ARCH}.tar.gz" \
        | tar xz -C "${tmpdir}" support-bundle
    install -m 0755 "${tmpdir}/support-bundle" /usr/local/bin/kubectl-support_bundle
    ln -sf /usr/local/bin/kubectl-support_bundle /usr/local/bin/support-bundle
    echo "Done. support-bundle installed as kubectl-support_bundle (symlinked as support-bundle)."
fi

# Clean up
rm -rf /var/lib/apt/lists/*
