class Tuiword < Formula
  desc "MS-Word-compatible word processor for the terminal (Kitty graphics)"
  homepage "https://github.com/mkasa/homebrew-tap"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mkasa/homebrew-tap/releases/download/tuiword-v0.2.1/tuiword-darwin-arm64.tar.gz"
      sha256 "d2d8a3cc6fa708075da5b65971b1fe1eb6d68a779fd22e8e7032af55221d1d55"
    end
    on_intel do
      url "https://github.com/mkasa/homebrew-tap/releases/download/tuiword-v0.2.1/tuiword-darwin-amd64.tar.gz"
      sha256 "d1941a5e2a4462b110177bc37d808cb9b213b6c8bd176430d8ced22df606b126"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mkasa/homebrew-tap/releases/download/tuiword-v0.2.1/tuiword-linux-arm64.tar.gz"
      sha256 "64897b6ef1df113ec7f2919867886115f86f915b4fd27dde556d69769fe15da1"
    end
    on_intel do
      url "https://github.com/mkasa/homebrew-tap/releases/download/tuiword-v0.2.1/tuiword-linux-amd64.tar.gz"
      sha256 "98e91bfa3ffd3d7bb04dd9e2c8e46f97063b8c673ea8c6012679469969a0d238"
    end
  end

  def install
    bin.install "tuiword"
  end

  test do
    assert_match "tuiword #{version}", shell_output("#{bin}/tuiword --version")
  end
end
