class AllSmi < Formula
  desc      "GPU ‘top’ for NVIDIA/Jetson/Apple Silicon/Tenstorrent"
  homepage  "https://github.com/lablup/all-smi"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lablup/all-smi/releases/download/v0.31.0/all-smi-macos-aarch64.zip"
      sha256 "b508d866c73ce9c428a943f66895218692d835235063fd2a7f9a49fabfb128b2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lablup/all-smi/releases/download/v0.31.0/all-smi-linux-aarch64.tar.gz"
      sha256 "bd0009a66a2576dccaff0de34e6cf0a8d7625da69c4822365ec2ac5f0329f823"
    end
    if Hardware::CPU.intel?
      url "https://github.com/lablup/all-smi/releases/download/v0.31.0/all-smi-linux-x86_64.tar.gz"
      sha256 "4315899bbededc73d0b93fe1467d852951c30a0f145c23313157e3fedfac940e"
    end
  end

  def install
    bin.install "all-smi"
    (lib/"all-smi").install "liball_smi_amd.so" if OS.linux?
    man1.install "all-smi.1"
  end

  service do
    run [opt_bin/"all-smi", "api"]
    keep_alive true
    log_path var/"log/all-smi.log"
    error_log_path var/"log/all-smi.log"
    process_type :background
  end

  test do
    output = shell_output("#{bin}/all-smi --version")
    assert_match(/all-smi\s+#{version}/, output)
  end
end
