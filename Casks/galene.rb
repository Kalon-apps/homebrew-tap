cask "galene" do
  version "0.0.1"
  sha256 "78397048aba7e9753de50e743c7348094a6547bbd14e9c93e08b58eeb2f764ee"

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
