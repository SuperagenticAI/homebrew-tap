# Superagentic AI Homebrew Tap

Official Homebrew tap for [Superagentic AI](https://super-agentic.ai) macOS apps and developer tools.

## Quick Install

Install any app directly (no separate `brew tap` step required):

```sh
# SuperQode for macOS (Apple Silicon, macOS 14+)
brew install --cask superagenticai/tap/superqode

# SuperagentOS for Mac (Apple Silicon, macOS 14+, includes saos-mac CLI)
brew install --cask superagenticai/tap/superagentos
```

Or tap once and install both:

```sh
brew tap SuperagenticAI/tap
brew install --cask superqode superagentos
```

## Available Casks

| Cask | App | Version | Includes | Source Releases |
| --- | --- | --- | --- | --- |
| `superqode` | **SuperQode** | `0.8.58` (`v2.52.0`) | `SuperQode.app` (signed & notarized, bundled Python engine) | [SuperagenticAI/superqode](https://github.com/SuperagenticAI/superqode/releases) |
| `superagentos` | **SuperagentOS** | `0.2.0` | `SuperagentOS.app` (signed & notarized) + `saos-mac` CLI on `PATH` | [SuperagenticAI/SuperagentOS-Mac](https://github.com/SuperagenticAI/SuperagentOS-Mac/releases) |

## Upgrade & Uninstall

```sh
# Upgrade installed casks
brew upgrade --cask superqode superagentos

# Uninstall
brew uninstall --cask superqode
brew uninstall --cask superagentos
```

## Requirements

- Apple Silicon Mac (`arm64`)
- macOS 14 (Sonoma) or later
- Every DMG is Developer ID signed, notarized by Apple, and verified by Homebrew against its SHA-256 checksum on GitHub Releases.

## License

Apache 2.0. See [LICENSE](LICENSE).
