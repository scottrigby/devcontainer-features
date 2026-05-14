
# KOTS CLI (kots)

Installs the Replicated KOTS CLI (kubectl-kots plugin)

## Example Usage

```json
"features": {
    "ghcr.io/scottrigby/devcontainer-features/kots:1": {}
}
```

## Options

| Options Id | Description | Type | Default Value |
|-----|-----|-----|-----|
| version | Select or enter a KOTS CLI version to install. Use 'latest' for the most recent release, or specify a version from https://github.com/replicatedhq/kots/releases. | string | latest |

## Customizations

### VS Code Extensions

- `ms-kubernetes-tools.vscode-kubernetes`

## OS Support

This Feature should work on recent versions of Debian/Ubuntu-based distributions with the `apt` package manager installed.

`bash` is required to execute the `install.sh` script.

## Architecture

Supports `amd64` and `arm64` architectures.

## Prerequisites

`kubectl` is recommended if you want to use the KOTS CLI as a plugin (`kubectl kots`), but it is not required. The binary is also available directly on `PATH` as `kots`.

## Usage

The KOTS CLI is installed at `/usr/local/bin/kubectl-kots` with a `kots` symlink for direct invocation:

```bash
kots --help
kubectl kots --help
```

For more information, see the [KOTS CLI documentation](https://docs.replicated.com/reference/kots-cli-getting-started).


---

_Note: This file was auto-generated from the [devcontainer-feature.json](https://github.com/scottrigby/devcontainer-features/blob/main/src/kots/devcontainer-feature.json).  Add additional notes to a `NOTES.md`._
