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
      sha256 "66e964188b566d36e6d546a0814252eb13c27c0ada87c68e98e67b2cf9024b11"
    end
    on_intel do
      url "https://github.com/getnib/nib/releases/download/v0.2.1/nib-v0.2.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d38d46fd956016ce51b74a8f650bd8ff7a82bd35c6b1fb1951674573d26617c3"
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
