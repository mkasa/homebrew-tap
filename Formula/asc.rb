class Asc < Formula
  desc "AI shell chat tool that streams replies through glow"
  homepage "https://github.com/mkasa/asc"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mkasa/asc/releases/download/v0.1.0/asc-darwin-arm64.tar.gz"
      sha256 "17b930c8807f4ca25f0b3a9e19cc5ab3fa99af7fb2f5f78d64734d0f06fbc567"
    end
    on_intel do
      url "https://github.com/mkasa/asc/releases/download/v0.1.0/asc-darwin-amd64.tar.gz"
      sha256 "79b6d0d12a99da33e3fc689b14716bbe18c3432e0220894d1d8123d788a23bd1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mkasa/asc/releases/download/v0.1.0/asc-linux-arm64.tar.gz"
      sha256 "26c91a2f7873f8bb9b96adccdbd5ff7c81ccbe706033b55dfbcc1b23f53bbd02"
    end
    on_intel do
      url "https://github.com/mkasa/asc/releases/download/v0.1.0/asc-linux-amd64.tar.gz"
      sha256 "159b491376f452d5922f992165f9faecb738fcd9ee1ec4a929bf0f3b02a17b6f"
    end
  end

  def install
    bin.install "asc"
  end

  test do
    assert_match "ASC version #{version}", shell_output("#{bin}/asc version")
  end
end
