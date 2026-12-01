cask "lastpass-vault" do
  version "2.2.3"
  sha256 "b3471290861df7e4a6d39265f13a7e330055899b24f9a642038f18efa69ab8c8"

  url "https://github.com/philippebaque/LastPass-Vault/releases/download/v#{version}/LastPass.Vault.dmg"
  name "LastPass Vault"
  desc "Standalone native LastPass client in Rust & Tauri"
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
