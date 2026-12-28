cask "superagentos" do
  arch arm: "arm64"

  version "0.2.0"
  sha256 "c90293aa04a76b3414e35c4baff5f0db81ba28201238eeae46d0e4432a8e8cbc"

  url "https://github.com/SuperagenticAI/SuperagentOS-Mac/releases/download/v#{version}/SuperagentOS-#{version}-#{arch}.dmg",
      verified: "github.com/SuperagenticAI/SuperagentOS-Mac/"
  name "SuperagentOS"
  desc "Headless Linux Agent OS launcher for Apple Silicon Macs with saos-mac CLI"
  homepage "https://super-agentic.ai/superagentos"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "SuperagentOS.app"
  binary "#{appdir}/SuperagentOS.app/Contents/MacOS/saos-mac"

  zap trash: [
    "~/Library/Application Support/SuperagentOS",
    "~/Library/Preferences/ai.superagentic.SuperagentOS.plist",
  ]
end
