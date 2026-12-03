class Twf < Formula
  desc "Standalone tree view file explorer inspired by fzf"
  homepage "https://github.com/mkasa/twf"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/mkasa/twf/releases/download/v0.1.0/twf-darwin-arm64"
      sha256 "a8d02603b5990469b41124d541511ca1eed1e5ea81779d43136b113e47957a85"
    end
    on_intel do
      url "https://github.com/mkasa/twf/releases/download/v0.1.0/twf-darwin-amd64"
      sha256 "d2c2df16d6801cdf6986c8919ff41a8e771f1029fc0cf1cb21e7cca8e8cf7f6c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mkasa/twf/releases/download/v0.1.0/twf-linux-arm64"
      sha256 "992c61fd061a09e53fccbb1b67fa3e51e2845afe896185b81fa82b8e75534fe4"
    end
    on_intel do
      url "https://github.com/mkasa/twf/releases/download/v0.1.0/twf-linux-amd64"
      sha256 "83669d14dce5695d703b9041e3c64b426422f912d3ec980847cbf0627ecfa3ca"
    end
  end

  def install
    bin.install Dir["twf-*"].first => "twf"
  end

  test do
    assert_match "twf v#{version}", shell_output("#{bin}/twf -version")
  end
end
