class Brow6el < Formula
  desc "Terminal web browser with Sixel/Kitty graphics, built on CEF"
  homepage "https://github.com/mkasa/brow6el"
  version "0.5.0"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/mkasa/brow6el/releases/download/v0.5.0/brow6el-darwin-arm64.tar.gz"
      sha256 "d684b864da6ce15c371e3b8e303823d8ba6be8a83684d372038108459dbe3516"
    end
    on_intel do
      url "https://github.com/mkasa/brow6el/releases/download/v0.5.0/brow6el-darwin-amd64.tar.gz"
      sha256 "987a5a008a5cafdac61ae953223885db47493fe0f8fc4ded0bae2d143e19a481"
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
