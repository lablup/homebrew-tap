class AigoCli < Formula
  desc      "CLI client for AI:GO (manage local LLM models and inference servers)"
  homepage  "https://github.com/lablup/backend.ai-go"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    if Hardware::CPU.arm?
      url "https://github.com/lablup/backend.ai-go-releases/releases/download/v2.0.4/aigo-cli-macos-aarch64.zip"
      sha256 "7eff689d5d30b15f997dc34fc7016f22f46f2044c0e73d4f2ddf0bd8dd9bda46"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lablup/backend.ai-go-releases/releases/download/v2.0.4/aigo-cli-linux-aarch64.tar.gz"
      sha256 "108628e90461899dc38c5abfa0d4c20ee56c1340e8940844bd19e25af5616dc3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/lablup/backend.ai-go-releases/releases/download/v2.0.4/aigo-cli-linux-x86_64.tar.gz"
      sha256 "672d405dcf3c342310feeb81ce3ad678684df89a147a4af7b51f7fb1f9f74dc6"
    end
  end

  def install
    bin.install "aigo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aigo --version")
  end
end
