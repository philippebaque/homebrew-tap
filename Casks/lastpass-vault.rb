cask "lastpass-vault" do
  version "2.1.3"
  sha256 "ff064f7147f2f0b90d0306053d3544df68dd0501e62d7ffd2e9513769e23fafe"

  url "https://github.com/philippebaque/LastPass-Vault/releases/download/v#{version}/LastPass.Vault.dmg"
  name "LastPass Vault"
  desc "Standalone native macOS LastPass client in Rust & Tauri"
  homepage "https://github.com/philippebaque/LastPass-Vault"

  app "LastPass Vault.app"

  zap trash: [
    "~/Library/Application Support/com.philoxera.lastpass-mac",
    "~/Library/Preferences/com.philoxera.lastpass-mac.plist",
    "~/Library/Caches/com.philoxera.lastpass-mac",
  ]

  caveats <<~EOS
    This app is not notarized with an Apple Developer ID.
    If macOS Gatekeeper blocks the first launch, install with:
      brew install --cask --no-quarantine philippebaque/tap/lastpass-vault
    Or run:
      xattr -cr "/Applications/LastPass Vault.app"
  EOS
end
