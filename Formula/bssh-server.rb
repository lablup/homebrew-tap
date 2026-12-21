class BsshServer < Formula
  desc      "Lightweight SSH server for containers (part of bssh project)"
  homepage  "https://github.com/lablup/bssh"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lablup/bssh/releases/download/v3.3.1/bssh-server-macos-aarch64.zip"
      sha256 "d8b20c3de89fe5f68c76ab81657d8f53659d114f32fdae54f01e48a4890ebf09"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lablup/bssh/releases/download/v3.3.1/bssh-server-linux-aarch64.tar.gz"
      sha256 "cd7564cf4284ba0a3bc6fb86f2e12864b4fee83c61451c29cc106b4c6cbf8603"
    end
    if Hardware::CPU.intel?
      url "https://github.com/lablup/bssh/releases/download/v3.3.1/bssh-server-linux-x86_64.tar.gz"
      sha256 "15866587f46cadfe60dfebc6d2f5237a08dee67575dc3368131eea07399e991b"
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
