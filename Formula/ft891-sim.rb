class Ft891Sim < Formula
  desc "Clean-room Rust simulator, TUI, and real-time station bridge for the Yaesu FT-891"
  homepage "https://github.com/rwjblue/ft891-sim"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rwjblue/ft891-sim/releases/download/v0.2.0/ft891-sim-v0.2.0-darwin-arm64.tar.gz"
      sha256 "ef023aaba1ec7f7f6e4372d6ef90089464131544e6958e6c8477b7db2ccedc03"
    else
      url "https://github.com/rwjblue/ft891-sim/releases/download/v0.2.0/ft891-sim-v0.2.0-darwin-x64.tar.gz"
      sha256 "1782e6ea10684839028fa3cdc7f3bf2c215a12cce9a70065f97d2ccb62ff33b4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rwjblue/ft891-sim/releases/download/v0.2.0/ft891-sim-v0.2.0-linux-arm64-gnu.tar.gz"
      sha256 "23c3ea44903a34608adff3a1ba65cbc09eb561708d21107de30e3c1ea965f11b"
    else
      url "https://github.com/rwjblue/ft891-sim/releases/download/v0.2.0/ft891-sim-v0.2.0-linux-x64-gnu.tar.gz"
      sha256 "6a25e1a411501d0a4cecaef31ae27d3644b3e6e523fbcdeb24c1c73d05283fdd"
    end
  end

  def install
    bin.install Dir["bin/*"]
    lib.install Dir["libft891sim.*"]
  end

  test do
    assert_match "ft891-rig", shell_output("#{bin}/ft891-rig --help")
    assert_match "ft891-tui", shell_output("#{bin}/ft891-tui --help")
  end
end
