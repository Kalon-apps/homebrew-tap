cask "theke" do
  version "0.1.239"
  sha256 "0739fbf61efecb89abe5c99cf20b268da05b9d9c87e769d62b24adbd10b85296"

  url "https://github.com/Kalon-apps/Theke/releases/download/v#{version}/theke-#{version}-arm64.dmg"
  name "Theke"
  desc "File manager for the keyboard and the mouse"
  homepage "https://github.com/Kalon-apps/Theke"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Theke.app"

  uninstall quit: "dev.theke.Theke"

  zap trash: [
    "~/.config/theke",
    "~/Library/Application Support/Theke",
    "~/Library/Preferences/dev.theke.Theke.plist",
  ]

  caveats <<~EOS
    macOS stops this app the first time, because it is not registered with Apple.
    Open it once, then go to System Settings, Privacy & Security, and click "Open Anyway".
  EOS
end
