class Brow6el < Formula
  desc "Terminal web browser with Sixel/Kitty graphics, built on CEF"
  homepage "https://github.com/mkasa/brow6el"
  version "0.4.3"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/mkasa/brow6el/releases/download/v0.4.3/brow6el-darwin-arm64.tar.gz"
      sha256 "5367787c3189209eb68e34792ef93b9868df381e696f2540bbbdafa4fff5f151"
    end
    on_intel do
      url "https://github.com/mkasa/brow6el/releases/download/v0.4.3/brow6el-darwin-amd64.tar.gz"
      sha256 "15d1d95d3142e6d4cad7b6e37dc36bc21e99f28afff82aa2e0e5b68d54c3861c"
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
    assert_match "usage: brow6el-open", shell_output("#{bin}/brow6el-open --help 2>&1", 2)
  end
end
