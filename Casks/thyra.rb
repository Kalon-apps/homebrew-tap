cask "thyra" do
  version "0.0.2"
  sha256 "4f8d4abbbbd784de4946bca4de72d1abdc2f23d320670e72e7d55c1b60e4b3f1"

  url "https://github.com/Kalon-apps/Thyra/releases/download/v#{version}/thyra-#{version}-arm64.dmg"
  name "Thyra"
  desc "Keyboard launcher"
  homepage "https://github.com/Kalon-apps/Thyra"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Thyra.app"

  uninstall quit: "dev.thyra.Thyra"

  zap trash: [
    "~/.config/thyra",
    "~/.local/share/thyra",
    "~/Library/Caches/thyra",
    "~/Library/Preferences/dev.thyra.Thyra.plist",
  ]

  caveats <<~EOS
    macOS stops this app the first time, because it is not registered with Apple.
    Open it once, then go to System Settings, Privacy & Security, and click "Open Anyway".
  EOS
end
