class BsshServer < Formula
  desc      "Lightweight SSH server for containers (part of bssh project)"
  homepage  "https://github.com/lablup/bssh"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lablup/bssh/releases/download/v3.2.0/bssh-server-macos-aarch64.zip"
      sha256 "1d5ffe85f036d3511f0baa8938061e0d8a192e8e603a88c3a8e49fbead60857a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lablup/bssh/releases/download/v3.2.0/bssh-server-linux-aarch64.tar.gz"
      sha256 "f5cb85e2c3cf2aa22cbd3c95b0f57e7b6c9e12fc9e754311c4a634e589d6f600"
    end
    if Hardware::CPU.intel?
      url "https://github.com/lablup/bssh/releases/download/v3.2.0/bssh-server-linux-x86_64.tar.gz"
      sha256 "a5dbb3a218b4248a4765b2b621a60484161a137a7c1b3daab3ed987ae3edbea9"
    end
  end

  def install
    bin.install "bssh-server"
    man8.install "bssh-server.8"
  end

  test do
    output = shell_output("#{bin}/bssh-server --version")
    assert_match(/bssh-server\s+#{version}/, output)
  end
end
