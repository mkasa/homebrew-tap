class Imgcat3 < Formula
  desc "Display images in the terminal (kitty graphics, iTerm2, sixel; tmux-friendly)"
  homepage "https://github.com/mkasa/imgcat3"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/mkasa/imgcat3/releases/download/v0.4.1/imgcat3-darwin-arm64"
      sha256 "082cf6c15b9dc8441757c6db509838b824d10ff33412bf43df73d9e121b5a449"
    end
    on_intel do
      url "https://github.com/mkasa/imgcat3/releases/download/v0.4.1/imgcat3-darwin-amd64"
      sha256 "e466c4921b2329d184b1d2992831f3197b20312d302a71a89aab183c3f35ab93"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mkasa/imgcat3/releases/download/v0.4.1/imgcat3-linux-arm64"
      sha256 "44fdb06c0e372b9155e61bfa16a726f83d70dc4d62cd203f4d80a9ca057da230"
    end
    on_intel do
      url "https://github.com/mkasa/imgcat3/releases/download/v0.4.1/imgcat3-linux-amd64"
      sha256 "4573888e41c0cd45a31ca879df1ded4f7c4e5c6d81dd8887d677fea82db67b1d"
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
