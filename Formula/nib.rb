class Nib < Formula
  desc "Minimal coding-agent harness: one binary, one bash tool, editable transcripts, cost meter"
  homepage "https://github.com/getnib/nib"
  version "0.3.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/getnib/nib/releases/download/v0.3.4/nib-v0.3.4-aarch64-apple-darwin.tar.gz"
      sha256 "39ad5e969b9a8343d49750fc3a9f604cdda2b861404132252e99d8231916476e"
    end
    on_intel do
      url "https://github.com/getnib/nib/releases/download/v0.3.4/nib-v0.3.4-x86_64-apple-darwin.tar.gz"
      sha256 "b413b83ba1cf47ebe62aaed2fcad15706984b38d2b60b915f3e416177f08ad97"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getnib/nib/releases/download/v0.3.4/nib-v0.3.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e8e15f439d133ab912fd4095641906752e4da9dfa36a31096a916459884c21b0"
    end
    on_intel do
      url "https://github.com/getnib/nib/releases/download/v0.3.4/nib-v0.3.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d43ff12a6fbc884256edce730540251667747681a0a60a3e9d2f7472ac90664f"
    end
  end

  def install
    bin.install "nib"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nib --version")
  end
end
