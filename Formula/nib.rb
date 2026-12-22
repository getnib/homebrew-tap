class Nib < Formula
  desc "Minimal coding-agent harness: one binary, one bash tool, editable transcripts, cost meter"
  homepage "https://github.com/getnib/nib"
  version "0.3.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/getnib/nib/releases/download/v0.3.8/nib-v0.3.8-aarch64-apple-darwin.tar.gz"
      sha256 "75f648f850d252d149430229b6a9fb20697980435c3b0154d9122bfcb1250d2c"
    end
    on_intel do
      url "https://github.com/getnib/nib/releases/download/v0.3.8/nib-v0.3.8-x86_64-apple-darwin.tar.gz"
      sha256 "cd10077280e0448de7f1cba8d178925032757a10ec755ff25bf305a417d3b67a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getnib/nib/releases/download/v0.3.8/nib-v0.3.8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ff82cc77465263488354dbb19fb0fa22c0038b69c59b2834244bbf90a7363ccf"
    end
    on_intel do
      url "https://github.com/getnib/nib/releases/download/v0.3.8/nib-v0.3.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a6b31d5d348ea738f341fccce730e21280ca69e68ee7318b94114495d1f9eddb"
    end
  end

  def install
    bin.install "nib"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nib --version")
  end
end
