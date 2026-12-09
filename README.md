# cavi-ai/homebrew-tap

Homebrew tap for cavi-ai releases, addressed as `cavi-ai/tap` and served from
cavi-ai.xyz.

```bash
brew tap cavi-ai/tap https://cavi-ai.xyz/git/homebrew-tap.git
brew install cavi-ai/tap/bobby-browser
brew install cavi-ai/tap/mlx-agent
```

A tap added earlier moves to the new remote in place:

```bash
brew tap --custom-remote cavi-ai/tap https://cavi-ai.xyz/git/homebrew-tap.git
```

## Formulae

| Formula | Installs | Platforms | Releases |
|---|---|---|---|
| `bobby-browser` | `bobby`, `mcp-gateway`, `acp-gateway` | macOS arm64, Linux x64 | [cavi-ai.xyz/runtimes/bobby-browser](https://cavi-ai.xyz/runtimes/bobby-browser/) |
| `mcpeval` | `mcpeval`, `mcpeval-demo` | macOS arm64, Linux x64 | [crates.io/crates/mcpeval](https://crates.io/crates/mcpeval) |
| `mlx-agent` | `mlx-agent`, `mlx-agent-mcp` | Python 3.15 | [pypi.org/project/mlx-agent](https://pypi.org/project/mlx-agent/) |

`bobby-browser` and `mcpeval` install checksummed binaries from
`https://cavi-ai.xyz/downloads/`. `mlx-agent` installs the CLI and MCP server
from a checksummed PyPI source distribution. Optional model runtimes are
installed separately.

## Updating a formula

For `bobby-browser` and `mcpeval`, bump the version and copy each digest from
the `.sha256` file published beside its archive:

```bash
curl -fsSL "https://cavi-ai.xyz/downloads/bobby-browser/v$VERSION/bobby-browser-$VERSION-macos-arm64.tar.gz.sha256"
```

For `mlx-agent`, update the PyPI source URL and SHA-256 for the published version.
