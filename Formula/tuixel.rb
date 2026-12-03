class Tuixel < Formula
  desc "Ultrafast TUI spreadsheet viewer (xlsx/csv/tsv) with Kitty graphics grid overlay"
  homepage "https://github.com/mkasa/homebrew-tap"
  version "0.4.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mkasa/homebrew-tap/releases/download/tuixel-v0.4.5/tuixel-darwin-arm64.tar.gz"
      sha256 "9e170c87d6875b624e9e8872d30b46978b7813e4cac4c09d45f0c4e76b7357e2"
    end
    on_intel do
      url "https://github.com/mkasa/homebrew-tap/releases/download/tuixel-v0.4.5/tuixel-darwin-amd64.tar.gz"
      sha256 "49672d311f7ff048c84f84ad156397a2788cce700ad99cb50a95316b8034b4ca"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mkasa/homebrew-tap/releases/download/tuixel-v0.4.5/tuixel-linux-arm64.tar.gz"
      sha256 "4c2a1e6bf3216bf901842bc4d35ef31c605e0755a13440e192ec6d9cc1482b55"
    end
    on_intel do
      url "https://github.com/mkasa/homebrew-tap/releases/download/tuixel-v0.4.5/tuixel-linux-amd64.tar.gz"
      sha256 "07e0ec6b865ba4b04e1d11030a9bcc687acecd4dd7e718b285e05658d23fa6e3"
    end
  end

  def install
    bin.install "tuixel"
  end

  test do
    assert_match "tuixel #{version}", shell_output("#{bin}/tuixel --version")
  end
end
