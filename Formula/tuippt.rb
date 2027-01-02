class Tuippt < Formula
  desc "View, edit and present PowerPoint .pptx files in a Kitty-graphics terminal"
  homepage "https://github.com/mkasa/homebrew-tap"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mkasa/homebrew-tap/releases/download/tuippt-v0.2.0/tuippt-darwin-arm64.tar.gz"
      sha256 "a2a4e0a3f76f05f5d52a6fce86d5f8f85518005558cf449e7a9f6d3a0eb87842"
    end
    on_intel do
      url "https://github.com/mkasa/homebrew-tap/releases/download/tuippt-v0.2.0/tuippt-darwin-amd64.tar.gz"
      sha256 "e1e07c227e7f0036c7ef022a478880d869a48d7685435e89eb90a6b594309b8e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mkasa/homebrew-tap/releases/download/tuippt-v0.2.0/tuippt-linux-arm64.tar.gz"
      sha256 "44d84adbcdde78f47acac96d189e7e78fe0ff5f2391accf82cab05240cc38bae"
    end
    on_intel do
      url "https://github.com/mkasa/homebrew-tap/releases/download/tuippt-v0.2.0/tuippt-linux-amd64.tar.gz"
      sha256 "089606d1182a0e735fda43deb88c4e06c2910a138d313438e475bbe202ff8fde"
    end
  end

  def install
    bin.install "tuippt"
  end

  test do
    assert_match "tuippt #{version}", shell_output("#{bin}/tuippt --version")
  end
end
