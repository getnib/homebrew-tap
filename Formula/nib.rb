class Nib < Formula
  desc "Minimal coding-agent harness: one binary, one bash tool, editable transcripts, cost meter"
  homepage "https://github.com/getnib/nib"
  license "MIT"

  on_macos do
    on_arm do
      version "0.3.26"
      url "https://github.com/getnib/nib/releases/download/v0.3.26/nib-v0.3.26-aarch64-apple-darwin.tar.gz"
      sha256 "205bbb73b5e6389dbd884bf99b27c13064b6a9832cd89344a6b9eec6259c29cf"
    end
    on_intel do
      version "0.3.26"
      url "https://github.com/getnib/nib/releases/download/v0.3.26/nib-v0.3.26-x86_64-apple-darwin.tar.gz"
      sha256 "2c182a7c861dba77944f817ec6f269fd22d272dbabe72a1d3ed6cdacbbd1073f"
    end
  end

  on_linux do
    on_arm do
      version "0.3.26"
      url "https://github.com/getnib/nib/releases/download/v0.3.26/nib-v0.3.26-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "67fecc07a990a3e59581efd436f49d34287cb63fda21bd2317e6a025f2419ed9"
    end
    on_intel do
      version "0.3.26"
      url "https://github.com/getnib/nib/releases/download/v0.3.26/nib-v0.3.26-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "800518815199d0ab80b6fd41a5e901f8539cff15a3d4bd36f5c625933aeefc3d"
    end
  end

  def install
    bin.install "nib"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nib --version")
  end
end
