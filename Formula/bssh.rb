class Bssh < Formula
  desc      "Parallel SSH command execution tool for cluster management"
  homepage  "https://github.com/lablup/bssh"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lablup/bssh/releases/download/v3.3.0/bssh-macos-aarch64.zip"
      sha256 "4cea95a584e88a3640f58915e4fce626762684f30f35173c275a361184fa200e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lablup/bssh/releases/download/v3.3.0/bssh-linux-aarch64.tar.gz"
      sha256 "dc635a1c361da8a9a33b8c8f5b7df45d00e4d86d46d01d7e65445b8c66c89848"
    end
    if Hardware::CPU.intel?
      url "https://github.com/lablup/bssh/releases/download/v3.3.0/bssh-linux-x86_64.tar.gz"
      sha256 "8fb06c73c82feccfd7afd522759f4146975fac78ba663b78fb1a67c37ebd7cf2"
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
