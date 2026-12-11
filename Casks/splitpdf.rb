# frozen_string_literal: true

cask "splitpdf" do
  version "0.1.0"
  sha256 "ff8f34a55a8078b11b1ba9d0408739e9683a768ea39270770dc113bdb1a73b4a"

  url "https://github.com/philippebaque/SplitPDF/releases/download/v#{version}/SplitPDF_#{version}_universal.dmg"
  name "SplitPDF"
  desc "Visual PDF page splitter and concatenator"
  homepage "https://github.com/philippebaque/SplitPDF"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "SplitPDF.app"

  zap trash: [
    "~/Library/Application Support/fr.baque.splitpdf",
    "~/Library/Caches/fr.baque.splitpdf",
    "~/Library/Preferences/fr.baque.splitpdf.plist",
  ]

  caveats <<~EOS
    This app is not notarized with an Apple Developer ID.
    If macOS Gatekeeper blocks the first launch, run:
      xattr -cr "/Applications/SplitPDF.app"
  EOS
end
