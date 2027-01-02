class Tuixel < Formula
  desc "Ultrafast TUI spreadsheet viewer (xlsx/csv/tsv) with Kitty graphics grid overlay"
  homepage "https://github.com/mkasa/homebrew-tap"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mkasa/homebrew-tap/releases/download/tuixel-v0.5.0/tuixel-darwin-arm64.tar.gz"
      sha256 "5f8382a17bff3e38ad301289fc86ac26c2cdbb4092d965e2b9d04645032df63b"
    end
    on_intel do
      url "https://github.com/mkasa/homebrew-tap/releases/download/tuixel-v0.5.0/tuixel-darwin-amd64.tar.gz"
      sha256 "308d31e21beca855e135942b41653fa617ee0cefb02ed4172c96a3bf1491ebe6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mkasa/homebrew-tap/releases/download/tuixel-v0.5.0/tuixel-linux-arm64.tar.gz"
      sha256 "e598a6fb5e812aeee48f8789ce04fb9dd02eef32162fc43360b86bb51c546698"
    end
    on_intel do
      url "https://github.com/mkasa/homebrew-tap/releases/download/tuixel-v0.5.0/tuixel-linux-amd64.tar.gz"
      sha256 "f549f9cb8145f425088c56912f2d1639be3ac0632bdd7f35bc72e1894565bf55"
    end
  end

  def install
    bin.install "tuixel"
  end

  test do
    assert_match "tuixel #{version}", shell_output("#{bin}/tuixel --version")
  end
end
