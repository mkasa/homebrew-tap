class Tdf < Formula
  desc "Terminal-based PDF viewer (mkasa's fork of itsjunetime/tdf)"
  homepage "https://github.com/mkasa/tdf"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/mkasa/tdf/releases/download/v0.6.1/tdf-aarch64-apple-darwin"
      sha256 "4d3cd7d6de5a2db44907a6e856d9914702e41c90f50c30c245370a263bbd8fa3"
    end
    on_intel do
      url "https://github.com/mkasa/tdf/releases/download/v0.6.1/tdf-x86_64-apple-darwin"
      sha256 "c6e7e0e602ad6edcce256632d9adb137176ed25188e17956852e5e7cd71935df"
    end
  end

  # The Linux binaries are built against glibc 2.28 and need the system's
  # libfontconfig.
  on_linux do
    on_arm do
      url "https://github.com/mkasa/tdf/releases/download/v0.6.1/tdf-aarch64-unknown-linux-gnu"
      sha256 "0f5e3cdc9eef39993e738205ef78f36d8f61fab7f37f77dc4289d36fee6c8245"
    end
    on_intel do
      url "https://github.com/mkasa/tdf/releases/download/v0.6.1/tdf-x86_64-unknown-linux-gnu"
      sha256 "a048667001e269aa12e939a9ec2bc607c3841487e8f60f3bb1eaedde701cac6e"
    end
  end

  def install
    bin.install Dir["tdf-*"].first => "tdf"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tdf --version")
  end
end
