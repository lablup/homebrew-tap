class BsshKeygen < Formula
  desc      "SSH key generator utility for bssh (part of bssh project)"
  homepage  "https://github.com/lablup/bssh"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lablup/bssh/releases/download/v3.2.0/bssh-keygen-macos-aarch64.zip"
      sha256 "a90196a6679d0acdb4d15589399ba3f255ebe5fe197bfbae678491982c32da72"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lablup/bssh/releases/download/v3.2.0/bssh-keygen-linux-aarch64.tar.gz"
      sha256 "f0b4d40209becb004c34f4b531ddcb7dd417cd5baca888037ad6b6347685cf9b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/lablup/bssh/releases/download/v3.2.0/bssh-keygen-linux-x86_64.tar.gz"
      sha256 "a7377ab58e3b7758a77e1a28ce469f1d932b3c3d7394d2f2d8ab1ab9583d8fb6"
    end
  end

  def install
    bin.install "bssh-keygen"
    man1.install "bssh-keygen.1"
  end

  test do
    output = shell_output("#{bin}/bssh-keygen --version")
    assert_match(/bssh-keygen\s+#{version}/, output)
  end
end
