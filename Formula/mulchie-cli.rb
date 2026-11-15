# Formula template. Rendered by scripts/render-homebrew.sh at release time.
# The result goes to Formula/mulchie-cli.rb in the tap.
class MulchieCli < Formula
  desc "Command-line monitor and optimizer for machines running many AI agents"
  homepage "https://mulchie.com"
  version "0.3.0-rc.5"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/williamrogersdev/mulchie/releases/download/v#{version}/mulchie-aarch64-apple-darwin.tar.gz"
      sha256 "07dd7b6e571e9a291656c58082ad36070bc7799d2bc179fbc534124df567e81e"
    end
    on_intel do
      url "https://github.com/williamrogersdev/mulchie/releases/download/v#{version}/mulchie-x86_64-apple-darwin.tar.gz"
      sha256 "02e52b18b980b134058f75e94184212a9c1a136a6fa0ccae97692713fb2b9213"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/williamrogersdev/mulchie/releases/download/v#{version}/mulchie-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c2d73459fc2a4e1f15b21a376f6c33cdfb5b93b379e0b132eeaa33d5ae74a286"
    end
    on_intel do
      url "https://github.com/williamrogersdev/mulchie/releases/download/v#{version}/mulchie-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9e32470c465241cd10165d97f924b367806f34bf73c63e8fbc67a0f6637eef7d"
    end
  end

  # The cask also links a `mulchie` binary into the same bin directory.
  conflicts_with cask: "mulchie", because: "both install a `mulchie` command"

  def install
    bin.install "mulchie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mulchie --version")
  end
end
