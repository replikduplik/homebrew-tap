cask "tokenglass" do
  version "0.2"
  sha256 "bfd852e4496fce7ad23fda6337b03a296a36df082c4ae6888d0c112790f3266e"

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
