class Nib < Formula
  desc "Minimal coding-agent harness: one binary, one bash tool, editable transcripts, cost meter"
  homepage "https://github.com/getnib/nib"
  version "0.3.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/getnib/nib/releases/download/v0.3.5/nib-v0.3.5-aarch64-apple-darwin.tar.gz"
      sha256 "ff020e65076d206096cfc3aef80cc0ffda77622b017d7bf6fd6553a123eb7c4c"
    end
    on_intel do
      url "https://github.com/getnib/nib/releases/download/v0.3.5/nib-v0.3.5-x86_64-apple-darwin.tar.gz"
      sha256 "40b1d82f62904b3fd1fe2434a501c9d2f59981b70bb939e355389ce91d75ba13"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getnib/nib/releases/download/v0.3.5/nib-v0.3.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "57710e2c33d4615730908378dad809bb6c9b2907b5c7f740c91505a957922d28"
    end
    on_intel do
      url "https://github.com/getnib/nib/releases/download/v0.3.5/nib-v0.3.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cfc129d9f5c6c1bdeffe831c5ac009a2aff270b4355ce34855f79d9336a97e68"
    end
  end

  def install
    bin.install "nib"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nib --version")
  end
end
