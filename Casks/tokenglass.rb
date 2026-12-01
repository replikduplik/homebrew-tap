cask "tokenglass" do
  version "0.1.1"
  sha256 "63e6f305d4f315523544ffb748c0d5e1bcc4ed1a8873fdba85a06b4ac0b907ca"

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
