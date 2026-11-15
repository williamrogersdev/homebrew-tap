# Cask template. Rendered by scripts/render-homebrew.sh at release time.
# 0.3.0-rc.5 and 1544b5adb5d31b76e50f1e2aa6cd925a6aa9388b28127be32a908bc19858ae6b are filled in. The result goes to Casks/mulchie.rb in the tap.
cask "mulchie" do
  version "0.3.0-rc.5"
  sha256 "1544b5adb5d31b76e50f1e2aa6cd925a6aa9388b28127be32a908bc19858ae6b"

  url "https://github.com/williamrogersdev/mulchie/releases/download/v#{version}/Mulchie_#{version}_universal.dmg"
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
