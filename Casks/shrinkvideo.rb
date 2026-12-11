cask "shrinkvideo" do
  version "0.3.1"
  sha256 "7efaa08510942e68ae6a5d40693e068af02a02bbbf933691c5b5278b065a3dac"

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
