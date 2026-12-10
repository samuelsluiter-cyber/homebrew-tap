cask "dualsensemac" do
  version "2.0.0"
  sha256 "3cba11615e57e6edc1a8ad7a089ba1410d823752eb206f7ef9b1d73e703c8230"

  url "https://github.com/samuelsluiter-cyber/DualSenseMac/releases/download/v#{version}/DualSenseMac-#{version}-macOS-arm64.zip"
  name "DualSenseMac"
  desc "Native macOS app for PS5 DualSense & DS4: Mac control, Adaptive Triggers & Audio-to-Haptics"
  homepage "https://github.com/samuelsluiter-cyber/DualSenseMac"

  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

  app "DualSenseMac.app"

  zap trash: [
    "~/Library/Application Support/DualSenseMac",
    "~/Library/Preferences/de.samuelsluiter.DualSenseMac.plist",
  ]

  caveats <<~EOS
    DualSenseMac is ad-hoc signed (open-source build without a paid Apple Developer ID).
    If macOS Gatekeeper blocks the first launch, run:
      xattr -cr /Applications/DualSenseMac.app
  EOS
end
