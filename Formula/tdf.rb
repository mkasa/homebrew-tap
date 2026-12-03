class Tdf < Formula
  desc "Terminal-based PDF viewer (mkasa's fork of itsjunetime/tdf)"
  homepage "https://github.com/mkasa/tdf"
  license "AGPL-3.0-only"

  on_macos do
    # Only Apple Silicon binaries are released for macOS.
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/mkasa/tdf/releases/download/v0.6.0/tdf-aarch64-apple-darwin"
      sha256 "ca0a7d236a79c7b27c1a5ef0aa21bf2911a931fe39707cca5d36dd0108522a4e"
    end
  end

  # The Linux binaries are built against glibc 2.28 and need the system's
  # libfontconfig.
  on_linux do
    on_arm do
      url "https://github.com/mkasa/tdf/releases/download/v0.6.0/tdf-aarch64-unknown-linux-gnu"
      sha256 "6f7262d21892db91a443c8cf4a484a6a5da6c9018f23f21a073ac8a7f2615297"
    end
    on_intel do
      url "https://github.com/mkasa/tdf/releases/download/v0.6.0/tdf-x86_64-unknown-linux-gnu"
      sha256 "7e9d39fc0f860508dc2bb6d64f6834e5b11a405c6e924732f95ee059a5a38041"
    end
  end

  def install
    bin.install Dir["tdf-*"].first => "tdf"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tdf --version")
  end
end
