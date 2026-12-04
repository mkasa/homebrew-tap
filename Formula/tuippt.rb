class Tuippt < Formula
  desc "View, edit and present PowerPoint .pptx files in a Kitty-graphics terminal"
  homepage "https://github.com/mkasa/homebrew-tap"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mkasa/homebrew-tap/releases/download/tuippt-v0.1.1/tuippt-darwin-arm64.tar.gz"
      sha256 "685fd95d5792fa6b61f603ad6e7e3d5b9ba20057f48fa71ef49da235c092ee53"
    end
    on_intel do
      url "https://github.com/mkasa/homebrew-tap/releases/download/tuippt-v0.1.1/tuippt-darwin-amd64.tar.gz"
      sha256 "2c5b0465d6b1e6fa27d039b8e3b6640120c7cdf445aca96e028173ebd0f14c16"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mkasa/homebrew-tap/releases/download/tuippt-v0.1.1/tuippt-linux-arm64.tar.gz"
      sha256 "4afbc1183a3292771199ff7611b46e302436b593b6f89c1546f70b8056d75d47"
    end
    on_intel do
      url "https://github.com/mkasa/homebrew-tap/releases/download/tuippt-v0.1.1/tuippt-linux-amd64.tar.gz"
      sha256 "0b09b510116ae6077c804ae6004557fe6c85f87835860beb66255a4bea3e1de4"
    end
  end

  def install
    bin.install "tuippt"
  end

  test do
    assert_match "tuippt #{version}", shell_output("#{bin}/tuippt --version")
  end
end
