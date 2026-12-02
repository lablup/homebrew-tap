class AllSmi < Formula
  desc      "GPU ‘top’ for NVIDIA/Jetson/Apple Silicon/Tenstorrent"
  homepage  "https://github.com/lablup/all-smi"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lablup/all-smi/releases/download/v0.30.0/all-smi-macos-aarch64.zip"
      sha256 "b9f38ad4c77b5d46832f2d3cab7b07443fdb7dc80321404d6ddace1dde15c8ed"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lablup/all-smi/releases/download/v0.30.0/all-smi-linux-aarch64.tar.gz"
      sha256 "a1508cc8e538be5b8e0a6fe544fe83726329e2acc363916a041aadd37bb41c6f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/lablup/all-smi/releases/download/v0.30.0/all-smi-linux-x86_64.tar.gz"
      sha256 "c855d254f320f74f5c33484b2574346b884b7b41b191c45f09a14202ea2be814"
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
