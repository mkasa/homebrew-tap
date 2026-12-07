class Tmv < Formula
  desc "GitHub-flavored Markdown viewer for Kitty-graphics terminals"
  homepage "https://github.com/mkasa/homebrew-tap"
  version "0.3.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mkasa/homebrew-tap/releases/download/tmv-v0.3.2/tmv-darwin-arm64.tar.gz"
      sha256 "6829dc010d2dd6539a57aff979fa8c0c66eaab03e1a4e53f88b8a28ca542c0c8"
    end
    on_intel do
      url "https://github.com/mkasa/homebrew-tap/releases/download/tmv-v0.3.2/tmv-darwin-amd64.tar.gz"
      sha256 "eaf4a3977fe661ac2cc760f169db1f80ceb339a6bd034f3389e510bc2a6a90bb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mkasa/homebrew-tap/releases/download/tmv-v0.3.2/tmv-linux-arm64.tar.gz"
      sha256 "8c2a69b2357971689dbf11b5137e20824195a83de833ab8cb9ca7adced0e8090"
    end
    on_intel do
      url "https://github.com/mkasa/homebrew-tap/releases/download/tmv-v0.3.2/tmv-linux-amd64.tar.gz"
      sha256 "6f1970c8064e96f41f4d60fcd507f9e05a62616b7c4470bedccd0059ae631f99"
    end
  end

  def install
    bin.install "tmv"
  end

  test do
    assert_match "tmv #{version}", shell_output("#{bin}/tmv --version")
  end
end
