cask "selis" do
  version "0.0.2"
  sha256 "80192a3a737dbb90717f3587141ea91d041b7df33012ce3bb5f92d70582886da"

  url "https://github.com/Kalon-apps/Selis/releases/download/v#{version}/selis-#{version}-arm64.dmg"
  name "Selis"
  desc "PDF reader for the keyboard and the trackpad"
  homepage "https://github.com/Kalon-apps/Selis"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Selis.app"
  binary "#{appdir}/Selis.app/Contents/MacOS/selis"

  uninstall quit: "dev.selis.Selis"

  zap trash: [
    "~/.config/selis",
    "~/Library/Application Support/Selis",
    "~/Library/Preferences/dev.selis.Selis.plist",
  ]

  caveats <<~EOS
    macOS stops this app the first time, because it is not registered with Apple.
    Open it once, then go to System Settings, Privacy & Security, and click "Open Anyway".
  EOS
end
