# Flakes for C4DT

Nix flakes for tools we use with [devbox](https://www.jetify.com/devbox).

| Package | Source |
|---------|--------|
| `abra`  | `c4dt` branch of [c4dt/abra](https://git.coopcloud.tech/c4dt/abra) |

## Using with devbox

```json
{
  "packages": ["github:c4dt/flakes#abra"]
}
```

Or via command line:

```bash
devbox add github:c4dt/flakes#abra
```

`devbox.lock` pins the commit of this repo, and with it the abra commit.
To move to the latest abra, run `devbox update` and commit `devbox.lock`.

## Updating

A daily GitHub Action runs `nix flake update abra`, builds `.#abra` and
commits the new `flake.lock`. Run it on demand from the Actions tab, or locally:

```bash
nix flake update abra
nix build .#abra && ./result/bin/abra --version
```

## Building from source

There is no binary cache yet: the first `devbox` shell after an update builds
abra locally, which takes about a minute.
