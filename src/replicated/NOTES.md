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
