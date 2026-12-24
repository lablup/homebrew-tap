class AllSmi < Formula
  desc      "GPU ‘top’ for NVIDIA/Jetson/Apple Silicon/Tenstorrent"
  homepage  "https://github.com/lablup/all-smi"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lablup/all-smi/releases/download/v0.31.2/all-smi-macos-aarch64.zip"
      sha256 "429d45d596e4724cdf77af1f88fe38916aa8f4fdce3b4325c7a8ecc69f71859b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lablup/all-smi/releases/download/v0.31.2/all-smi-linux-aarch64.tar.gz"
      sha256 "3243640369f1ca91383e490b2ece2168adc7b8ad4d16d25cc67e1ce457713138"
    end
    if Hardware::CPU.intel?
      url "https://github.com/lablup/all-smi/releases/download/v0.31.2/all-smi-linux-x86_64.tar.gz"
      sha256 "0d510001add29df9a4f1b1927ae7d098b5ed587a485b2e101cf6297e7dce6b5e"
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
