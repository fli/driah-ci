# driah-ci

Prebaked CI/CD container image for Driah platform builds.

## What's included

- **Base**: Node.js 24 (Debian Bookworm)
- **Package manager**: pnpm (via corepack)
- **Docker**: CLI + Buildx plugin
- **Database**: dbmate v2.28.0
- **Kubernetes**: kustomize v5.7.1
- **YAML processing**: yq v4.44.3
- **System tools**: git, curl, jq, tar, xz-utils

## Image Tags

- `latest` - Built from main branch
- `v*` - Release versions (e.g., `v1.0.0`)

## Usage

```yaml
container:
  image: ghcr.io/makenowthinklater/driah-ci:latest
```

Published to GitHub Container Registry (GHCR) at: `ghcr.io/makenowthinklater/driah-ci`