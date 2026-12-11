cask "shrinkvideo" do
  version "0.3.0"
  sha256 "6ba9825ae971429b82f3cedb0af913087a5cc23ff591071c14dced919be3fc48"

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
