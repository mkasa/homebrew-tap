class Glow < Formula
  desc "Render markdown on the CLI, with pizzazz! (mkasa fork)"
  homepage "https://github.com/mkasa/glow"
  version "2.1.2-mkasa.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mkasa/glow/releases/download/v2.1.2-mkasa.1/glow-darwin-arm64.tar.gz"
      sha256 "e136a67fd47827a1da84d28fc98226ef4a469db42015e757b9e05e84d15a5406"
    end
    on_intel do
      url "https://github.com/mkasa/glow/releases/download/v2.1.2-mkasa.1/glow-darwin-amd64.tar.gz"
      sha256 "6bff80951def6a768f8f6aaf254feddde14ca3446e1e4c89e5d8d75e97af6fc8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mkasa/glow/releases/download/v2.1.2-mkasa.1/glow-linux-arm64.tar.gz"
      sha256 "1b022a9f5589bd8008eba83bb6514fb76562b1a4cb94f15f8edf8e0634efa083"
    end
    on_intel do
      url "https://github.com/mkasa/glow/releases/download/v2.1.2-mkasa.1/glow-linux-amd64.tar.gz"
      sha256 "fb4caf61f31d0bebb98d3567dad4684e57df0f01831bdc8e8901be4a4501523c"
    end
  end

  def install
    bin.install "glow"
  end

  test do
    assert_match "glow version #{version}", shell_output("#{bin}/glow --version")
  end
end
