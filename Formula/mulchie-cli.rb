# From the release assets on corplyai/mulchie-releases (SHA256SUMS).
class MulchieCli < Formula
  desc "Command-line monitor and optimizer for machines running many AI agents"
  homepage "https://mulchie.com"
  version "0.5.0"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/corplyai/mulchie-releases/releases/download/v#{version}/mulchie-aarch64-apple-darwin.tar.gz"
      sha256 "683531356437304ef8aa23ba0dbd26a2038780df7afe678f41e6f608e82572cf"
    end
    on_intel do
      url "https://github.com/corplyai/mulchie-releases/releases/download/v#{version}/mulchie-x86_64-apple-darwin.tar.gz"
      sha256 "57d98b973f6fcfe859ef5ee6f927144ab9f6453c3918304f9ca8a5e1c9444e87"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/corplyai/mulchie-releases/releases/download/v#{version}/mulchie-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fe85288422f9a7579094af7e3b5895bc9b05980177366b9c3c949a633e0fcc12"
    end
    on_intel do
      url "https://github.com/corplyai/mulchie-releases/releases/download/v#{version}/mulchie-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f94b34e7c5d1e0ca6d33a9cf58e12031bddbf7872b68c3bb85794794b5041db5"
    end
  end

  # The cask also links a `mulchie` binary into the same bin directory.
  conflicts_with cask: "mulchie", because: "both install a `mulchie` command"

  def install
    # The tarball unpacks into one directory holding the CLI and the daemon.
    bin.install "mulchie", "mulchied"
  end

  def caveats
    "Start the background service with: mulchie service install"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mulchie --version")
  end
end
