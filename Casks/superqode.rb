cask "superqode" do
  arch arm: "arm64"

  version "2.54.0"
  sha256 "52e53a2f56820fdb163371c1d646d07386aeaddf4e8e1658623bdfaed48991e7"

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
