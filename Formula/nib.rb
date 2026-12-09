class Nib < Formula
  desc "Minimal Rust AI agent loop: one bash tool, editable transcript, cost meter"
  homepage "https://getnib.github.io/nib/"
  version "0.2.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/getnib/nib/releases/download/v0.2.5/nib-v0.2.5-aarch64-apple-darwin.tar.gz"
      sha256 "dd90a317db683f5511a4538593471ac0b6fc98dd09523cd78e3a40423c63d988"
    end
    on_intel do
      url "https://github.com/getnib/nib/releases/download/v0.2.5/nib-v0.2.5-x86_64-apple-darwin.tar.gz"
      sha256 "66af1b79f5d5901a6618ac4f2fbd6ebdda9bdd72657179fe7e7acf196733e35f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getnib/nib/releases/download/v0.2.5/nib-v0.2.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3f96108fe74c3edc2226cde2a26d5c279ebb917448d9eeafbe8997060316a36f"
    end
    on_intel do
      url "https://github.com/getnib/nib/releases/download/v0.2.5/nib-v0.2.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c46c17cdfb74ae459633f65891569e952260cdcee1d0d93d91b0a22ec4ae351a"
    end
  end

  def install
    bin.install "nib"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nib --version")
  end
end
