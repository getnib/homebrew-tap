class Nib < Formula
  desc "Minimal Rust AI agent loop: one bash tool, editable transcript, cost meter"
  homepage "https://getnib.github.io/nib/"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/getnib/nib/releases/download/v0.2.1/nib-v0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "e81c46f56fcc99259d010ce05067a92451b097a88d2e952bdcb9417339a76055"
    end
    on_intel do
      url "https://github.com/getnib/nib/releases/download/v0.2.1/nib-v0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "2d4734f3c91a7a2ee9aae2c66b115ef3d466a1b1c1a47b1bc914922074b4adcd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getnib/nib/releases/download/v0.2.1/nib-v0.2.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "edaba9edf67932f873a1254602daf5c0d1a26ace98878ffca6f214ea1a7a128f"
    end
    on_intel do
      url "https://github.com/getnib/nib/releases/download/v0.2.1/nib-v0.2.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4b03ec214746c8052d2ec3e1d47edf972c772026a73120b7d6943bd91f6f37b9"
    end
  end

  def install
    bin.install "nib"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nib --version")
  end
end
