class Tdf < Formula
  desc "Terminal-based PDF viewer (mkasa's fork of itsjunetime/tdf)"
  homepage "https://github.com/mkasa/tdf"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/mkasa/tdf/releases/download/v0.7.0/tdf-aarch64-apple-darwin"
      sha256 "5e7ebeed34a5959f297f6889e293c7f3a1f9aa273708d855f3fa1006f0a36299"
    end
    on_intel do
      url "https://github.com/mkasa/tdf/releases/download/v0.7.0/tdf-x86_64-apple-darwin"
      sha256 "410b632f1f30ba4faa1331b0ab2a349d71db8dd9089c36ddef3f1496acddffc1"
    end
  end

  # The Linux binaries are built against glibc 2.28 and need the system's
  # libfontconfig.
  on_linux do
    on_arm do
      url "https://github.com/mkasa/tdf/releases/download/v0.7.0/tdf-aarch64-unknown-linux-gnu"
      sha256 "ec824bbca0948cc9a506160a5eaa781c599fba192d3364c59549e734121cbb7f"
    end
    on_intel do
      url "https://github.com/mkasa/tdf/releases/download/v0.7.0/tdf-x86_64-unknown-linux-gnu"
      sha256 "1257e64c2fc528f6092891f0b36a025c680183a873a43a946c5afcbda1b51f7e"
    end
  end

  def install
    bin.install Dir["tdf-*"].first => "tdf"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tdf --version")
  end
end
