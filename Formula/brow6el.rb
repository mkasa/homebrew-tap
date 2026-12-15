class Brow6el < Formula
  desc "Terminal web browser with Sixel/Kitty graphics, built on CEF"
  homepage "https://github.com/mkasa/brow6el"
  version "0.4.2"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/mkasa/brow6el/releases/download/v0.4.2/brow6el-darwin-arm64.tar.gz"
      sha256 "fa8744f1f73d06becb75915cebf58b8ac68c901541356611b912ff0158e0afbb"
    end
    on_intel do
      url "https://github.com/mkasa/brow6el/releases/download/v0.4.2/brow6el-darwin-amd64.tar.gz"
      sha256 "ba7b1ad32e3ea8f5dfea65a940c2b452cd894c38e9303435c21e74d7a0bad315"
    end
  end

  # The CEF framework and its dylibs have @rpath install IDs and are loaded by
  # explicit path. Homebrew must not rewrite them to its opt path, which does
  # not fit in their Mach-O headers.
  preserve_rpath

  def install
    prefix.install "bin", "libexec", "share"
  end

  def caveats
    <<~EOS
      brow6el renders web pages as terminal graphics, so it needs a
      Sixel- or Kitty-capable terminal (iTerm2, WezTerm, kitty, Ghostty).

      Try:
        brow6el https://example.com
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/brow6el --version")
  end
end
