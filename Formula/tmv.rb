class Tmv < Formula
  desc "GitHub-flavored Markdown viewer for Kitty-graphics terminals"
  homepage "https://github.com/mkasa/homebrew-tap"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mkasa/homebrew-tap/releases/download/tmv-v0.4.0/tmv-darwin-arm64.tar.gz"
      sha256 "8d4a767a0b34490b5a74841ac50cb0f826a29fadd48855c402d063e704bd78b6"
    end
    on_intel do
      url "https://github.com/mkasa/homebrew-tap/releases/download/tmv-v0.4.0/tmv-darwin-amd64.tar.gz"
      sha256 "45350b3bc3482a81f96e595cf261c29083db89992388f1ebc04e4d02e016b711"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mkasa/homebrew-tap/releases/download/tmv-v0.4.0/tmv-linux-arm64.tar.gz"
      sha256 "96db9207a799c4d40b17c322861f148317c3f63cc6791f8ccb1054106df86dd8"
    end
    on_intel do
      url "https://github.com/mkasa/homebrew-tap/releases/download/tmv-v0.4.0/tmv-linux-amd64.tar.gz"
      sha256 "a0547782ed89b2c9ff7366d61b9b21021ffc6b043a7a4eaaf87e0ca7c8594a63"
    end
  end

  def install
    bin.install "tmv"
  end

  test do
    assert_match "tmv #{version}", shell_output("#{bin}/tmv --version")
  end
end
