# frozen_string_literal: true

cask "signpdf" do
  arch arm: "arm64", intel: "x64"

  version "1.0.1"
  sha256 arm:   "ef7438dfcd72002f9e4151b63ea465090ebaa4412b9b8c44b66e9be6f4ac5349",
         intel: "230048217a200041226b0e614d70499e95f82450c397cbc7cb98cb01386261ca"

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
