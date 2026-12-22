# frozen_string_literal: true

cask "lastpass-vault" do
  version "2.2.5"
  sha256 "d0813d0ece1313e48c698513c179f6ea50eade2d439f4be6c9938b120fb1b8fe"

  url "https://github.com/philippebaque/LastPass-Vault/releases/download/v#{version}/LastPass.Vault.dmg"
  name "LastPass Vault"
  desc "Standalone native LastPass client in Rust & Tauri"
  homepage "https://github.com/philippebaque/LastPass-Vault"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "LastPass Vault.app"

  zap trash: [
    "~/Library/Application Support/com.philoxera.lastpass-mac",
    "~/Library/Caches/com.philoxera.lastpass-mac",
    "~/Library/Preferences/com.philoxera.lastpass-mac.plist",
  ]

  caveats <<~EOS
    This app is not notarized with an Apple Developer ID.
    If macOS Gatekeeper blocks the first launch, run:
      xattr -cr "/Applications/LastPass Vault.app"
  EOS
end
