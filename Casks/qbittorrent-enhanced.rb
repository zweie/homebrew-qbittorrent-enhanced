cask "qbittorrent-enhanced" do
  version "5.3.1.10"
  sha256 "edd2bef5f5e8a73b8c1bf9d2284d1bf363341cb3154a27de4d903a56ee6d0e72"

  url "https://github.com/c0re100/qBittorrent-Enhanced-Edition/releases/download/release-#{version}/qBittorrent-Enhanced-Edition-release-#{version}-macOS-universal.dmg"
  name "qBittorrent Enhanced Edition"
  desc "Bittorrent client"
  homepage "https://github.com/c0re100/qBittorrent-Enhanced-Edition"

  livecheck do
    url :url
    regex(/^release[._-]v?(\d+(?:\.\d+)+)$/i)
  end

  conflicts_with cask: [
    "c0re100-qbittorrent",
    "qbittorrent",
    "qbittorrent@lt20",
  ]

  depends_on macos: :ventura
  depends_on arch: :arm64

  app "qBittorrent.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/qBittorrent.app"],
        must_succeed: false,
        print_stderr: false
  end

  zap trash: [
    "~/.config/qBittorrent",
    "~/Library/Application Support/qBittorrent",
    "~/Library/Caches/qBittorrent",
    "~/Library/Preferences/org.qbittorrent.qBittorrent.plist",
    "~/Library/Preferences/qBittorrent",
    "~/Library/Saved Application State/org.qbittorrent.qBittorrent.savedState",
  ]

  caveats do
    puts <<~EOS
      This tap installs the upstream qBittorrent Enhanced Edition build, which is
      ad-hoc signed and not notarized by Apple. The cask removes the quarantine
      attribute after installation, but macOS may still block the app on first launch.
      If that happens, allow it in System Settings → Privacy & Security, or run:
        sudo xattr -dr com.apple.quarantine "#{appdir}/qBittorrent.app"
    EOS
  end
end
