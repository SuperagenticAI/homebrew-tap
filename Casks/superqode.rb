cask "superqode" do
  arch arm: "arm64"

  version "0.8.58,2.52.0"
  sha256 "097bb634a3b055dacda2d108b7e968594a05f9a43cda70f8d946f2ed28f2f860"

  url "https://github.com/SuperagenticAI/superqode/releases/download/v#{version.csv.second}/SuperQode-#{version.csv.first}-#{arch}.dmg",
      verified: "github.com/SuperagenticAI/superqode/"
  name "SuperQode"
  desc "Native macOS harness layer for coding agents and software factories"
  homepage "https://superqode.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "SuperQode.app"

  zap trash: [
    "~/Library/Application Support/SuperQode",
    "~/Library/Caches/dev.superqode.macos",
    "~/Library/Preferences/dev.superqode.macos.plist",
  ]
end
