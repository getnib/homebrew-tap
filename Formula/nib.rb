class Nib < Formula
  desc "Minimal coding-agent harness: one binary, one bash tool, editable transcripts, cost meter"
  homepage "https://github.com/getnib/nib"
  version "0.3.13"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/getnib/nib/releases/download/v0.3.13/nib-v0.3.13-aarch64-apple-darwin.tar.gz"
      sha256 "d143c7b516ab42de530255b0c02bc63e2bb2884190066757a7f15bc1066bc237"
    end
    on_intel do
      url "https://github.com/getnib/nib/releases/download/v0.3.13/nib-v0.3.13-x86_64-apple-darwin.tar.gz"
      sha256 "f209c5144d2d95b7e0e070fe87f9e3ed92c8e72a87693d088e0163b711de4abd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getnib/nib/releases/download/v0.3.13/nib-v0.3.13-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "802bf7449949c1129387ac7a8d124263b9d7c182a98b8f1208f3de8630ff1134"
    end
    on_intel do
      url "https://github.com/getnib/nib/releases/download/v0.3.13/nib-v0.3.13-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "634e2c199cbe9b447fdb06996e96a026d96c5ca29bc1463b14d8ab93398c61d0"
    end
  end

  def install
    bin.install "nib"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nib --version")
  end
end
