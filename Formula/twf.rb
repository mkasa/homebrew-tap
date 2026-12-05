class Twf < Formula
  desc "Standalone tree view file explorer inspired by fzf"
  homepage "https://github.com/mkasa/twf"
  version "0.3.0"

  on_macos do
    on_arm do
      url "https://github.com/mkasa/twf/releases/download/v0.3.0/twf-darwin-arm64"
      sha256 "1104e06b10c82e37f779ef30db70efdcb47e3612ec99656891880a8ea88b40e4"
    end
    on_intel do
      url "https://github.com/mkasa/twf/releases/download/v0.3.0/twf-darwin-amd64"
      sha256 "758f55251647c8536d34bac21eb6a39d73e6f10f81854658a6ec0d1ffbee14b8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mkasa/twf/releases/download/v0.3.0/twf-linux-arm64"
      sha256 "3b798eba36830dcff1ef1569b1e529aa1df5a986f7d413b2c6e02e123a102b2d"
    end
    on_intel do
      url "https://github.com/mkasa/twf/releases/download/v0.3.0/twf-linux-amd64"
      sha256 "751fd2756d7adfd92aad3e68e2a204c29e549966e67550ae3e8ec3c9f4d07495"
    end
  end

  def install
    bin.install Dir["twf-*"].first => "twf"
  end

  test do
    assert_match "twf v#{version}", shell_output("#{bin}/twf -version")
  end
end
