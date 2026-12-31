cask "superqode" do
  arch arm: "arm64"

  version "2.53.3"
  sha256 "486bb247142f4e2438f073f8580af3da2804a9aeaf13a0e3141647360303dc95"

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
