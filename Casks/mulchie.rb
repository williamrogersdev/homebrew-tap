# From the release assets on corplyai/mulchie-releases (SHA256SUMS).
cask "mulchie" do
  version "0.5.0"
  sha256 "dff4bcdfce0d6447ec6f948e3f23fed5f9149f14b2ba70903769ae32535a6c87"

  url "https://github.com/corplyai/mulchie-releases/releases/download/v#{version}/Mulchie_#{version}_universal.dmg"
  name "Mulchie"
  desc "Keeps machines running many AI agents healthy"
  homepage "https://mulchie.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  # Homebrew casks cannot declare a conflict with a formula; mulchie-cli declares it.
  depends_on macos: :monterey

  app "Mulchie.app"
  # The command-line tool ships inside the app as a sidecar.
  binary "#{appdir}/Mulchie.app/Contents/MacOS/mulchie"

  zap trash: [
    "~/Library/Application Support/dev.mulchie.desktop",
    "~/Library/Caches/dev.mulchie.desktop",
    "~/Library/Preferences/dev.mulchie.desktop.plist",
    "~/Library/Saved Application State/dev.mulchie.desktop.savedState",
  ]
  # ~/.config/mulchie (settings, token, backups) is deliberately not listed.
end
