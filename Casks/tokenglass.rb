cask "tokenglass" do
  version "0.7"
  sha256 "6fd7cdf65f037de0a2489a93260ac957ff5e3362a12e4f61689ea8ecd678583d"

  url "https://github.com/replikduplik/tokenglass/releases/download/v#{version}/Tokenglass-#{version}.dmg"
  name "Tokenglass"
  desc "Menu bar app that shows Claude Code usage"
  homepage "https://github.com/replikduplik/tokenglass"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Tokenglass.app"

  uninstall quit: "com.cagdassahin.Tokenglass"

  zap trash: [
    "~/Library/Application Support/Tokenglass",
    "~/Library/Caches/com.cagdassahin.Tokenglass",
    "~/Library/HTTPStorages/com.cagdassahin.Tokenglass",
    "~/Library/HTTPStorages/com.cagdassahin.Tokenglass.binarycookies",
    "~/Library/Preferences/com.cagdassahin.Tokenglass.plist",
  ]
end
