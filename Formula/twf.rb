class Twf < Formula
  desc "Standalone tree view file explorer inspired by fzf"
  homepage "https://github.com/mkasa/twf"
  version "0.2.0"

  on_macos do
    on_arm do
      url "https://github.com/mkasa/twf/releases/download/v0.2.0/twf-darwin-arm64"
      sha256 "cc0529003a7078e86b256d5229ff899df0e6c9a1fe63f36a3b42ccd1ed13e292"
    end
    on_intel do
      url "https://github.com/mkasa/twf/releases/download/v0.2.0/twf-darwin-amd64"
      sha256 "94e364b81d4086138f059c5640497cd7e51634fe4767dbeb343f61174b2c3686"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mkasa/twf/releases/download/v0.2.0/twf-linux-arm64"
      sha256 "336d1e6329a54c247248045719be62457cac4d8c603f191995a823dfd3931194"
    end
    on_intel do
      url "https://github.com/mkasa/twf/releases/download/v0.2.0/twf-linux-amd64"
      sha256 "e5445361006a3c990cb7280931f47b3ba5f4967909169549659fe7f89921af10"
    end
  end

  def install
    bin.install Dir["twf-*"].first => "twf"
  end

  test do
    assert_match "twf v#{version}", shell_output("#{bin}/twf -version")
  end
end
