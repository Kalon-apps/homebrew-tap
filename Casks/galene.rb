cask "galene" do
  version "0.9.6.92"
  sha256 "52089afbe1b0dffbd708a7f7a560e840a2e03a2f398f6f37645db6d4238b9b7f"

  url "https://github.com/Kalon-apps/Galene/releases/download/v#{version}/galene-#{version}-arm64.dmg"
  name "Galene"
  desc "Tiling window manager"
  homepage "https://github.com/Kalon-apps/Galene"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Galene.app"
  binary "#{appdir}/Galene.app/Contents/MacOS/galenectl"

  uninstall quit: "dev.galene.Galene"

  zap trash: [
    "~/.config/galene",
    "~/Library/Preferences/dev.galene.Galene.plist",
  ]

  caveats <<~EOS
    macOS stops this app the first time, because it is not registered with Apple.
    Open it once, then go to System Settings, Privacy & Security, and click "Open Anyway".
  EOS
end
