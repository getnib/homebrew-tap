class Nib < Formula
  desc "Minimal Rust AI agent loop: one bash tool, editable transcript, cost meter"
  homepage "https://getnib.github.io/nib/"
  version "0.2.15"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/getnib/nib/releases/download/v0.2.15/nib-v0.2.15-aarch64-apple-darwin.tar.gz"
      sha256 "e79f9a142f925266de5df86d3723b6246144294432a41a61f1f12b890d80bcb6"
    end
    on_intel do
      url "https://github.com/getnib/nib/releases/download/v0.2.15/nib-v0.2.15-x86_64-apple-darwin.tar.gz"
      sha256 "b1744465b3c636203d5c39eb0894587050beb964b8710e5926ca4679e9888347"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getnib/nib/releases/download/v0.2.15/nib-v0.2.15-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b2fdc0669a7baaa62d704e6e31c061e4a3f8aff6cf1aa94472206f7add8ad7b2"
    end
    on_intel do
      url "https://github.com/getnib/nib/releases/download/v0.2.15/nib-v0.2.15-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b4961b03bd3af6b8fa5a0f3b6fb01447af31d7921d6c2b76b6632907cd48ae5b"
    end
  end

  def install
    bin.install "nib"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nib --version")
  end
end
