class Tuiword < Formula
  desc "MS-Word-compatible word processor for the terminal (Kitty graphics)"
  homepage "https://github.com/mkasa/homebrew-tap"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mkasa/homebrew-tap/releases/download/tuiword-v0.3.0/tuiword-darwin-arm64.tar.gz"
      sha256 "f809e4661304f7b435275bbc72430cabd3660eb4961ffd17117bc9206b263b3a"
    end
    on_intel do
      url "https://github.com/mkasa/homebrew-tap/releases/download/tuiword-v0.3.0/tuiword-darwin-amd64.tar.gz"
      sha256 "1046ca12f1c88552c7c15e8830d30329cb99323152be68860cd931eb3988f238"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mkasa/homebrew-tap/releases/download/tuiword-v0.3.0/tuiword-linux-arm64.tar.gz"
      sha256 "13b081c653a1c9e53d4dadc547ec21f28f2c994ba5448ccda7d2fb949c134c7a"
    end
    on_intel do
      url "https://github.com/mkasa/homebrew-tap/releases/download/tuiword-v0.3.0/tuiword-linux-amd64.tar.gz"
      sha256 "5ae4aa4b6ec7b3d0a40e3e308628750461ccb8755f67b2c91c5db6b7fe19d4b5"
    end
  end

  def install
    bin.install "tuiword"
  end

  test do
    assert_match "tuiword #{version}", shell_output("#{bin}/tuiword --version")
  end
end
