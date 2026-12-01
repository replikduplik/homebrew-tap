cask "tokenglass" do
  version "0.6"
  sha256 "dead7ecb421ce038bb0a586d37770e16d455f33c7248ae74e5dff3c5f9d13c20"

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
