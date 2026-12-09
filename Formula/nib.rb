class Nib < Formula
  desc "Minimal Rust AI agent loop: one bash tool, editable transcript, cost meter"
  homepage "https://getnib.github.io/nib/"
  version "0.2.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/getnib/nib/releases/download/v0.2.4/nib-v0.2.4-aarch64-apple-darwin.tar.gz"
      sha256 "c5e43a2d593406e124b07484923355e15813afcd25e84e722830e7fc530d93ed"
    end
    on_intel do
      url "https://github.com/getnib/nib/releases/download/v0.2.4/nib-v0.2.4-x86_64-apple-darwin.tar.gz"
      sha256 "64d200c87549fede8294d4a3bba7b128c7bf3913c3a7889b4ed58de202510953"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getnib/nib/releases/download/v0.2.4/nib-v0.2.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e3ea1906b90134c76020ecde0f01fb57214a0aa70ca0cdc630dfff0413fa64ab"
    end
    on_intel do
      url "https://github.com/getnib/nib/releases/download/v0.2.4/nib-v0.2.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fa4e4ff6aa187a2812be6a7adc3f7652bab9c4ed2b3e77d323202b64154a5be1"
    end
  end

  def install
    bin.install "nib"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nib --version")
  end
end
