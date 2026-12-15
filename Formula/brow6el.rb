class Brow6el < Formula
  desc "Terminal web browser with Sixel/Kitty graphics, built on CEF"
  homepage "https://github.com/mkasa/brow6el"
  version "0.4.1"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/mkasa/brow6el/releases/download/v0.4.1/brow6el-darwin-arm64.tar.gz"
      sha256 "c77a6cee79b720472e325be2f4aef9a86cdb5a87167bcf40280ba0a2573c8d81"
    end
    on_intel do
      url "https://github.com/mkasa/brow6el/releases/download/v0.4.1/brow6el-darwin-amd64.tar.gz"
      sha256 "7ff58276eaf8df3c11d06750735ac5a2fea9b43a2eff85f47182dbec5cc45b49"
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
