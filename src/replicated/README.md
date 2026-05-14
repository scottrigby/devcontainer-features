
# Replicated CLI (replicated)

Installs the Replicated vendor CLI

## Example Usage

```json
"features": {
    "ghcr.io/scottrigby/devcontainer-features/replicated:1": {}
}
```

## Options

| Options Id | Description | Type | Default Value |
|-----|-----|-----|-----|
| version | Select or enter a Replicated CLI version to install. Use 'latest' for the most recent release, or specify a version from https://github.com/replicatedhq/replicated/releases. | string | latest |

## Customizations

### VS Code Extensions

- `ms-kubernetes-tools.vscode-kubernetes`

## OS Support

This Feature should work on recent versions of Debian/Ubuntu-based distributions with the `apt` package manager installed.

`bash` is required to execute the `install.sh` script.

## Architecture

Supports `amd64` and `arm64` architectures.

## Authentication

The Replicated CLI requires an API token to interact with the Replicated Vendor Platform. Set the `REPLICATED_API_TOKEN` environment variable in your devcontainer, or run `replicated login` after the container starts.

For more information, see [Authenticating with the Replicated CLI](https://docs.replicated.com/reference/replicated-cli-installing#auth).

## Usage

```bash
replicated --help
replicated app ls
```

For more information, see the [Replicated CLI documentation](https://docs.replicated.com/reference/replicated-cli-installing).


---

_Note: This file was auto-generated from the [devcontainer-feature.json](https://github.com/scottrigby/devcontainer-features/blob/main/src/replicated/devcontainer-feature.json).  Add additional notes to a `NOTES.md`._
