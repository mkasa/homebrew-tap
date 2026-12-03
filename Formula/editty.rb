class Editty < Formula
  desc "Terminal video editor using the kitty graphics protocol"
  homepage "https://github.com/mkasa/editty"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mkasa/editty/releases/download/v0.1.1/editty-darwin-arm64.tar.gz"
      sha256 "6ef59b7436fafe1751c9b31e81edc204a7e92b9f8cc9262e8e68b59d41f5131a"
    end
    on_intel do
      url "https://github.com/mkasa/editty/releases/download/v0.1.1/editty-darwin-amd64.tar.gz"
      sha256 "946857de76cd8cc68d85a507395b61e9fba258ff9a3a45bb9eef68e875584e23"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mkasa/editty/releases/download/v0.1.1/editty-linux-arm64.tar.gz"
      sha256 "4a78da54bc4233830c841dfb9b33d0d09b9d708902162f02999c9c12f85636d2"
    end
    on_intel do
      url "https://github.com/mkasa/editty/releases/download/v0.1.1/editty-linux-amd64.tar.gz"
      sha256 "a0a9b906280558807b98f04811cae19184b01023c1249de7b8d6604c642721a4"
    end
  end

  # ffmpeg, ffprobe and ffplay are run at runtime (probe, frames, cuts, audio)
  depends_on "ffmpeg"

  def install
    bin.install "editty"
  end

  def caveats
    <<~EOS
      editty draws video with the kitty graphics protocol, so run it in a
      terminal that supports it (kitty, Ghostty, WezTerm, Konsole) and not
      inside tmux/screen. Subtitle generation (key G) optionally uses conda.
    EOS
  end

  test do
    assert_match "editty #{version}", shell_output("#{bin}/editty --version")
  end
end
