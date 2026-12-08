class Nib < Formula
  desc "Minimal Rust AI agent loop: one bash tool, editable transcript, cost meter"
  homepage "https://getnib.github.io/nib/"
  version "0.2.0"
  license "MIT"

  on_macos do
    url "https://github.com/getnib/nib/archive/refs/tags/v0.2.0.tar.gz"
    sha256 "c6e5ce087714ddb17fecde2a4f7bf5808cb84530c390eee7e261598431ee1ea2"
    depends_on "rust" => :build
  end

  on_linux do
    on_arm do
      url "https://github.com/getnib/nib/releases/download/v0.2.0/nib-v0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9fc3146c40b41521d553a21ecaf85fb562a64296049c4caf0d695a49d2415b0d"
    end
    on_intel do
      url "https://github.com/getnib/nib/releases/download/v0.2.0/nib-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ecbf3ea263491b5954802b5e3b8a76aad4eebc002767b9234ef1dab3ce26d3f7"
    end
  end

  def install
    if File.exist?("Cargo.toml")
      system "cargo", "install", *std_cargo_args
    else
      bin.install "nib"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nib --version")
  end
end
