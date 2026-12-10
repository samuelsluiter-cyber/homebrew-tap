# samuelsluiter-cyber/homebrew-tap

Official Homebrew Cask tap for native macOS Swift apps by [Samuel Sluiter](https://samuelsluiter-cyber.github.io/).

## Install

```zsh
brew install --cask samuelsluiter-cyber/tap/dualsensemac
brew install --cask samuelsluiter-cyber/tap/pianoflow
```

Or tap first:

```zsh
brew tap samuelsluiter-cyber/tap
brew install --cask dualsensemac
brew install --cask pianoflow
```

> **Note (ad-hoc signed open-source builds):** If macOS Gatekeeper warns on first launch, run `xattr -cr /Applications/DualSenseMac.app` (or `PianoFlow.app`).
