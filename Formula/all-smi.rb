class AllSmi < Formula
  desc      "GPU ‘top’ for NVIDIA/Jetson/Apple Silicon/Tenstorrent"
  homepage  "https://github.com/lablup/all-smi"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lablup/all-smi/releases/download/v0.31.1/all-smi-macos-aarch64.zip"
      sha256 "345f455104bda2319a731110c77af1d62c5cbfd6af7431b600fbc98f4a5cd63a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lablup/all-smi/releases/download/v0.31.1/all-smi-linux-aarch64.tar.gz"
      sha256 "6e204d6f0d7959c00ebd1e48360808f2511491998db1542f552a950d6f4c20f3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/lablup/all-smi/releases/download/v0.31.1/all-smi-linux-x86_64.tar.gz"
      sha256 "d4b3c809b0cb9eedc6282742faea46ac785933ef9918e6ee5074f60bf7925a77"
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
