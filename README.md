# Replicated Dev Container Features

Dev container features for [Replicated](https://www.replicated.com/) tooling.

## Features

| Feature | Description |
|---------|-------------|
| [`kots`](src/kots) | Replicated KOTS CLI (`kubectl kots`) |
| [`replicated`](src/replicated) | Replicated vendor CLI |
| [`troubleshoot`](src/troubleshoot) | Replicated Troubleshoot (`preflight` and `support-bundle` kubectl plugins) |

## Usage

Add to your `devcontainer.json`:

```json
{
  "features": {
    "ghcr.io/replicatedhq/devcontainer-features/kots:1": {},
    "ghcr.io/replicatedhq/devcontainer-features/replicated:1": {},
    "ghcr.io/replicatedhq/devcontainer-features/troubleshoot:1": {}
  }
}
```

## Local Development

Install the devcontainer CLI and run tests locally:

```bash
npm install -g @devcontainers/cli

# Test all features
devcontainer features test -p .

# Test a single feature
devcontainer features test -p . -f kots
```
