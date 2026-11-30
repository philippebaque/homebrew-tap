cask "lastpass-vault" do
  version "2.1.2"
  sha256 "fb993ce1785482a4faeecb9c37b23304418d752f4cf5c19eab9391000b3dc97a"

  url "https://github.com/philippebaque/LastPass-Vault/releases/download/v#{version}/LastPass.Vault_0.1.0_universal.dmg"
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
