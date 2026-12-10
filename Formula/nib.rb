class Nib < Formula
  desc "Minimal Rust AI agent loop: one bash tool, editable transcript, cost meter"
  homepage "https://getnib.github.io/nib/"
  version "0.2.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/getnib/nib/releases/download/v0.2.8/nib-v0.2.8-aarch64-apple-darwin.tar.gz"
      sha256 "a55b7b3298642203b38ca8a32bb9e00bc7ad10bb333c579c0cfab1e94cc975cd"
    end
    on_intel do
      url "https://github.com/getnib/nib/releases/download/v0.2.8/nib-v0.2.8-x86_64-apple-darwin.tar.gz"
      sha256 "98113e613fe70b58ee936eb4295d3f19055a02945db56f81d0b1228efa8fe83d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getnib/nib/releases/download/v0.2.8/nib-v0.2.8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6ddcd527535ef5b7a9c3eb51d7a20feac5cea99d24e51c8ab6c0147b6059bb87"
    end
    on_intel do
      url "https://github.com/getnib/nib/releases/download/v0.2.8/nib-v0.2.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "86340295020223c3240d8721bb7821e0781a70ba62c71325dcdbfd912efde6b6"
    end
  end

  def install
    bin.install "nib"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nib --version")
  end
end
