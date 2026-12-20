class Nib < Formula
  desc "Minimal coding-agent harness: one binary, one bash tool, editable transcripts, cost meter"
  homepage "https://github.com/getnib/nib"
  version "0.3.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/getnib/nib/releases/download/v0.3.2/nib-v0.3.2-aarch64-apple-darwin.tar.gz"
      sha256 "1beb358326bae1caab836bf365b373f270c27fde29990b632a2845ac928d9bbd"
    end
    on_intel do
      url "https://github.com/getnib/nib/releases/download/v0.3.2/nib-v0.3.2-x86_64-apple-darwin.tar.gz"
      sha256 "e3cd16e71ee6cee4b4fa66df63716071887fed0620cbf450a122b84831989d14"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getnib/nib/releases/download/v0.3.2/nib-v0.3.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e914961b2f2be10352ff34bc79a6fff4b2ea13d5183b1c1edc8dbb829eddcdb9"
    end
    on_intel do
      url "https://github.com/getnib/nib/releases/download/v0.3.2/nib-v0.3.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0b0b563ab08a292caf8c874b217de4dcde9b015cdbc89943f9fa36a05a0937bb"
    end
  end

  def install
    bin.install "nib"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nib --version")
  end
end
