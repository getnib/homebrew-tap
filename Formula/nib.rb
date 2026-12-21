class Nib < Formula
  desc "Minimal coding-agent harness: one binary, one bash tool, editable transcripts, cost meter"
  homepage "https://github.com/getnib/nib"
  version "0.3.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/getnib/nib/releases/download/v0.3.7/nib-v0.3.7-aarch64-apple-darwin.tar.gz"
      sha256 "4092c6968d00869e0a90b163aae66b72ad6363f7b2793c0978f5f23dbf4d3476"
    end
    on_intel do
      url "https://github.com/getnib/nib/releases/download/v0.3.7/nib-v0.3.7-x86_64-apple-darwin.tar.gz"
      sha256 "88be0fdb1bf5df8b2ba963d925eda0db03f8b362e58469f144df68c4cb687aa1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getnib/nib/releases/download/v0.3.7/nib-v0.3.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1b67c91f3af421f7a9572002a23618be454e32016f190a490347f0fd99ceb1e1"
    end
    on_intel do
      url "https://github.com/getnib/nib/releases/download/v0.3.7/nib-v0.3.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1aae605ea3a43145757e77144c1e9c0e8a6b08834336358a276b3c19791ae394"
    end
  end

  def install
    bin.install "nib"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nib --version")
  end
end
