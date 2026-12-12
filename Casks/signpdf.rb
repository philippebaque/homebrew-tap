# frozen_string_literal: true

cask "signpdf" do
  arch arm: "arm64", intel: "x64"

  version "1.0.3"
  sha256 arm:   "1f8c247ab20de16e372bc54dd4df45d126e2a9e26c3a8b3ae3bf2cf72b8f8c31",
         intel: "a12a3354a2a75a65ce9535f06f0f5c096ff763f96eb65c84e482d7fd322a8b72"

  url "https://github.com/philippebaque/SignPDF/releases/download/v#{version}/SignPDF-#{version}-mac-#{arch}.dmg"
  name "SignPDF"
  desc "Place visual signature images onto PDF pages with background removal"
  homepage "https://github.com/philippebaque/SignPDF"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "SignPDF.app"

  zap trash: [
    "~/Library/Application Support/SignPDF",
    "~/Library/Preferences/com.philippebaque.signpdf.plist",
    "~/Library/Saved Application State/com.philippebaque.signpdf.savedState",
  ]

  caveats <<~EOS
    This app is not notarized with an Apple Developer ID.
    If macOS Gatekeeper blocks the first launch, run:
      xattr -cr "/Applications/SignPDF.app"
  EOS
end
