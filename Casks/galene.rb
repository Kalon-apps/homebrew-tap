cask "galene" do
  version "0.0.2"
  sha256 "727c726a195a4352bd0c26f52cfde90f725203da41d338bb0dc1177f515a4ce8"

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
