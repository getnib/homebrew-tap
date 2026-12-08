class Nib < Formula
  desc "Minimal Rust AI agent loop: one bash tool, editable transcript, cost meter"
  homepage "https://getnib.github.io/nib/"
  version "0.2.1"
  license "MIT"

  on_macos do
    url "https://github.com/getnib/nib/archive/refs/tags/v0.2.1.tar.gz"
    sha256 "e0da5cab5e237e3990b16db2a635456a50489ecf2a9286ca7d0cf8a02c979728"
    depends_on "rust" => :build
  end

  on_linux do
    on_arm do
      url "https://github.com/getnib/nib/releases/download/v0.2.1/nib-v0.2.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "edaba9edf67932f873a1254602daf5c0d1a26ace98878ffca6f214ea1a7a128f"
    end
    on_intel do
      url "https://github.com/getnib/nib/releases/download/v0.2.1/nib-v0.2.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4b03ec214746c8052d2ec3e1d47edf972c772026a73120b7d6943bd91f6f37b9"
    end
  end

  def install
    if File.exist?("Cargo.toml")
      system "cargo", "install", *std_cargo_args
    else
      bin.install "nib"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nib --version")
  end
end
