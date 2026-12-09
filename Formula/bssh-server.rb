class BsshServer < Formula
  desc      "Lightweight SSH server for containers (part of bssh project)"
  homepage  "https://github.com/lablup/bssh"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lablup/bssh/releases/download/v3.3.0/bssh-server-macos-aarch64.zip"
      sha256 "2c9412ecf8318912ec04759e47d57ea24e424563478fffb6fee0593be6cfa7e6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lablup/bssh/releases/download/v3.3.0/bssh-server-linux-aarch64.tar.gz"
      sha256 "3925e1b1d53369bf251dabde4c52b908cb44b9d5ada6d270b5332bab2d54b194"
    end
    if Hardware::CPU.intel?
      url "https://github.com/lablup/bssh/releases/download/v3.3.0/bssh-server-linux-x86_64.tar.gz"
      sha256 "99cd1c4cfa185e6d456be054170d50c5c24096cf83c319bb96e418b1f9fedae2"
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
