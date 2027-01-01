class Ft891Sim < Formula
  desc "Clean-room Rust simulator, TUI, and real-time station bridge for the Yaesu FT-891"
  homepage "https://github.com/rwjblue/ft891-sim"
  version "0.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rwjblue/ft891-sim/releases/download/v0.5.0/ft891-sim-v0.5.0-darwin-arm64.tar.gz"
      sha256 "b43acf1dbe08839466ba8bb6eff9c30e9586836b9e63e5d429f31d895493b6c2"
    else
      url "https://github.com/rwjblue/ft891-sim/releases/download/v0.5.0/ft891-sim-v0.5.0-darwin-x64.tar.gz"
      sha256 "b4ccef14b0e987fbee3f86c2208704b0b27c98782a920026f0759a8258cdc523"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rwjblue/ft891-sim/releases/download/v0.5.0/ft891-sim-v0.5.0-linux-arm64-gnu.tar.gz"
      sha256 "9038955f6178213fcc94e54ca71650faa45099e54a3211a08d94643115cd9f51"
    else
      url "https://github.com/rwjblue/ft891-sim/releases/download/v0.5.0/ft891-sim-v0.5.0-linux-x64-gnu.tar.gz"
      sha256 "72ccb3e318a2bf1d9c95b2a242533d942ee41d70f9999c0012e834eb5fc9b32b"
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
