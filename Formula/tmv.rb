class Tmv < Formula
  desc "GitHub-flavored Markdown viewer for Kitty-graphics terminals"
  homepage "https://github.com/mkasa/homebrew-tap"
  version "0.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mkasa/homebrew-tap/releases/download/tmv-v0.3.1/tmv-darwin-arm64.tar.gz"
      sha256 "18413ea9aa27c7c2f09f07b7292107f741d97863f89f6fe4684fa75e090a0934"
    end
    on_intel do
      url "https://github.com/mkasa/homebrew-tap/releases/download/tmv-v0.3.1/tmv-darwin-amd64.tar.gz"
      sha256 "8a136cea94499dd3753d8c8ea842936c2c920437330ad6c461e19a83d788558e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mkasa/homebrew-tap/releases/download/tmv-v0.3.1/tmv-linux-arm64.tar.gz"
      sha256 "cb7c01715e027c34c2aadd39d171e6ff05053c3c9981252c47856f04a8074cfa"
    end
    on_intel do
      url "https://github.com/mkasa/homebrew-tap/releases/download/tmv-v0.3.1/tmv-linux-amd64.tar.gz"
      sha256 "4a89a620fc86ab20c49d8cbe4a8170e21542db87473c8e04dda3f871e1f35fa0"
    end
  end

  def install
    bin.install "tmv"
  end

  test do
    assert_match "tmv #{version}", shell_output("#{bin}/tmv --version")
  end
end
