cask "claritypdf" do
  version "0.2.1"
  sha256 "ce0b648d34f28fdc679d8b273d959af90b65183c8eff38b42076afb1bef0a853"

  url "https://github.com/philippebaque/ClarityPDF/releases/download/v#{version}/ClarityPDF_#{version}_universal.dmg"
  name "ClarityPDF"
  desc "Cross-platform PDF compressor preserving readability"
  homepage "https://github.com/philippebaque/ClarityPDF"

  app "ClarityPDF.app"

  zap trash: [
    "~/Library/Application Support/fr.baque.claritypdf",
    "~/Library/Preferences/fr.baque.claritypdf.plist",
    "~/Library/Caches/fr.baque.claritypdf",
  ]

  caveats <<~EOS
    This app is not notarized with an Apple Developer ID.
    If macOS Gatekeeper blocks the first launch, install with:
      brew install --cask --no-quarantine philippebaque/tap/claritypdf
    Or run:
      xattr -cr "/Applications/ClarityPDF.app"
  EOS
end
