class Ganymede < Formula
  desc "Terminal frontend for Jupyter notebooks"
  homepage "https://github.com/mkasa/homebrew-tap"
  version "0.1.0"

  # ganymede loads libzmq at run time to talk to the Jupyter kernel
  depends_on "zeromq"

  on_macos do
    on_arm do
      url "https://github.com/mkasa/homebrew-tap/releases/download/ganymede-v0.1.0/ganymede-darwin-arm64.tar.gz"
      sha256 "ae161207875ff750681058c3753a7e7095be50b5b1e4411608347e3ddf289a39"
    end
    on_intel do
      url "https://github.com/mkasa/homebrew-tap/releases/download/ganymede-v0.1.0/ganymede-darwin-amd64.tar.gz"
      sha256 "46efd531e6fd7c57fd89f75830bf48e1842bd95b483dd80a295939e90e6a6f20"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mkasa/homebrew-tap/releases/download/ganymede-v0.1.0/ganymede-linux-arm64.tar.gz"
      sha256 "1b7a27c13d0dd6b904b6001e8a804715b185441983cce9237d5be1545899b7d7"
    end
    on_intel do
      url "https://github.com/mkasa/homebrew-tap/releases/download/ganymede-v0.1.0/ganymede-linux-amd64.tar.gz"
      sha256 "79367f9fc6a2aadfe563b5b77fd081fe5bfbcb455221d3c0d74dbc8edd1a86bd"
    end
  end

  def install
    bin.install "ganymede"
  end

  test do
    assert_match "ganymede #{version}", shell_output("#{bin}/ganymede --version")
  end
end
