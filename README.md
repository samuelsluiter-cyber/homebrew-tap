# samuelsluiter-cyber/homebrew-tap

Official Homebrew tap (Formulae & Casks) for macOS apps and CLI tools by [Samuel Sluiter](https://samuelsluiter-cyber.github.io/).

## Install

### CLI Formulae

```zsh
brew install samuelsluiter-cyber/tap/ascii-beat
```

### macOS App Casks

```zsh
brew install --cask samuelsluiter-cyber/tap/ascii-beat
brew install --cask samuelsluiter-cyber/tap/dualsensemac
brew install --cask samuelsluiter-cyber/tap/pianoflow
```

Or tap first:

```zsh
brew tap samuelsluiter-cyber/tap
brew install ascii-beat
brew install --cask ascii-beat
brew install --cask dualsensemac
brew install --cask pianoflow
```

> **Note (ad-hoc signed open-source builds):** If macOS Gatekeeper warns on first launch, run `xattr -cr /Applications/ascii.beat.app` (or `DualSenseMac.app` / `PianoFlow.app`).
