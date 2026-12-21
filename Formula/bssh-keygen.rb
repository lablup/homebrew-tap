class BsshKeygen < Formula
  desc      "SSH key generator utility for bssh (part of bssh project)"
  homepage  "https://github.com/lablup/bssh"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lablup/bssh/releases/download/v3.3.1/bssh-keygen-macos-aarch64.zip"
      sha256 "ac5a2031ff2ab3f859faba7b9e12fe4878e24908f68271a7cb990c531e7c5b1e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lablup/bssh/releases/download/v3.3.1/bssh-keygen-linux-aarch64.tar.gz"
      sha256 "a3d33ab8f0c70088d0d6ba1da981e49002319c0ab1209713b3d25f116e9ae4d1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/lablup/bssh/releases/download/v3.3.1/bssh-keygen-linux-x86_64.tar.gz"
      sha256 "e11ee55a46fbd57f6a4d6fb069566b32e38a12802ba063248ea08c6dca0e1bd4"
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
