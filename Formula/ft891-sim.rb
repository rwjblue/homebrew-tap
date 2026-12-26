class Ft891Sim < Formula
  desc "Clean-room Rust simulator, TUI, and real-time station bridge for the Yaesu FT-891"
  homepage "https://github.com/rwjblue/ft891-sim"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rwjblue/ft891-sim/releases/download/v0.3.0/ft891-sim-v0.3.0-darwin-arm64.tar.gz"
      sha256 "ba3b74b15e6f652f6c76189172572ed91b720322d1ee34002371198e2ffa8781"
    else
      url "https://github.com/rwjblue/ft891-sim/releases/download/v0.3.0/ft891-sim-v0.3.0-darwin-x64.tar.gz"
      sha256 "b01dee3371d28d28f025e799274466e0ae63e73516369ea5a460e4f298eb2a48"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rwjblue/ft891-sim/releases/download/v0.3.0/ft891-sim-v0.3.0-linux-arm64-gnu.tar.gz"
      sha256 "b5015fe5cad2cd008c4dd4e54bfbafd0ab7e40118cf9fb37aa0810a6c5b79de8"
    else
      url "https://github.com/rwjblue/ft891-sim/releases/download/v0.3.0/ft891-sim-v0.3.0-linux-x64-gnu.tar.gz"
      sha256 "e92a56714ca5995323448bb070c27bdc076bd2e9eaacb3c1dd969dabac89dc0b"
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
