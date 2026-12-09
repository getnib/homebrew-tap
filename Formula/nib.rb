class Nib < Formula
  desc "Minimal Rust AI agent loop: one bash tool, editable transcript, cost meter"
  homepage "https://getnib.github.io/nib/"
  version "0.2.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/getnib/nib/releases/download/v0.2.3/nib-v0.2.3-aarch64-apple-darwin.tar.gz"
      sha256 "e25a1896d585229afe06af09b418ad7051fdf75730fb84c8119c307917dae2eb"
    end
    on_intel do
      url "https://github.com/getnib/nib/releases/download/v0.2.3/nib-v0.2.3-x86_64-apple-darwin.tar.gz"
      sha256 "a63a49d001141624aa8a3a3acf51538e12fcdfb4bd45a455bddcaafdbf7e3b37"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getnib/nib/releases/download/v0.2.3/nib-v0.2.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d60717e193d0716f9aa1858aeb7d9ab4504e61d7d72eaba0b7570d6b1177bd71"
    end
    on_intel do
      url "https://github.com/getnib/nib/releases/download/v0.2.3/nib-v0.2.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "23172327f5d74424c8c6abff13fe213f9801a30390040e492e14746fb4dc251c"
    end
  end

  def install
    bin.install "nib"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nib --version")
  end
end
