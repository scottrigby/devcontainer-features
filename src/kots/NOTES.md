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
