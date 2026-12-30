cask "superqode" do
  arch arm: "arm64"

  version "2.53.1"
  sha256 "839e8d1b7a89988da3128218953ea0b3b19a8f77cdba9d1dff1af88669562bf6"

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
