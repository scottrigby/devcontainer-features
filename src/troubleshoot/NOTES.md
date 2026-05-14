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
