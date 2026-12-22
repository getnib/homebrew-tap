class Nib < Formula
  desc "Minimal coding-agent harness: one binary, one bash tool, editable transcripts, cost meter"
  homepage "https://github.com/getnib/nib"
  version "0.3.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/getnib/nib/releases/download/v0.3.9/nib-v0.3.9-aarch64-apple-darwin.tar.gz"
      sha256 "57244b5e7c163cea1925cc44368f08aaffe3c53ca5dbf5b9a65653dbec5986e3"
    end
    on_intel do
      url "https://github.com/getnib/nib/releases/download/v0.3.9/nib-v0.3.9-x86_64-apple-darwin.tar.gz"
      sha256 "09f1b729da313b8096b4e1232bc395fd314d5f91f311467549c2a1a69a9bc3ee"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getnib/nib/releases/download/v0.3.9/nib-v0.3.9-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2bb30e8d18b15306b0a34820bf070fedd1038ea9e0891a2a3643e53dd1460865"
    end
    on_intel do
      url "https://github.com/getnib/nib/releases/download/v0.3.9/nib-v0.3.9-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6fdd339d6799ef39b802928188ae402a0e5cdf1ab22b1a60818448a353388a13"
    end
  end

  def install
    bin.install "nib"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nib --version")
  end
end
