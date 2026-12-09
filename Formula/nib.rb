class Nib < Formula
  desc "Minimal Rust AI agent loop: one bash tool, editable transcript, cost meter"
  homepage "https://getnib.github.io/nib/"
  version "0.2.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/getnib/nib/releases/download/v0.2.7/nib-v0.2.7-aarch64-apple-darwin.tar.gz"
      sha256 "1d42eafdf045a2f63fc525e5881942d04c78316561a1ac16b3098349606eb223"
    end
    on_intel do
      url "https://github.com/getnib/nib/releases/download/v0.2.7/nib-v0.2.7-x86_64-apple-darwin.tar.gz"
      sha256 "3fe3fd79f39743a3d62d4a008651047cff0b09633576cb238a0acdcd1d6f28ab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getnib/nib/releases/download/v0.2.7/nib-v0.2.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b0ad52960b40df5b306fb74af1bd27680c5e58838beb03a649dcaaf2df640cff"
    end
    on_intel do
      url "https://github.com/getnib/nib/releases/download/v0.2.7/nib-v0.2.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1004395d7aedf9b4590f9f7aabff537d49a8264a2c84b7d71f91bd023749ad69"
    end
  end

  def install
    bin.install "nib"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nib --version")
  end
end
