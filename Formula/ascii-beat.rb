class AsciiBeat < Formula
  desc "Beat-synced ASCII & Braille visualizer for Spotify in the terminal"
  homepage "https://github.com/samuelsluiter-cyber/ascii-beat"
  url "https://github.com/samuelsluiter-cyber/ascii-beat/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "d6f8df09fb04a791f52db5f389586204b34b76117498bb274e9bd115caaf27ec"
  license "MIT"

  depends_on :macos
  depends_on "numpy"
  depends_on "pillow"
  depends_on "python@3.14"

  def install
    libexec.install "ascii_beat"

    if OS.mac? && MacOS.version >= :sonoma && File.exist?("/usr/bin/swiftc")
      arch = Hardware::CPU.arm? ? "arm64" : "x86_64"
      system "/usr/bin/swiftc", "-O", "-swift-version", "5",
             "-target", "#{arch}-apple-macos14.2",
             "helper/audiotap.swift",
             "-o", buildpath/"audiotap",
             "-Xlinker", "-sectcreate", "-Xlinker", "__TEXT",
             "-Xlinker", "__info_plist", "-Xlinker", "helper/Info.plist"
      system "/usr/bin/codesign", "-s", "-", "--force",
             "--identifier", "beat.ascii.audiotap",
             buildpath/"audiotap"
      libexec.install buildpath/"audiotap"
    elsif File.exist?("helper/audiotap")
      libexec.install "helper/audiotap"
    end

    python3 = Formula["python@3.14"].opt_bin/"python3.14"
    (bin/"asciibeat").write <<~ZSH
      #!/bin/zsh
      set -e
      if [[ "$1" == "--window" ]]; then
        shift
        if [[ -d "/Applications/Ghostty.app" || -d "$HOME/Applications/Ghostty.app" ]]; then
          exec open -na Ghostty.app --args \\
            --font-size="${ASCIIBEAT_FONT:-8}" --font-thicken=true \\
            --minimum-contrast=1 \\
            --background=#010002 --foreground=#e6d8ff \\
            --background-opacity=1 --background-blur=false \\
            --window-padding-x=0 --window-padding-y=0 \\
            --maximize=true --window-save-state=never --title=ascii.beat \\
            -e "$0" "$@"
        fi
        echo "ascii.beat: Ghostty.app nicht gefunden – starte im aktuellen Terminal." >&2
      fi
      export ASCIIBEAT_HELPER="#{libexec}/audiotap"
      export PYTHONPATH="#{libexec}${PYTHONPATH:+:$PYTHONPATH}"
      exec "#{python3}" -m ascii_beat "$@"
    ZSH
    chmod 0755, bin/"asciibeat"
  end

  def caveats
    <<~EOS
      Start ascii.beat in your current terminal:
        asciibeat

      Or in a dedicated maximized Ghostty window:
        asciibeat --window

      Demo mode (without Spotify):
        asciibeat --demo 125

      On first run with Spotify, grant "System Audio Recording" permission to your
      terminal app so ascii.beat can sync to Spotify audio directly.

      Want the native macOS Metal app as well?
        brew install --cask samuelsluiter-cyber/tap/ascii-beat
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/asciibeat --version")
    output = shell_output("#{bin}/asciibeat --demo 125 --no-audio --no-tv --bench 0.2 --size 80x24")
    assert_match "ascii.beat bench", output
  end
end
