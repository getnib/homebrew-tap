class Nib < Formula
  desc "Minimal coding-agent harness: one binary, one bash tool, editable transcripts, cost meter"
  homepage "https://github.com/getnib/nib"
  version "0.3.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/getnib/nib/releases/download/v0.3.10/nib-v0.3.10-aarch64-apple-darwin.tar.gz"
      sha256 "47119f5139e06ec5e4ed5907b6eff58d753ff96ae30c4af0b83a38ad22d15bfe"
    end
    on_intel do
      url "https://github.com/getnib/nib/releases/download/v0.3.10/nib-v0.3.10-x86_64-apple-darwin.tar.gz"
      sha256 "b7aa050d0c82130d62b4d5cadd0b21888a030831b6ba9b611bebad250146cc67"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getnib/nib/releases/download/v0.3.10/nib-v0.3.10-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "556cedb6ddc88c2ac8b2eb038e9f28cd7a255debd1264385e8a4d3c637bb748b"
    end
    on_intel do
      url "https://github.com/getnib/nib/releases/download/v0.3.10/nib-v0.3.10-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7f76a24a7ca7498a3b2093a901c7feaeac8f38235c6983cd68ddc9efd2c5a519"
    end
  end

  def install
    bin.install "nib"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nib --version")
  end
end
