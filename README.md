# Homebrew Tap

Official Homebrew Tap for macOS applications by Philippe BAQUÉ:

- **ClarityPDF** ([repo](https://github.com/philippebaque/ClarityPDF)) — PDF compressor preserving readability (Universal `arm64` + `x86_64`).
- **LastPass Vault** ([repo](https://github.com/philippebaque/LastPass-Vault)) — Standalone native macOS LastPass client (Universal `arm64` + `x86_64`).
- **ShrinkVideo** ([repo](https://github.com/philippebaque/ShrinkVideo)) — Cross-platform video compressor for POD and web delivery (Universal `arm64` + `x86_64`).
- **SplitPDF** ([repo](https://github.com/philippebaque/SplitPDF)) — Visual PDF page splitter and concatenator (Universal `arm64` + `x86_64`).

## Install

```bash
brew install --cask philippebaque/tap/splitpdf
brew install --cask --no-quarantine philippebaque/tap/claritypdf
brew install --cask --no-quarantine philippebaque/tap/lastpass-vault
brew install --cask --no-quarantine philippebaque/tap/shrinkvideo
```

Or add the tap first:

```bash
brew tap philippebaque/tap
brew install --cask --no-quarantine shrinkvideo
```

## Upgrade

```bash
brew upgrade --cask shrinkvideo
```

## Uninstall

```bash
brew uninstall --cask --zap shrinkvideo
```
