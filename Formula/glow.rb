class Glow < Formula
  desc "Render markdown on the CLI, with pizzazz! (mkasa fork)"
  homepage "https://github.com/mkasa/glow"
  version "3.0.0-mkasa.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mkasa/glow/releases/download/v3.0.0-mkasa.1/glow-darwin-arm64.tar.gz"
      sha256 "983751a30746d5cc201f5b924c3160a77e7584dbbd4d592d3552df1a233c08aa"
    end
    on_intel do
      url "https://github.com/mkasa/glow/releases/download/v3.0.0-mkasa.1/glow-darwin-amd64.tar.gz"
      sha256 "adf4f47ae2b4130875b6284baaa58dac368de9730484a67b437b91dd700b5de9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mkasa/glow/releases/download/v3.0.0-mkasa.1/glow-linux-arm64.tar.gz"
      sha256 "3a90b443fcd01d7ace2a941f6e9f6e1c8d0409174d508128b3306b293e7842b2"
    end
    on_intel do
      url "https://github.com/mkasa/glow/releases/download/v3.0.0-mkasa.1/glow-linux-amd64.tar.gz"
      sha256 "5fefe21f8f023442c81bd36bbc25cded4da3c48e777b9f71707a8996fd903331"
    end
  end

  def install
    bin.install "glow"
  end

  test do
    assert_match "glow version #{version}", shell_output("#{bin}/glow --version")
  end
end
