# frozen_string_literal: true

cask "lastpass-vault" do
  version "2.2.4"
  sha256 "de1d46efdb56f7edd13c05857e52cdef0ae262838968b6d5938bd0c2affa939d"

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
