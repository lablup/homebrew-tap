class Bssh < Formula
  desc      "Parallel SSH command execution tool for cluster management"
  homepage  "https://github.com/lablup/bssh"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lablup/bssh/releases/download/v3.2.0/bssh-macos-aarch64.zip"
      sha256 "089042014484c3b95a3f4d8851d020c70322e64a585932c73c50491c5d997d88"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lablup/bssh/releases/download/v3.2.0/bssh-linux-aarch64.tar.gz"
      sha256 "29823045467ba7c6b71a432f5998fbe5ad94399ab2d39c3acd77cc6e85d948ab"
    end
    if Hardware::CPU.intel?
      url "https://github.com/lablup/bssh/releases/download/v3.2.0/bssh-linux-x86_64.tar.gz"
      sha256 "b93dcb5dcded4a0c8ab5a0249e7838f4e15f5ddf636735b750ea0b2c25ad0cda"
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
