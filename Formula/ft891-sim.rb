class Ft891Sim < Formula
  desc "Clean-room Rust simulator, TUI, and real-time station bridge for the Yaesu FT-891"
  homepage "https://github.com/rwjblue/ft891-sim"
  version "0.2.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rwjblue/ft891-sim/releases/download/v0.2.1/ft891-sim-v0.2.1-darwin-arm64.tar.gz"
      sha256 "59197a99c23439b919c3eb2250ad3ca977dd3787177c9d2463b2fc3611a5fea2"
    else
      url "https://github.com/rwjblue/ft891-sim/releases/download/v0.2.1/ft891-sim-v0.2.1-darwin-x64.tar.gz"
      sha256 "13ce1005cb0fa8a4262bfd6fea6587adeb5b8be1970e091d8d1e46d419f6efa0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rwjblue/ft891-sim/releases/download/v0.2.1/ft891-sim-v0.2.1-linux-arm64-gnu.tar.gz"
      sha256 "236ff392d3e1f44f76949945becea010ce0a74821afb3647eb069ef1ad7f479d"
    else
      url "https://github.com/rwjblue/ft891-sim/releases/download/v0.2.1/ft891-sim-v0.2.1-linux-x64-gnu.tar.gz"
      sha256 "c93d934f1b23ee5ae0e974ce98d1af182b36ad9580ff3522d856a905d0f8f226"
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
