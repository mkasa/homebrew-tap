class Sgpt < Formula
  desc "Command-line interface for OpenAI and compatible LLM APIs (mkasa fork)"
  homepage "https://github.com/mkasa/sgpt"
  version "2.21.2-mkasa.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mkasa/sgpt/releases/download/v2.21.2-mkasa.1/sgpt-darwin-arm64.tar.gz"
      sha256 "02f046de021b34d35f507f88a2fbc480bedcc9832eb7e411a86968c22b39611b"
    end
    on_intel do
      url "https://github.com/mkasa/sgpt/releases/download/v2.21.2-mkasa.1/sgpt-darwin-amd64.tar.gz"
      sha256 "cf3f5224f071f4aa780e5247dde0223a78f76923ce28b8f5e682f93c5fb0da1c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mkasa/sgpt/releases/download/v2.21.2-mkasa.1/sgpt-linux-arm64.tar.gz"
      sha256 "22b1408848b1da834715c9bea8cdc72a1aae4a434b60c56a07002aa4390efcdd"
    end
    on_intel do
      url "https://github.com/mkasa/sgpt/releases/download/v2.21.2-mkasa.1/sgpt-linux-amd64.tar.gz"
      sha256 "ffd2e8ab31877070571ff21970e3fcefaa1fc4fc45d055d622648d964f44c532"
    end
  end

  def install
    bin.install "sgpt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sgpt version")
  end
end
