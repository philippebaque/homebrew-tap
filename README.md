# Homebrew Tap

Official Homebrew Tap for macOS applications by Philippe BAQUÉ:

- **ClarityPDF** ([repo](https://github.com/philippebaque/ClarityPDF)) — PDF compressor preserving readability (Universal `arm64` + `x86_64`).
- **LastPass Vault** ([repo](https://github.com/philippebaque/LastPass-Vault)) — Standalone native macOS LastPass client (Universal `arm64` + `x86_64`).

## Install

```bash
brew install --cask --no-quarantine philippebaque/tap/claritypdf
brew install --cask --no-quarantine philippebaque/tap/lastpass-vault
```

Or add the tap first:

```bash
brew tap philippebaque/tap
brew install --cask --no-quarantine claritypdf
```

## Upgrade

```bash
brew upgrade --cask claritypdf
```

## Uninstall

```bash
brew uninstall --cask --zap claritypdf
```
