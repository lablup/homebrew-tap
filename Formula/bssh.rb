class Bssh < Formula
  desc      "Parallel SSH command execution tool for cluster management"
  homepage  "https://github.com/lablup/bssh"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lablup/bssh/releases/download/v3.3.1/bssh-macos-aarch64.zip"
      sha256 "ac9aa5be1b142a9cdceefa4d9f7629189ef86efd48f8dfa7845a8e4ad4cf432d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lablup/bssh/releases/download/v3.3.1/bssh-linux-aarch64.tar.gz"
      sha256 "6d94eaf88caaa9b765bd0c4c58b793ab6db8b833461a82768e6a1fdda967f522"
    end
    if Hardware::CPU.intel?
      url "https://github.com/lablup/bssh/releases/download/v3.3.1/bssh-linux-x86_64.tar.gz"
      sha256 "6651a4e0cb95e745f09cff15f55a8ec522d0513a5b165c344d3dc2c95d406ce5"
    end
  end

  def install
    bin.install "bssh"
    man1.install "bssh.1"
  end

  test do
    output = shell_output("#{bin}/bssh --version")
    assert_match(/bssh\s+#{version}/, output)
  end
end
