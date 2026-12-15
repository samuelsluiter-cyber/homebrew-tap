cask "pianoflow" do
  version "1.1.0"
  sha256 "00c660d1b0ad9b4630b1dfe6744acda64146fe2da50a32ee3000554419bcba21"

  url "https://github.com/samuelsluiter-cyber/PianoFlow/releases/download/v#{version}/PianoFlow-#{version}-macOS-arm64.zip"
  name "PianoFlow"
  desc "Native SwiftUI piano learning app with real vector sheet music engraving & mic pitch detection"
  homepage "https://github.com/samuelsluiter-cyber/PianoFlow"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "PianoFlow.app"

  zap trash: [
    "~/Library/Application Support/PianoFlow",
    "~/Library/Preferences/de.samuel.pianoflow.plist",
  ]

  caveats <<~EOS
    PianoFlow is ad-hoc signed (open-source build without a paid Apple Developer ID).
    If macOS Gatekeeper blocks the first launch, run:
      xattr -cr /Applications/PianoFlow.app
  EOS
end
