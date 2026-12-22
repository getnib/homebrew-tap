class Nib < Formula
  desc "Minimal coding-agent harness: one binary, one bash tool, editable transcripts, cost meter"
  homepage "https://github.com/getnib/nib"
  version "0.3.11"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/getnib/nib/releases/download/v0.3.11/nib-v0.3.11-aarch64-apple-darwin.tar.gz"
      sha256 "872bb1de971bc8a6e00f4f1836ee9190af019d6d34fbb1d88267784516800535"
    end
    on_intel do
      url "https://github.com/getnib/nib/releases/download/v0.3.11/nib-v0.3.11-x86_64-apple-darwin.tar.gz"
      sha256 "199bfc2c8479218fda9aeef9be203e4a971bb9c1c2a8a38cb7d4067bb4bbed98"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getnib/nib/releases/download/v0.3.11/nib-v0.3.11-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "42f6ee093bad536e17c748dbaea48f100519fc49d60e653a9ff8f2c31392e0c6"
    end
    on_intel do
      url "https://github.com/getnib/nib/releases/download/v0.3.11/nib-v0.3.11-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "afe03f1210d70537bc3418cf235001b4f8f35372a9051e1b4f0f543c5f7e4e81"
    end
  end

  def install
    bin.install "nib"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nib --version")
  end
end
