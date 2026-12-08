class Nib < Formula
  desc "Minimal Rust AI agent loop: one bash tool, editable transcript, cost meter"
  homepage "https://getnib.github.io/nib/"
  version "0.2.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/getnib/nib/releases/download/v0.2.2/nib-v0.2.2-aarch64-apple-darwin.tar.gz"
      sha256 "07c2b4a9456e8f3da4304c81c79ccf2bdb4d83c1260dd79835c03cc59e98313d"
    end
    on_intel do
      url "https://github.com/getnib/nib/releases/download/v0.2.2/nib-v0.2.2-x86_64-apple-darwin.tar.gz"
      sha256 "3c9afef0bc17c4e209986115e34771c4f8d28a7e1b2fb2ee5c3b2ea1869548ba"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getnib/nib/releases/download/v0.2.2/nib-v0.2.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f338548a89079b1c2dffe7440e81a7c9ee6e72fb2abee8c2b060c90f92a0933c"
    end
    on_intel do
      url "https://github.com/getnib/nib/releases/download/v0.2.2/nib-v0.2.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c2ef3279f45dfe6e92fccdf2e0aa25dcd30ed926892a5144c890eebfffa568b4"
    end
  end

  def install
    bin.install "nib"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nib --version")
  end
end
