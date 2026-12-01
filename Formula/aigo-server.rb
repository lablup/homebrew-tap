class AigoServer < Formula
  desc      "Headless OpenAI-compatible LLM serving server for AI:GO"
  homepage  "https://github.com/lablup/backend.ai-go"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    if Hardware::CPU.arm?
      url "https://github.com/lablup/backend.ai-go-releases/releases/download/v2.0.4/aigo-server-macos-aarch64.zip"
      sha256 "678b680b5d184fef1ab63a639ed648d39fb5de932a473b77ad2c56894e27d929"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lablup/backend.ai-go-releases/releases/download/v2.0.4/aigo-server-linux-aarch64.tar.gz"
      sha256 "6e81b12021e1832c8fe717827a8f5cf7372957a2436e130e353ba173e57e957d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/lablup/backend.ai-go-releases/releases/download/v2.0.4/aigo-server-linux-x86_64.tar.gz"
      sha256 "ef83d3efe70f3b92eb8e567b97ade64f143fc3be4abe30497178bf6767fd1ed6"
    end
  end

  def install
    # continuum-router is the request-routing layer behind /v1.
    # aigo-server starts it at boot and resolves it as
    # <exe_dir>/continuum-router, and the model-metadata.d/ vendor
    # fragments are read as siblings of the executable, so both land
    # in bin together.
    bin.install "aigo-server", "continuum-router"
    bin.install "model-metadata.d"
    bin.install "model-metadata.yaml"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aigo-server --version")
    # A formula that installed only the server would boot a routing
    # layer that is silently dead, warning once in the log and
    # otherwise looking healthy (issue #4233).
    assert_path_exists bin/"continuum-router"
    assert_predicate bin/"model-metadata.d", :directory?
  end
end
