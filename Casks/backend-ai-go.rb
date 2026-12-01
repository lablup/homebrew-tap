cask "backend-ai-go" do
  version "2.0.4"
  sha256 "74a4746b9b2d8f3f67f3c4a7435b0437ed361db753a763766abef02ff8489ce1"

  url "https://github.com/lablup/backend.ai-go-releases/releases/download/v#{version}/backend-ai-go-#{version}-macos-arm64.dmg"
  name "AI:GO"
  desc "Agentic workflow platform with a cross-platform LLM serving"
  homepage "https://go.backend.ai/"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "AI-GO.app"

  zap trash: [
    "~/Library/Application Support/ai.backend.go",
    "~/Library/Caches/ai.backend.go",
    "~/Library/Preferences/ai.backend.go.plist",
  ]
end
