# nix-apm

Nix flake for installing [Microsoft APM (Agent Package Manager)](https://github.com/microsoft/apm) from GitHub releases.

## Usage with Devbox

### Минимальный вариант (текущая версия из `flake.nix`)

```json
{
  "packages": [
    "github:dealenx/nix-apm"
  ]
}
```

### Вариант с указанием версии (через git-тег)

Every release is tagged (`v<version>`) in this repo. Point devbox at the tag:

```json
{
  "packages": [
    "github:dealenx/nix-apm/v0.28.0"
  ]
}
```

## How a new version is published

1. Bump `version` in `flake.nix`.
2. Update the four `sha256` hashes — get them from the release assets
   (`apm-<platform>.tar.gz.sha256`).
3. Commit, push, and tag:

   ```bash
   git tag v0.28.0
   git push origin v0.28.0
   ```

4. Users then `devbox add github:dealenx/nix-apm/v0.28.0`.
