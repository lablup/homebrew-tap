class BsshKeygen < Formula
  desc      "SSH key generator utility for bssh (part of bssh project)"
  homepage  "https://github.com/lablup/bssh"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lablup/bssh/releases/download/v3.3.0/bssh-keygen-macos-aarch64.zip"
      sha256 "63a9095c20fed1812f1cc74c4fc1fa663e77e8bffcee4b85bc65093a61898356"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lablup/bssh/releases/download/v3.3.0/bssh-keygen-linux-aarch64.tar.gz"
      sha256 "c39418ccaa6de49da6dcc3c37d7d4d4c30494b4109234d6c0a928d19188054bd"
    end
    if Hardware::CPU.intel?
      url "https://github.com/lablup/bssh/releases/download/v3.3.0/bssh-keygen-linux-x86_64.tar.gz"
      sha256 "b80954271e7d2cbea18af8c351dd221a736bab25fc0fac3daada8d37f07056e5"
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
