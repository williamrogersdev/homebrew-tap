# Formula template. Rendered by scripts/render-homebrew.sh at release time.
# The result goes to Formula/mulchie-cli.rb in the tap.
class MulchieCli < Formula
  desc "Command-line monitor and optimizer for machines running many AI agents"
  homepage "https://mulchie.com"
  version "0.3.0"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/williamrogersdev/mulchie/releases/download/v#{version}/mulchie-aarch64-apple-darwin.tar.gz"
      sha256 "fc067b1b63c6151b1640543f4f0c2f2af3b8ee73123132f1b3fe736090fb5d1d"
    end
    on_intel do
      url "https://github.com/williamrogersdev/mulchie/releases/download/v#{version}/mulchie-x86_64-apple-darwin.tar.gz"
      sha256 "80479d4178f1d5fc147da732a6a9ba3c4947c29362d6ded6781a0a8ecbd2e2f5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/williamrogersdev/mulchie/releases/download/v#{version}/mulchie-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "be22eedb0eaa646fbf0e3c38e26247e7a8a292a9cd3f98d3e363607c6001608b"
    end
    on_intel do
      url "https://github.com/williamrogersdev/mulchie/releases/download/v#{version}/mulchie-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "66357c4a611919dd8d6dcc3aa03cd2f5f08b2c8519cec6c6aac88e2c7075f0d3"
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
