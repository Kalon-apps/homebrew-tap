cask "kalon" do
  version "0.0.3.251"
  sha256 "65c524403ff3f3a9ab939259291f0005758634c5aaca8d35043dddc51f314340"

  url "https://github.com/Kalon-apps/Kalon/releases/download/v#{version}/kalon-#{version}-arm64.dmg"
  name "Kalon"
  desc "Status bar that takes its colours from the wallpaper"
  homepage "https://github.com/Kalon-apps/Kalon"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Kalon.app"
  app "Kalon Settings.app"

  uninstall quit: [
    "dev.kalon.Kalon",
    "dev.kalon.Settings",
  ]

  zap trash: [
    "~/.config/kalon",
    "~/Library/Application Support/Kalon",
    "~/Library/Caches/Kalon",
    "~/Library/Logs/Kalon",
    "~/Library/Preferences/dev.kalon.Kalon.plist",
    "~/Library/Preferences/dev.kalon.Settings.plist",
  ]

  caveats <<~EOS
    macOS stops this app the first time, because it is not registered with Apple.
    Open it once, then go to System Settings, Privacy & Security, and click "Open Anyway".
  EOS
end
