cask "lastpass-vault" do
  version "2.2.0"
  sha256 "1d5b8dab4814c84beab820edb44a219d9f6706da1d63038eb05425153cfd224e"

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
