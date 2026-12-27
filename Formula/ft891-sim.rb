class Ft891Sim < Formula
  desc "Clean-room Rust simulator, TUI, and real-time station bridge for the Yaesu FT-891"
  homepage "https://github.com/rwjblue/ft891-sim"
  version "0.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rwjblue/ft891-sim/releases/download/v0.4.0/ft891-sim-v0.4.0-darwin-arm64.tar.gz"
      sha256 "6e3cec4cc78f8939fcda6599b58d1c1c336994210a5a383defa554f9e5715686"
    else
      url "https://github.com/rwjblue/ft891-sim/releases/download/v0.4.0/ft891-sim-v0.4.0-darwin-x64.tar.gz"
      sha256 "0490af2dde274d89a35f88baa179b08dde490c4835529e4fa1e159d5daaaa048"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rwjblue/ft891-sim/releases/download/v0.4.0/ft891-sim-v0.4.0-linux-arm64-gnu.tar.gz"
      sha256 "60fc18deb0535afcd37b293152848061e3fc5919e39830348cb0b69487d9614c"
    else
      url "https://github.com/rwjblue/ft891-sim/releases/download/v0.4.0/ft891-sim-v0.4.0-linux-x64-gnu.tar.gz"
      sha256 "5c0f0ca2fe08f39654fd23662f25a3adbfe1a3ffb2b6589eb410ac1f8fab5380"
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
