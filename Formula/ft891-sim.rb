class Ft891Sim < Formula
  desc "Clean-room Rust simulator, TUI, and real-time station bridge for the Yaesu FT-891"
  homepage "https://github.com/rwjblue/ft891-sim"
  version "0.4.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rwjblue/ft891-sim/releases/download/v0.4.1/ft891-sim-v0.4.1-darwin-arm64.tar.gz"
      sha256 "223bb957386af8ae6495c1155bc64783095de130748ef1a4de045221505c6217"
    else
      url "https://github.com/rwjblue/ft891-sim/releases/download/v0.4.1/ft891-sim-v0.4.1-darwin-x64.tar.gz"
      sha256 "0b2bce03347bf598abd366f6adb2cb2289fe5babffc1fc70bd2fb6cc0efd16e5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rwjblue/ft891-sim/releases/download/v0.4.1/ft891-sim-v0.4.1-linux-arm64-gnu.tar.gz"
      sha256 "c093c7d54953638b30ee18b4ba2e9854e94c0a0c4a218feff342548f14f8f536"
    else
      url "https://github.com/rwjblue/ft891-sim/releases/download/v0.4.1/ft891-sim-v0.4.1-linux-x64-gnu.tar.gz"
      sha256 "4ea49d93841897eb08551cfa252a1c28048276b14ff8cffaa1182f5802a81148"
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
