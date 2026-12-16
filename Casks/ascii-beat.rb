cask "ascii-beat" do
  version "1.0.0"
  sha256 "020c05510772c8a8ddb151f8227f0779c3a25477f6ccd25dfca418858236ff8d"

  url "https://github.com/samuelsluiter-cyber/ascii-beat/releases/download/v#{version}/ascii.beat-#{version}-macOS-arm64.zip"
  name "ascii.beat"
  desc "Beat-synced ASCII & Metal visualizer studio for Spotify on macOS"
  homepage "https://github.com/samuelsluiter-cyber/ascii-beat"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"
  depends_on formula: "samuelsluiter-cyber/tap/ascii-beat"

  app "ascii.beat.app"

  zap trash: [
    "~/.cache/ascii-beat",
    "~/.config/ascii-beat",
    "~/Library/Logs/ascii-beat-service.log",
    "~/Library/Preferences/local.samuel.asciibeat.mac.plist",
  ]

  caveats <<~EOS
    ascii.beat is ad-hoc signed (open-source build without a paid Apple Developer ID).
    If macOS Gatekeeper blocks the first launch, run:
      xattr -cr /Applications/ascii.beat.app
  EOS
end
