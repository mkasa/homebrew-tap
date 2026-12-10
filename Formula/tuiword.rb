class Tuiword < Formula
  desc "MS-Word-compatible word processor for the terminal (Kitty graphics)"
  homepage "https://github.com/mkasa/homebrew-tap"
  version "0.2.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mkasa/homebrew-tap/releases/download/tuiword-v0.2.2/tuiword-darwin-arm64.tar.gz"
      sha256 "38f10200d2add4a65c38855541476302af36cf660901bd1dde3d6dbf837769cc"
    end
    on_intel do
      url "https://github.com/mkasa/homebrew-tap/releases/download/tuiword-v0.2.2/tuiword-darwin-amd64.tar.gz"
      sha256 "c49af0d6d63c741ac4e94e4ba64ef5cb3ab8a07f77bab0e4d4740d7ec94516df"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mkasa/homebrew-tap/releases/download/tuiword-v0.2.2/tuiword-linux-arm64.tar.gz"
      sha256 "dae7f81017835c02d85afeddb706fa24217148d6a35ee80a8bac7dc809909f70"
    end
    on_intel do
      url "https://github.com/mkasa/homebrew-tap/releases/download/tuiword-v0.2.2/tuiword-linux-amd64.tar.gz"
      sha256 "5a06fc35a7506d20260000222c1a2925db6356c36451d22e29d2b2cd49cf6339"
    end
  end

  def install
    bin.install "tuiword"
  end

  test do
    assert_match "tuiword #{version}", shell_output("#{bin}/tuiword --version")
  end
end
