class Nib < Formula
  desc "Minimal Rust AI agent loop: one bash tool, editable transcript, cost meter"
  homepage "https://getnib.github.io/nib/"
  version "0.2.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/getnib/nib/releases/download/v0.2.6/nib-v0.2.6-aarch64-apple-darwin.tar.gz"
      sha256 "ea3be886bb1a0a0f29d34b7964acd9c6ef7b96ee5476444711cca0c5b0a6cac8"
    end
    on_intel do
      url "https://github.com/getnib/nib/releases/download/v0.2.6/nib-v0.2.6-x86_64-apple-darwin.tar.gz"
      sha256 "efb02596450756a3fb7944553ef861e6e5429aa62de20a5ce5e19a3277e969d6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getnib/nib/releases/download/v0.2.6/nib-v0.2.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a41f66e26a91296806cc14a91928160e53ae21eb8821450c7dffe48c7f620ed0"
    end
    on_intel do
      url "https://github.com/getnib/nib/releases/download/v0.2.6/nib-v0.2.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9bae9c20642b88dd4113e2cdb035f9d8cecbaf4f97b082cee158b2a5372f6125"
    end
  end

  def install
    bin.install "nib"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nib --version")
  end
end
