class Imgcat3 < Formula
  desc "Display images in the terminal (kitty graphics, iTerm2, sixel; tmux-friendly)"
  homepage "https://github.com/mkasa/imgcat3"
  version "0.4.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/mkasa/imgcat3/releases/download/v#{version}/imgcat3-darwin-arm64"
      sha256 "d9c01ee16d3f0bd68f50c4ed27d3cba58e57538a958f0bff4bb49ba25c50cd09"
    end
    on_intel do
      url "https://github.com/mkasa/imgcat3/releases/download/v#{version}/imgcat3-darwin-amd64"
      sha256 "9431cfd033175239ed50e08e3d2657a0234b343ec59dac64063304d9ffcfd526"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mkasa/imgcat3/releases/download/v#{version}/imgcat3-linux-arm64"
      sha256 "5652fa840bedced0555e900f14230c6b77622dca16d1f3862e2761ae5583fb7a"
    end
    on_intel do
      url "https://github.com/mkasa/imgcat3/releases/download/v#{version}/imgcat3-linux-amd64"
      sha256 "cb9ceab2bdafbfb3ecaac4b4920c5594f61cfa2a6fd7de0a9da0491d7c674190"
    end
  end

  def install
    bin.install Dir["imgcat3-*"].first => "imgcat3"
  end

  def caveats
    <<~EOS
      Optional helpers extend the formats imgcat3 can show:
        imagemagick  HEIC, AVIF, SVG, PSD, ICO, JPEG 2000, PDF (with ghostscript)
        graphviz     .dot/.gv diagrams
        plantuml     .puml diagrams
        mermaid-cli  .mmd diagrams
    EOS
  end

  test do
    assert_match "imgcat3 v#{version}", shell_output("#{bin}/imgcat3 --version")
  end
end
