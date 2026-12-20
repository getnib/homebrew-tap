class Nib < Formula
  desc "Minimal coding-agent harness: one binary, one bash tool, editable transcripts, cost meter"
  homepage "https://github.com/getnib/nib"
  version "0.3.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/getnib/nib/releases/download/v0.3.6/nib-v0.3.6-aarch64-apple-darwin.tar.gz"
      sha256 "8f0dcfd80c2624e61bba5dc7399b3b6de552fcee5289967d39cce7e8991a5c9d"
    end
    on_intel do
      url "https://github.com/getnib/nib/releases/download/v0.3.6/nib-v0.3.6-x86_64-apple-darwin.tar.gz"
      sha256 "31867c17c7ecb8a84ac12e7527cbbd46f7f04593a2fc57616723ec4327633bc0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getnib/nib/releases/download/v0.3.6/nib-v0.3.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "90f215d14545ad63d6ac5598aa87996dc19f2906d0849e149ded63ff202b7a05"
    end
    on_intel do
      url "https://github.com/getnib/nib/releases/download/v0.3.6/nib-v0.3.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8c2381c95f142d3b230f1cdda2f08856abcd2942e4bc5ed9dcf7a04585b843c0"
    end
  end

  def install
    bin.install "nib"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nib --version")
  end
end
