cask "superqode" do
  arch arm: "arm64"

  version "2.53.0"
  sha256 "339ed0b8bd9a4834646d4577242462c0fcc47ef0db8ea2fe01cbfb056841b562"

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
