# homebrew-qbittorrent-enhanced

Homebrew tap for [qBittorrent Enhanced Edition](https://github.com/c0re100/qBittorrent-Enhanced-Edition) on Apple Silicon macOS.

The upstream app is ad-hoc signed and not notarized by Apple. The official
Homebrew cask is disabled because it fails the Gatekeeper check, so this tap
provides an `arm64`-only cask that removes the quarantine attribute after
installation.

## Requirements

- macOS Ventura (13) or newer
- Apple Silicon (`arm64`)

## Install

If the official `c0re100-qbittorrent` cask is already installed, remove it first
because both casks install the same app:

```bash
brew uninstall --cask c0re100-qbittorrent
```

Then install this tap:

```bash
brew tap zweie/qbittorrent-enhanced
brew trust zweie/qbittorrent-enhanced
brew install --cask qbittorrent-enhanced
```

Homebrew 7+ requires non-official taps to be trusted before their casks can be
loaded.

## Gatekeeper

The upstream build is ad-hoc signed and is not notarized by Apple. The cask
removes `com.apple.quarantine` from `/Applications/qBittorrent.app` after
installation so macOS does not block the first launch.

If macOS still blocks the app:

1. Open **System Settings → Privacy & Security** and allow the app, or
2. Run:

   ```bash
   sudo xattr -dr com.apple.quarantine /Applications/qBittorrent.app
   ```

This intentionally bypasses an Apple security check. Only install the app if you
trust the upstream project; the cask pins the downloaded DMG's SHA-256 checksum.

## Auto update

GitHub Actions checks for a new upstream release every 6 hours. When a release
is found, it uses `brew bump-cask-pr --write-only`, validates the updated cask
with `brew audit`, installs it into a temporary app directory, verifies that
the quarantine attribute is gone, and pushes the update directly to `main`.

To update locally:

```bash
brew update
brew upgrade --cask qbittorrent-enhanced
```

本仓库的 cask 和 CI 配置借助 Claude 编写。
