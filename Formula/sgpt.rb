class Sgpt < Formula
  desc "Command-line interface for OpenAI and compatible LLM APIs (mkasa fork)"
  homepage "https://github.com/mkasa/sgpt"
  version "2.21.3-mkasa.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mkasa/sgpt/releases/download/v2.21.3-mkasa.1/sgpt-darwin-arm64.tar.gz"
      sha256 "4e8f2e33efa114d8d5bb142eb6d3fd283e27f22e97166244be6da863ba4cc79c"
    end
    on_intel do
      url "https://github.com/mkasa/sgpt/releases/download/v2.21.3-mkasa.1/sgpt-darwin-amd64.tar.gz"
      sha256 "412894424f19b3c6a4210ce21889fdfdcd77dfadf0345f0b19eff75754e1f0d5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mkasa/sgpt/releases/download/v2.21.3-mkasa.1/sgpt-linux-arm64.tar.gz"
      sha256 "a8ccbfb870f7a81224c2e5c73ef90d8dcfb8043796c2ad96c9bf9fa8a8649547"
    end
    on_intel do
      url "https://github.com/mkasa/sgpt/releases/download/v2.21.3-mkasa.1/sgpt-linux-amd64.tar.gz"
      sha256 "86724245e7577e8162b2a7a4fafd77098cc6f547ed747be20908532f454c38ab"
    end
  end

  def install
    bin.install "sgpt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sgpt version")
  end
end
