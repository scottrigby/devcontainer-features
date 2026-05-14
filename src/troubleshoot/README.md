
# Replicated Troubleshoot (troubleshoot)

Installs the Replicated Troubleshoot plugins (preflight and support-bundle)

## Example Usage

```json
"features": {
    "ghcr.io/scottrigby/devcontainer-features/troubleshoot:1": {}
}
```

## Options

| Options Id | Description | Type | Default Value |
|-----|-----|-----|-----|
| version | Select or enter a Troubleshoot version to install. Use 'latest' for the most recent release, or specify a version from https://github.com/replicatedhq/troubleshoot/releases. | string | latest |
| installPreflight | Install the preflight plugin (available as `preflight` and `kubectl preflight`) | boolean | true |
| installSupportBundle | Install the support-bundle plugin (available as `support-bundle` and `kubectl support-bundle`) | boolean | true |

## Customizations

### VS Code Extensions

- `ms-kubernetes-tools.vscode-kubernetes`

## OS Support

This Feature should work on recent versions of Debian/Ubuntu-based distributions with the `apt` package manager installed.

`bash` is required to execute the `install.sh` script.

## Architecture

Supports `amd64` and `arm64` architectures.

## Prerequisites

`kubectl` is recommended if you want to use Troubleshoot as kubectl plugins (`kubectl preflight`, `kubectl support-bundle`), but it is not required. The binaries are also available directly on `PATH` as `preflight` and `support-bundle`.

## Options

- `installPreflight` — Install the `preflight` plugin (default: `true`)
- `installSupportBundle` — Install the `support-bundle` plugin (default: `true`)

Either or both plugins can be installed independently.

## Usage

```bash
preflight https://preflight.replicated.com
support-bundle https://support-bundle.replicated.com

# Or via kubectl plugins, if kubectl is installed:
kubectl preflight https://preflight.replicated.com
kubectl support-bundle https://support-bundle.replicated.com
```

For more information, see the [Troubleshoot documentation](https://troubleshoot.sh/docs/).


---

_Note: This file was auto-generated from the [devcontainer-feature.json](https://github.com/scottrigby/devcontainer-features/blob/main/src/troubleshoot/devcontainer-feature.json).  Add additional notes to a `NOTES.md`._
