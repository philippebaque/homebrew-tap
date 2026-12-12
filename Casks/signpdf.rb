# frozen_string_literal: true

cask "signpdf" do
  arch arm: "arm64", intel: "x64"

  version "1.0.2"
  sha256 arm:   "34b5436b15b0e6c61bf53f4447ba2658a812997cdb69e77b8fc786c7ba0ed82a",
         intel: "fd339e5e7dde57aaa167e2126d462150a8a45689184c4f35d94525ae3a069e81"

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
