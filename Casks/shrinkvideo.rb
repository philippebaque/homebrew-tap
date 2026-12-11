cask "shrinkvideo" do
  version "0.2.0"
  sha256 "cdd842b95ff7fd4c1687adc9fcadcbdf1662dc28118036c4fff6b3fba714380e"

  url "https://github.com/philippebaque/ShrinkVideo/releases/download/v#{version}/ShrinkVideo_#{version}_universal.dmg"
  name "ShrinkVideo"
  desc "Cross-platform video compressor for POD and web delivery"
  homepage "https://github.com/philippebaque/ShrinkVideo"

  depends_on formula: "ffmpeg"

  app "ShrinkVideo.app"

  zap trash: [
    "~/Library/Application Support/fr.baque.shrinkvideo",
    "~/Library/Preferences/fr.baque.shrinkvideo.plist",
    "~/Library/Caches/fr.baque.shrinkvideo",
  ]

  caveats <<~EOS
    This app is not notarized with an Apple Developer ID.
    If macOS Gatekeeper blocks the first launch, install with:
      brew install --cask --no-quarantine philippebaque/tap/shrinkvideo
    Or run:
      xattr -cr "/Applications/ShrinkVideo.app"
  EOS
end
