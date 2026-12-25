cask "thyra" do
  version "0.1.426"
  sha256 "3b97d798e424388de695e47fca0376bf57bf42a2e48e70122735a38b0093cf5d"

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
