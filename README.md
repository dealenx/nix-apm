# nix-apm

Nix flake for installing [Microsoft APM (Agent Package Manager)](https://github.com/microsoft/apm) from GitHub releases.

## Usage with Devbox

### Минимальный вариант (текущая версия из flake)

```json
{
  "packages": [
    "github:dealenx/nix-apm"
    ]
}
```

### Вариант с указанием версии

The APM version is pinned inside `flake.nix` (`version` + matching `sha256`
hashes per platform). To install a specific release:

1. Set the desired version in `flake.nix`:

   ```nix
   version = "0.27.0";
   ```

2. Update the four `sha256` hashes. Get them from the release assets
   (`apm-<platform>.tar.gz.sha256`) or by building once and copying the hash
   nix reports.

3. Commit and push, then refresh in devbox:

   ```bash
   devbox add github:dealenx/nix-apm
   devbox update github:dealenx/nix-apm
   ```

> Note: `github:dealenx/nix-apm/v0.28.0` does **not** work — the flake has no
> version tags, so nix would resolve `/v0.28.0` as a git ref and fail.
