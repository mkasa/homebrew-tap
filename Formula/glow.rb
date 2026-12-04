class Glow < Formula
  desc "Render markdown on the CLI, with pizzazz! (mkasa fork)"
  homepage "https://github.com/mkasa/glow"
  version "3.0.0-mkasa.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mkasa/glow/releases/download/v3.0.0-mkasa.2/glow-darwin-arm64.tar.gz"
      sha256 "2732c7189d4c4de6096c67634944deebc03351fbdc04e1006044d31c35d8d0db"
    end
    on_intel do
      url "https://github.com/mkasa/glow/releases/download/v3.0.0-mkasa.2/glow-darwin-amd64.tar.gz"
      sha256 "f781d0268c0b3a5cbc3ce80313e7b2c4d429736ed1590aebcf854317ef00a806"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mkasa/glow/releases/download/v3.0.0-mkasa.2/glow-linux-arm64.tar.gz"
      sha256 "3a8fb82e739922e8d62569df7396da4fb06bbb0b0492e5610067153425c4346a"
    end
    on_intel do
      url "https://github.com/mkasa/glow/releases/download/v3.0.0-mkasa.2/glow-linux-amd64.tar.gz"
      sha256 "0c689ea18c543ba95360e247207ef65f1d573b5ed1d73a038ed0e4e07da91bfc"
    end
  end

  def install
    bin.install "glow"
  end

  test do
    assert_match "glow version #{version}", shell_output("#{bin}/glow --version")
  end
end
