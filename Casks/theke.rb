cask "theke" do
  version "0.0.1"
  sha256 "c8bb37befcd04ab283cbb07bc0fc875dddf073f94e413146e7202a4e1cfeedf5"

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
