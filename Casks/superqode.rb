cask "superqode" do
  arch arm: "arm64"

  version "2.53.2"
  sha256 "a9977c088c6a1adf1e9cdfd1552ad1576b28292f6c4d7b176b26eafa385ba4dc"

  url "https://github.com/SuperagenticAI/superqode/releases/download/v#{version}/SuperQode-#{version}-#{arch}.dmg"
  name "SuperQode"
  desc "Native macOS harness layer for coding agents and software factories"
  homepage "https://superqode.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "SuperQode.app"

  zap trash: [
    "~/Library/Application Support/SuperQode",
    "~/Library/Caches/dev.superqode.macos",
    "~/Library/Preferences/dev.superqode.macos.plist",
  ]
end
