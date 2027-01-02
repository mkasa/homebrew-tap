class Editty < Formula
  desc "Terminal video editor using the kitty graphics protocol"
  homepage "https://github.com/mkasa/editty"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mkasa/editty/releases/download/v0.2.0/editty-darwin-arm64.tar.gz"
      sha256 "502800d955cd99f30e09af799c64b5a88a7471e1470e5e2602b0785b893142fe"
    end
    on_intel do
      url "https://github.com/mkasa/editty/releases/download/v0.2.0/editty-darwin-amd64.tar.gz"
      sha256 "788e34465a3951b86e722d24ce96f653f0a31a0fa8af089942f744c2466088b7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mkasa/editty/releases/download/v0.2.0/editty-linux-arm64.tar.gz"
      sha256 "dd3bff4cf3bd01892974f428dd533f6bb59f756397d3af5b8dabd07bae552fc0"
    end
    on_intel do
      url "https://github.com/mkasa/editty/releases/download/v0.2.0/editty-linux-amd64.tar.gz"
      sha256 "828fb902e545322ac0013a42a657c9b119c0b0f9bed679a48554806c4d00574b"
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
