class Nib < Formula
  desc "Minimal Rust AI agent loop: one bash tool, editable transcript, cost meter"
  homepage "https://getnib.github.io/nib/"
  version "0.2.15"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/getnib/nib/releases/download/v0.2.15/nib-v0.2.15-aarch64-apple-darwin.tar.gz"
      sha256 "30bf72787b21f6b2e1c0147c6b50bc10bf3f3b405e13500b0d56576604081069"
    end
    on_intel do
      url "https://github.com/getnib/nib/releases/download/v0.2.15/nib-v0.2.15-x86_64-apple-darwin.tar.gz"
      sha256 "93fdad591c770daaccef9bc4dde9528e046b0f1279884ed571a5a4ad8e31c7f7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getnib/nib/releases/download/v0.2.15/nib-v0.2.15-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "717d5185fdb3a50f1fdca080127b352aeecd202ca03d7ec53b686c39c9d3e01e"
    end
    on_intel do
      url "https://github.com/getnib/nib/releases/download/v0.2.15/nib-v0.2.15-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6f2cf140de56dd07a617076a5c176f8f240032104f160e849d1be7aaa6a8c6df"
    end
  end

  def install
    bin.install "nib"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nib --version")
  end
end
