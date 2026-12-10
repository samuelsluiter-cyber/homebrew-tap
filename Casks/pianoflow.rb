cask "pianoflow" do
  version "1.0.0"
  sha256 "01feea46e02c25d7c54861f3fa879056090529b425e74bd86de4676059cccb4b"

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
